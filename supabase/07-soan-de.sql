-- =====================================================================
-- HỌC TOÁN MỖI NGÀY · Soạn đề và đề thi trên trang soan-de.html
-- Chạy trong Supabase > SQL Editor > New query > Run (chỉ chạy một lần,
-- SAU các file 01 đến 06)
-- Chỉ tài khoản có vai_tro = giao_vien mới dùng được các hàm dưới đây.
-- =====================================================================

-- Hình vẽ kèm đề bài (dùng cùng lệnh vẽ như học sinh) và người soạn đề
alter table public.problems add column if not exists hinh_ve text
  check (hinh_ve is null or char_length(hinh_ve) <= 3000);
alter table public.problems add column if not exists tao_boi uuid
  references public.profiles(id) on delete set null;
alter table public.de_thi add column if not exists tao_boi uuid
  references public.profiles(id) on delete set null;


-- ---------- Kiểm tra một đề trước khi lưu ----------
create function public.kiem_tra_de(d jsonb, so_thu_tu int)
returns void
language plpgsql set search_path = ''
as $$
declare
  lop int;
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
end;
$$;


-- ---------- Thêm một hoặc nhiều đề (tối đa 500 đề mỗi lần) ----------
-- ds là mảng: [{khoi_lop, chu_de, do_kho, de_bai, dap_an, loi_giai_mau, hinh_ve, ngay_dang}]
create function public.them_nhieu_de(ds jsonb)
returns int
language plpgsql security definer set search_path = ''
as $$
declare
  d jsonb;
  moi bigint;
  dem int := 0;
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
    insert into public.problems (khoi_lop, chu_de, de_bai, do_kho, ngay_dang, hinh_ve, tao_boi)
    values ((d->>'khoi_lop')::smallint, trim(d->>'chu_de'), trim(d->>'de_bai'),
            coalesce((d->>'do_kho')::smallint, 1), nullif(d->>'ngay_dang', '')::date,
            nullif(trim(coalesce(d->>'hinh_ve', '')), ''), auth.uid())
    returning id into moi;
    if coalesce(trim(d->>'dap_an'), '') <> '' then
      insert into public.problem_answers (problem_id, dap_an, loi_giai_mau)
      values (moi, trim(d->>'dap_an'), nullif(trim(coalesce(d->>'loi_giai_mau', '')), ''));
    end if;
  end loop;
  return dem;
end;
$$;


-- ---------- Sửa đề của chính mình ----------
create function public.sua_de(ma_de bigint, d jsonb)
returns void
language plpgsql security definer set search_path = ''
as $$
begin
  if not exists (select 1 from public.problems where id = ma_de and tao_boi = auth.uid()) then
    raise exception 'Bạn chỉ sửa được đề do mình soạn';
  end if;
  perform public.kiem_tra_de(d, 1);
  update public.problems set
    khoi_lop = (d->>'khoi_lop')::smallint, chu_de = trim(d->>'chu_de'), de_bai = trim(d->>'de_bai'),
    do_kho = coalesce((d->>'do_kho')::smallint, 1), ngay_dang = nullif(d->>'ngay_dang', '')::date,
    hinh_ve = nullif(trim(coalesce(d->>'hinh_ve', '')), '')
  where id = ma_de;
  if coalesce(trim(d->>'dap_an'), '') = '' then
    delete from public.problem_answers where problem_id = ma_de;
  else
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau)
    values (ma_de, trim(d->>'dap_an'), nullif(trim(coalesce(d->>'loi_giai_mau', '')), ''))
    on conflict (problem_id) do update set dap_an = excluded.dap_an, loi_giai_mau = excluded.loi_giai_mau;
  end if;
end;
$$;


-- ---------- Xóa đề của chính mình (không xóa khi học sinh đã làm) ----------
create function public.xoa_de(ma_de bigint)
returns void
language plpgsql security definer set search_path = ''
as $$
begin
  if not exists (select 1 from public.problems where id = ma_de and tao_boi = auth.uid()) then
    raise exception 'Bạn chỉ xóa được đề do mình soạn';
  end if;
  if exists (select 1 from public.submissions where problem_id = ma_de) then
    raise exception 'Đề này đã có học sinh làm nên không xóa được (để giữ bài làm của học sinh)';
  end if;
  delete from public.problems where id = ma_de;
end;
$$;


-- ---------- Đọc đề của mình kèm đáp án (học sinh không gọi được) ----------
create function public.doc_de_cua_toi()
returns table (id bigint, khoi_lop smallint, chu_de text, de_bai text, do_kho smallint,
               ngay_dang date, hinh_ve text, dap_an text, loi_giai_mau text, created_at timestamptz,
               so_bai_lam bigint)
language sql stable security definer set search_path = ''
as $$
  select p.id, p.khoi_lop, p.chu_de, p.de_bai, p.do_kho, p.ngay_dang, p.hinh_ve,
         a.dap_an, a.loi_giai_mau, p.created_at,
         (select count(*) from public.submissions s where s.problem_id = p.id)
  from public.problems p
  left join public.problem_answers a on a.problem_id = p.id
  where p.tao_boi = auth.uid() and public.la_giao_vien()
  order by p.created_at desc;
$$;


-- ---------- Tạo đề thi từ các đề có sẵn ----------
-- cau là mảng: [{problem_id, he_so}] theo đúng thứ tự câu
create function public.tao_de_thi(ten text, mo_ta text, khoi_lop int, thoi_gian_phut int, cau jsonb)
returns bigint
language plpgsql security definer set search_path = ''
as $$
declare
  moi bigint;
  c jsonb;
  stt int := 0;
begin
  if not public.la_giao_vien() then
    raise exception 'Chỉ giáo viên mới tạo được đề thi';
  end if;
  if coalesce(trim(ten), '') = '' then
    raise exception 'Đề thi cần có tên';
  end if;
  if jsonb_typeof(cau) <> 'array' or jsonb_array_length(cau) = 0 then
    raise exception 'Đề thi cần ít nhất 1 câu';
  end if;
  insert into public.de_thi (ten, mo_ta, khoi_lop, thoi_gian_phut, tao_boi)
  values (trim(ten), nullif(trim(coalesce(mo_ta, '')), ''), khoi_lop, thoi_gian_phut, auth.uid())
  returning id into moi;
  for c in select value from jsonb_array_elements(cau) loop
    stt := stt + 1;
    insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so)
    values (moi, (c->>'problem_id')::bigint, stt, coalesce((c->>'he_so')::numeric, 1));
  end loop;
  return moi;
end;
$$;


-- ---------- Xóa đề thi của mình (không xóa khi đã có học sinh thi) ----------
create function public.xoa_de_thi(ma bigint)
returns void
language plpgsql security definer set search_path = ''
as $$
begin
  if not exists (select 1 from public.de_thi where id = ma and tao_boi = auth.uid()) then
    raise exception 'Bạn chỉ xóa được đề thi do mình tạo';
  end if;
  if exists (select 1 from public.luot_thi where de_thi_id = ma) then
    raise exception 'Đề thi đã có học sinh làm nên không xóa được';
  end if;
  delete from public.de_thi where id = ma;
end;
$$;


-- ---------- Cấp quyền gọi hàm ----------
revoke execute on function public.kiem_tra_de(jsonb, int), public.them_nhieu_de(jsonb),
  public.sua_de(bigint, jsonb), public.xoa_de(bigint), public.doc_de_cua_toi(),
  public.tao_de_thi(text, text, int, int, jsonb), public.xoa_de_thi(bigint) from public, anon;
grant execute on function public.them_nhieu_de(jsonb), public.sua_de(bigint, jsonb),
  public.xoa_de(bigint), public.doc_de_cua_toi(),
  public.tao_de_thi(text, text, int, int, jsonb), public.xoa_de_thi(bigint) to authenticated;
