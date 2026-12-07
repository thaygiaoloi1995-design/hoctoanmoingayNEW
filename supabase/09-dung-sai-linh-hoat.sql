-- =====================================================================
-- HỌC TOÁN MỖI NGÀY · Câu Đúng/Sai có từ 1 đến 4 ý
-- (1 ý = câu đúng/sai đơn; 4 ý = dạng đề thi THPT)
-- Chạy trong Supabase > SQL Editor > New query > Run (chỉ chạy một lần, SAU file 08)
-- =====================================================================

-- Cho phép 1 đến 4 lựa chọn/ý (trắc nghiệm vẫn bắt buộc đủ 4, kiểm tra ở hàm bên dưới)
alter table public.problems drop constraint if exists problems_lua_chon_check;
alter table public.problems add constraint problems_lua_chon_check
  check (lua_chon is null or (jsonb_typeof(lua_chon) = 'array' and jsonb_array_length(lua_chon) between 1 and 4));

-- Đáp án đúng/sai: từ 1 đến 4 chữ D/S
create or replace function public.chuan_hoa_dap_an(loai text, s text)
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
    if length(v) not between 1 and 4 then raise exception 'Đáp án đúng/sai cần từ 1 đến 4 ý, ví dụ: Đ hoặc Đ S Đ S'; end if;
  elsif loai = 'tra_loi_ngan' then
    v := replace(replace(v, ' ', ''), ',', '.');
    if v !~ '^-?[0-9]+(\.[0-9]+)?$' then raise exception 'Đáp án trả lời ngắn phải là một số, ví dụ 2,5 hoặc -3'; end if;
  end if;
  return v;
end;
$$;

-- Kiểm tra đề: trắc nghiệm đủ 4 lựa chọn; đúng/sai 1 đến 4 ý, số ý khớp số đáp án
create or replace function public.kiem_tra_de(d jsonb, so_thu_tu int)
returns void
language plpgsql set search_path = ''
as $$
declare
  lop int;
  dang text := coalesce(nullif(d->>'loai', ''), 'tu_luan');
  lc jsonb := d->'lua_chon';
  so_y int;
  da text;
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
  if dang not in ('tu_luan', 'trac_nghiem', 'dung_sai', 'tra_loi_ngan') then
    raise exception 'Đề số %: dạng câu "%" không hợp lệ', so_thu_tu, dang;
  end if;
  if dang in ('trac_nghiem', 'dung_sai') then
    if lc is null or jsonb_typeof(lc) <> 'array'
       or exists (select 1 from jsonb_array_elements_text(lc) x where trim(x) = '') then
      raise exception 'Đề số %: lựa chọn/ý không được để trống', so_thu_tu;
    end if;
    so_y := jsonb_array_length(lc);
    if dang = 'trac_nghiem' and so_y <> 4 then
      raise exception 'Đề số % cần đủ 4 lựa chọn A, B, C, D', so_thu_tu;
    end if;
    if dang = 'dung_sai' and so_y not between 1 and 4 then
      raise exception 'Đề số % cần từ 1 đến 4 ý', so_thu_tu;
    end if;
  end if;
  if dang <> 'tu_luan' and coalesce(trim(d->>'dap_an'), '') = '' then
    raise exception 'Đề số % thiếu đáp án (câu khách quan bắt buộc có đáp án)', so_thu_tu;
  end if;
  begin
    da := public.chuan_hoa_dap_an(dang, d->>'dap_an');
  exception when others then
    raise exception 'Đề số %: %', so_thu_tu, sqlerrm;
  end;
  if dang = 'dung_sai' and length(da) <> so_y then
    raise exception 'Đề số %: có % ý nhưng đáp án ghi % ý', so_thu_tu, so_y, length(da);
  end if;
end;
$$;
