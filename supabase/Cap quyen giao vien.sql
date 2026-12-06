-- =====================================================================
-- HỌC TOÁN MỖI NGÀY · Cấp quyền GIÁO VIÊN cho một tài khoản
-- Cách dùng:
--   1. Thay email ở dòng có chữ  <-- SỬA EMAIL Ở ĐÂY  (giữ nguyên hai dấu nháy ' ')
--   2. Supabase > SQL Editor > New query > dán toàn bộ file này > Run
-- Tài khoản phải ĐĂNG KÝ trên web trước rồi mới chạy file này.
-- Chạy lại nhiều lần cũng không sao.
-- =====================================================================

do $$
declare
  email_gv text := 'thaygiaoloi1995@gmail.com';   -- <-- SỬA EMAIL Ở ĐÂY
  ma_tk uuid;
begin
  select id into ma_tk from auth.users where lower(email) = lower(trim(email_gv));

  if ma_tk is null then
    raise exception 'Không tìm thấy tài khoản có email "%". Hãy kiểm tra lại email, hoặc đăng ký trên web trước.', email_gv;
  end if;

  -- Tài khoản cũ chưa có dòng hồ sơ thì tạo mới
  insert into public.profiles (id, vai_tro)
  values (ma_tk, 'giao_vien')
  on conflict (id) do update set vai_tro = 'giao_vien';

  raise notice 'Đã cấp quyền giáo viên cho %', email_gv;
end $$;

-- Danh sách các tài khoản giáo viên hiện có
select u.email, p.ho_ten, p.vai_tro
from public.profiles p
join auth.users u on u.id = p.id
where p.vai_tro = 'giao_vien'
order by u.email;
