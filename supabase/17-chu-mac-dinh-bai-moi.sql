-- =====================================================================
-- HỌC TOÁN MỖI NGÀY · Bài/đề thêm bằng file SQL tự thuộc về bạn
--
-- Vì sao cần: bài thêm bằng SQL Editor (ví dụ file "Lop 6 De cuong GK1.sql")
-- không có "người sở hữu", nên không xóa được trên web.
-- File này:
--   1. Giao tất cả bài/đề chưa có chủ cho tài khoản giáo viên của bạn.
--   2. Từ nay, bài/đề thêm bằng SQL cũng tự thuộc về bạn.
--
-- Cách dùng: kiểm tra email ở dòng  <-- EMAIL CỦA BẠN , rồi
-- Supabase > SQL Editor > New query > dán toàn bộ file > Run.
-- Chạy SAU file 13-quan-li-xoa-de.sql. Chạy lại nhiều lần không sao.
-- =====================================================================

-- Bảng cấu hình chung (chỉ 1 dòng). Không ai đọc được từ trình duyệt.
create table if not exists public.cau_hinh_web (
  id            int primary key default 1 check (id = 1),
  chu_mac_dinh  uuid references public.profiles(id) on delete set null
);
alter table public.cau_hinh_web enable row level security;
revoke all on public.cau_hinh_web from anon, authenticated;

do $$
declare
  email_gv text := 'thaygiaoloi1995@gmail.com';   -- <-- EMAIL CỦA BẠN
  ma_tk uuid;
  n1 int; n2 int;
begin
  select u.id into ma_tk from auth.users u join public.profiles p on p.id = u.id
  where lower(u.email) = lower(trim(email_gv)) and p.vai_tro = 'giao_vien';
  if ma_tk is null then
    raise exception 'Không tìm thấy tài khoản GIÁO VIÊN có email "%". Kiểm tra lại email.', email_gv;
  end if;

  insert into public.cau_hinh_web (id, chu_mac_dinh) values (1, ma_tk)
  on conflict (id) do update set chu_mac_dinh = excluded.chu_mac_dinh;

  update public.problems set tao_boi = ma_tk where tao_boi is null;  get diagnostics n1 = row_count;
  update public.de_thi   set tao_boi = ma_tk where tao_boi is null;  get diagnostics n2 = row_count;
  raise notice 'Đã giao % bài tập và % đề thi chưa có chủ cho %', n1, n2, email_gv;
end $$;

-- Bài/đề mới chưa ghi người sở hữu: lấy người đang đăng nhập,
-- nếu thêm bằng SQL Editor (không có ai đăng nhập) thì lấy chủ mặc định
create or replace function public.gan_chu_mac_dinh()
returns trigger
language plpgsql security definer set search_path = public as $$
begin
  if new.tao_boi is null then
    new.tao_boi := coalesce(auth.uid(), (select chu_mac_dinh from public.cau_hinh_web where id = 1));
  end if;
  return new;
end $$;

drop trigger if exists gan_chu_problems on public.problems;
create trigger gan_chu_problems before insert on public.problems
  for each row execute function public.gan_chu_mac_dinh();

drop trigger if exists gan_chu_de_thi on public.de_thi;
create trigger gan_chu_de_thi before insert on public.de_thi
  for each row execute function public.gan_chu_mac_dinh();

-- Kiểm tra: số bài, đề của từng người sở hữu
select u.email as "Người sở hữu",
       (select count(*) from public.problems p where p.tao_boi = u.id) as "Số bài tập",
       (select count(*) from public.de_thi d where d.tao_boi = u.id)   as "Số đề thi"
from auth.users u
where exists (select 1 from public.problems p where p.tao_boi = u.id)
   or exists (select 1 from public.de_thi d where d.tao_boi = u.id);
