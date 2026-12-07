-- =====================================================================
-- HỌC TOÁN MỖI NGÀY · Thêm 3 dạng câu hỏi khách quan
--   trac_nghiem   : 4 lựa chọn A, B, C, D, chọn 1 đáp án đúng
--   dung_sai      : 4 ý a, b, c, d, mỗi ý chọn Đúng hoặc Sai
--   tra_loi_ngan  : học sinh điền một đáp số
--   tu_luan       : dạng cũ, viết lời giải từng bước (mặc định)
-- Chạy trong Supabase > SQL Editor > New query > Run (chỉ chạy một lần,
-- SAU các file 01 đến 07)
-- =====================================================================

alter table public.problems add column if not exists loai text not null default 'tu_luan'
  check (loai in ('tu_luan', 'trac_nghiem', 'dung_sai', 'tra_loi_ngan'));

-- 4 lựa chọn (trắc nghiệm) hoặc 4 mệnh đề (đúng/sai). Học sinh xem được, không chứa đáp án.
alter table public.problems add column if not exists lua_chon jsonb
  check (lua_chon is null or (jsonb_typeof(lua_chon) = 'array' and jsonb_array_length(lua_chon) = 4));


-- ---------- Chuẩn hóa đáp án theo dạng câu ----------
--   trac_nghiem : "b" -> "B"
--   dung_sai    : "Đ S Đ S", "Đúng, Sai, Đúng, Sai", "dsds" -> "DSDS"
--   tra_loi_ngan: "2,5" -> "2.5"  (trang web hiện lại thành 2,5)
create function public.chuan_hoa_dap_an(loai text, s text)
returns text
language plpgsql immutable set search_path = ''
as $$
declare
  v text := trim(coalesce(s, ''));
begin
  if v = '' then return null; end if;
  if loai = 'trac_nghiem' then
    v := upper(v);
    if v !~ '^[ABCD]$' then raise exception 'Đáp án trắc nghiệm phải là A, B, C hoặc D'; end if;
  elsif loai = 'dung_sai' then
    v := regexp_replace(upper(translate(v, 'đĐ', 'DD')), '[^DS]', '', 'g');
    if length(v) <> 4 then raise exception 'Đáp án đúng/sai cần đủ 4 ý, ví dụ: Đ S Đ S'; end if;
  elsif loai = 'tra_loi_ngan' then
    v := replace(replace(v, ' ', ''), ',', '.');
    if v !~ '^-?[0-9]+(\.[0-9]+)?$' then raise exception 'Đáp án trả lời ngắn phải là một số, ví dụ 2,5 hoặc -3'; end if;
  end if;
  return v;
end;
$$;


-- ---------- Kiểm tra một đề (thêm phần kiểm tra theo dạng câu) ----------
create or replace function public.kiem_tra_de(d jsonb, so_thu_tu int)
returns void
language plpgsql set search_path = ''
as $$
declare
  lop int;
  loai text := coalesce(nullif(d->>'loai', ''), 'tu_luan');
  lc jsonb := d->'lua_chon';
begin
  if coalesce(trim(d->>'de_bai'), '') = '' then
    raise exception 'Đề số % thiếu nội dung đề bài', so_thu_tu;
  end if;
  if coalesce(trim(d->>'chu_de'), '') = '' then
    raise exception 'Đề số % thiếu chủ đề', so_thu_tu;
  end if;
  begin
    lop := (d->>'khoi_lop')::int;
  exception when others then
    raise exception 'Đề số %: lớp phải là số từ 5 (lớp 5 CLC) đến 12', so_thu_tu;
  end;
  if lop is null or lop < 5 or lop > 12 then
    raise exception 'Đề số %: lớp phải là số từ 5 (lớp 5 CLC) đến 12', so_thu_tu;
  end if;
  if coalesce((d->>'do_kho')::int, 1) not between 1 and 3 then
    raise exception 'Đề số %: độ khó phải là 1, 2 hoặc 3', so_thu_tu;
  end if;
  if loai not in ('tu_luan', 'trac_nghiem', 'dung_sai', 'tra_loi_ngan') then
    raise exception 'Đề số %: dạng câu "%" không hợp lệ', so_thu_tu, loai;
  end if;
  if loai in ('trac_nghiem', 'dung_sai') then
    if lc is null or jsonb_typeof(lc) <> 'array' or jsonb_array_length(lc) <> 4
       or exists (select 1 from jsonb_array_elements_text(lc) x where trim(x) = '') then
      raise exception 'Đề số % cần đủ 4 %', so_thu_tu,
        case when loai = 'trac_nghiem' then 'lựa chọn A, B, C, D' else 'ý a, b, c, d' end;
    end if;
  end if;
  if loai <> 'tu_luan' and coalesce(trim(d->>'dap_an'), '') = '' then
    raise exception 'Đề số % thiếu đáp án (câu khách quan bắt buộc có đáp án)', so_thu_tu;
  end if;
  begin
    perform public.chuan_hoa_dap_an(loai, d->>'dap_an');
  exception when others then
    raise exception 'Đề số %: %', so_thu_tu, sqlerrm;
  end;
end;
$$;


-- ---------- Thêm nhiều đề (có dạng câu) ----------
create or replace function public.them_nhieu_de(ds jsonb)
returns int
language plpgsql security definer set search_path = ''
as $$
declare
  d jsonb;
  moi bigint;
  dem int := 0;
  dang text;
begin
  if not public.la_giao_vien() then
    raise exception 'Chỉ giáo viên mới thêm được đề';
  end if;
  if jsonb_typeof(ds) <> 'array' or jsonb_array_length(ds) = 0 then
    raise exception 'Danh sách đề trống';
  end if;
  if jsonb_array_length(ds) > 500 then
    raise exception 'Mỗi lần chỉ thêm tối đa 500 đề';
  end if;
  for d in select value from jsonb_array_elements(ds) loop
    dem := dem + 1;
    perform public.kiem_tra_de(d, dem);
    dang := coalesce(nullif(d->>'loai', ''), 'tu_luan');
    insert into public.problems (khoi_lop, chu_de, de_bai, do_kho, ngay_dang, hinh_ve, tao_boi, loai, lua_chon)
    values ((d->>'khoi_lop')::smallint, trim(d->>'chu_de'), trim(d->>'de_bai'),
            coalesce((d->>'do_kho')::smallint, 1), nullif(d->>'ngay_dang', '')::date,
            nullif(trim(coalesce(d->>'hinh_ve', '')), ''), auth.uid(),
            dang, case when dang in ('trac_nghiem', 'dung_sai') then d->'lua_chon' end)
    returning id into moi;
    if coalesce(trim(d->>'dap_an'), '') <> '' then
      insert into public.problem_answers (problem_id, dap_an, loi_giai_mau)
      values (moi, public.chuan_hoa_dap_an(dang, d->>'dap_an'), nullif(trim(coalesce(d->>'loi_giai_mau', '')), ''));
    end if;
  end loop;
  return dem;
end;
$$;


-- ---------- Sửa đề (có dạng câu) ----------
create or replace function public.sua_de(ma_de bigint, d jsonb)
returns void
language plpgsql security definer set search_path = ''
as $$
declare
  dang text := coalesce(nullif(d->>'loai', ''), 'tu_luan');
begin
  if not exists (select 1 from public.problems where id = ma_de and tao_boi = auth.uid()) then
    raise exception 'Bạn chỉ sửa được đề do mình soạn';
  end if;
  perform public.kiem_tra_de(d, 1);
  update public.problems set
    khoi_lop = (d->>'khoi_lop')::smallint, chu_de = trim(d->>'chu_de'), de_bai = trim(d->>'de_bai'),
    do_kho = coalesce((d->>'do_kho')::smallint, 1), ngay_dang = nullif(d->>'ngay_dang', '')::date,
    hinh_ve = nullif(trim(coalesce(d->>'hinh_ve', '')), ''),
    loai = dang,
    lua_chon = case when dang in ('trac_nghiem', 'dung_sai') then d->'lua_chon' end
  where id = ma_de;
  if coalesce(trim(d->>'dap_an'), '') = '' then
    delete from public.problem_answers where problem_id = ma_de;
  else
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau)
    values (ma_de, public.chuan_hoa_dap_an(dang, d->>'dap_an'), nullif(trim(coalesce(d->>'loi_giai_mau', '')), ''))
    on conflict (problem_id) do update set dap_an = excluded.dap_an, loi_giai_mau = excluded.loi_giai_mau;
  end if;
end;
$$;


-- ---------- Đọc đề của tôi (thêm dạng câu và lựa chọn) ----------
drop function public.doc_de_cua_toi();
create function public.doc_de_cua_toi()
returns table (id bigint, khoi_lop smallint, chu_de text, de_bai text, do_kho smallint,
               ngay_dang date, hinh_ve text, dap_an text, loi_giai_mau text, created_at timestamptz,
               so_bai_lam bigint, loai text, lua_chon jsonb)
language sql stable security definer set search_path = ''
as $$
  select p.id, p.khoi_lop, p.chu_de, p.de_bai, p.do_kho, p.ngay_dang, p.hinh_ve,
         a.dap_an, a.loi_giai_mau, p.created_at,
         (select count(*) from public.submissions s where s.problem_id = p.id),
         p.loai, p.lua_chon
  from public.problems p
  left join public.problem_answers a on a.problem_id = p.id
  where p.tao_boi = auth.uid() and public.la_giao_vien()
  order by p.created_at desc;
$$;

revoke execute on function public.doc_de_cua_toi(), public.chuan_hoa_dap_an(text, text) from public, anon;
grant execute on function public.doc_de_cua_toi() to authenticated;
