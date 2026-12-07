-- =====================================================================
-- HỌC TOÁN MỖI NGÀY · Giai đoạn 7: Gói trả phí, thanh toán chuyển khoản QR
--   • Học sinh chọn gói ở trang nang-cap.html -> hệ thống tạo ĐƠN có mã riêng (ví dụ HTM482913)
--   • Học sinh chuyển khoản đúng số tiền, nội dung ghi mã đơn
--   • Quản trị viên thấy tiền về thì bấm "Kích hoạt" ở trang duyet-thanh-toan.html
--   • Gói và hạn dùng do MÁY CHỦ ghi, trình duyệt không tự đổi được.
--
-- Cách dùng:
--   1. Sửa email ở dòng  <-- SỬA EMAIL Ở ĐÂY  thành email tài khoản QUẢN TRỊ (người duyệt tiền).
--   2. (Tùy chọn) sửa bảng giá ở mục 2.
--   3. Supabase > SQL Editor > New query > dán toàn bộ > Run. Chạy lại không sao.
-- =====================================================================

-- ---------- 1. Cột mới cho hồ sơ ----------
alter table public.profiles add column if not exists goi_het_han timestamptz;   -- hết hạn gói trả phí
alter table public.profiles add column if not exists la_quan_tri boolean not null default false;
-- Người dùng chỉ được sửa họ tên (đã cấp ở file 03); goi, goi_het_han, la_quan_tri chỉ máy chủ đổi được.

-- ---------- 2. Bảng giá (đơn vị: đồng) ----------
create table if not exists public.bang_gia (
  so_thang  int primary key check (so_thang > 0),
  so_tien   int not null check (so_tien > 0),
  ten       text not null,
  dang_ban  boolean not null default true
);
insert into public.bang_gia (so_thang, so_tien, ten) values
  (1,  99000,  'Gói Học sinh 1 tháng'),
  (3,  269000, 'Gói Học sinh 3 tháng'),
  (12, 899000, 'Gói Học sinh 12 tháng')
on conflict (so_thang) do update set so_tien = excluded.so_tien, ten = excluded.ten;
alter table public.bang_gia enable row level security;
drop policy if exists "Ai cũng xem bảng giá" on public.bang_gia;
create policy "Ai cũng xem bảng giá" on public.bang_gia for select to anon, authenticated using (dang_ban);
grant select on public.bang_gia to anon, authenticated;

-- ---------- 3. Đơn hàng ----------
create table if not exists public.don_hang (
  id             bigint generated always as identity primary key,
  ma_don         text not null unique,                 -- ghi vào nội dung chuyển khoản
  user_id        uuid not null references public.profiles(id) on delete cascade,
  so_thang       int not null,
  so_tien        int not null,
  trang_thai     text not null default 'cho_thanh_toan'
                 check (trang_thai in ('cho_thanh_toan', 'da_kich_hoat', 'da_huy')),
  created_at     timestamptz not null default now(),
  xu_ly_luc      timestamptz,
  xu_ly_boi      uuid references public.profiles(id),
  ghi_chu        text
);
create index if not exists don_hang_user on public.don_hang (user_id, created_at desc);
alter table public.don_hang enable row level security;
drop policy if exists "Xem đơn của mình" on public.don_hang;
create policy "Xem đơn của mình" on public.don_hang for select to authenticated using (user_id = auth.uid());
grant select on public.don_hang to authenticated;      -- tạo/sửa đơn chỉ qua các hàm bên dưới
grant select on public.don_hang, public.bang_gia to service_role;

-- ---------- 4. Quản trị viên ----------
create or replace function public.la_quan_tri()
returns boolean language sql security definer set search_path = public stable as $$
  select coalesce((select la_quan_tri from public.profiles where id = auth.uid()), false);
$$;

do $$
declare
  email_qt text := 'thaygiaoloi1995@gmail.com';   -- <-- SỬA EMAIL Ở ĐÂY
  ma_tk uuid;
begin
  select id into ma_tk from auth.users where lower(email) = lower(trim(email_qt));
  if ma_tk is null then
    raise exception 'Không tìm thấy tài khoản có email "%". Kiểm tra lại email (Authentication > Users).', email_qt;
  end if;
  update public.profiles set la_quan_tri = true where id = ma_tk;
  raise notice 'Tài khoản % là quản trị viên (duyệt thanh toán).', email_qt;
end $$;

-- ---------- 5. Học sinh tạo đơn ----------
-- Nếu đang có đơn chờ thanh toán cùng thời hạn thì dùng lại đơn đó (không tạo trùng).
drop function if exists public.tao_don(int);
create function public.tao_don(thoi_han int)
returns public.don_hang
language plpgsql security definer set search_path = public as $$
declare
  gia public.bang_gia;
  don public.don_hang;
  ma text;
begin
  if auth.uid() is null then raise exception 'Bạn cần đăng nhập để mua gói'; end if;
  select * into gia from public.bang_gia where so_thang = thoi_han and dang_ban;
  if not found then raise exception 'Thời hạn gói không hợp lệ'; end if;

  select * into don from public.don_hang
  where user_id = auth.uid() and so_thang = thoi_han and trang_thai = 'cho_thanh_toan'
    and created_at > now() - interval '3 days'
  order by created_at desc limit 1;
  if found then return don; end if;

  -- Không cho tạo quá nhiều đơn đang chờ
  if (select count(*) from public.don_hang where user_id = auth.uid() and trang_thai = 'cho_thanh_toan') >= 3 then
    raise exception 'Bạn đang có 3 đơn chờ thanh toán. Hãy thanh toán hoặc chờ đơn cũ được xử lý.';
  end if;

  loop
    ma := 'HTM' || lpad((floor(random() * 1000000))::int::text, 6, '0');
    exit when not exists (select 1 from public.don_hang where ma_don = ma);
  end loop;

  insert into public.don_hang (ma_don, user_id, so_thang, so_tien)
  values (ma, auth.uid(), gia.so_thang, gia.so_tien)
  returning * into don;
  return don;
end $$;

-- Học sinh tự hủy đơn chưa thanh toán
drop function if exists public.huy_don_cua_toi(text);
create function public.huy_don_cua_toi(ma text)
returns void language plpgsql security definer set search_path = public as $$
begin
  update public.don_hang set trang_thai = 'da_huy', xu_ly_luc = now(), ghi_chu = 'Học sinh tự hủy'
  where ma_don = upper(trim(ma)) and user_id = auth.uid() and trang_thai = 'cho_thanh_toan';
end $$;

-- ---------- 6. Quản trị viên duyệt ----------
drop function if exists public.qt_ds_don(text);
create function public.qt_ds_don(loc text default 'cho_thanh_toan')
returns table (ma_don text, email text, ho_ten text, so_thang int, so_tien int, trang_thai text,
               created_at timestamptz, xu_ly_luc timestamptz, goi_het_han timestamptz, ghi_chu text)
language sql security definer set search_path = public stable as $$
  select d.ma_don, u.email::text, p.ho_ten, d.so_thang, d.so_tien, d.trang_thai,
         d.created_at, d.xu_ly_luc, p.goi_het_han, d.ghi_chu
  from public.don_hang d
  join public.profiles p on p.id = d.user_id
  join auth.users u on u.id = d.user_id
  where public.la_quan_tri() and (loc = 'tat_ca' or d.trang_thai = loc)
  order by d.created_at desc
  limit 300;
$$;

drop function if exists public.qt_xu_ly_don(text, text, text);
create function public.qt_xu_ly_don(ma text, viec text, ghi_chu_them text default null)
returns text
language plpgsql security definer set search_path = public as $$
declare
  don public.don_hang;
  han timestamptz;
begin
  if not public.la_quan_tri() then raise exception 'Chỉ quản trị viên mới duyệt được thanh toán'; end if;
  select * into don from public.don_hang where ma_don = upper(trim(ma)) for update;
  if not found then raise exception 'Không có đơn %', ma; end if;
  if don.trang_thai <> 'cho_thanh_toan' then raise exception 'Đơn % đã được xử lý trước đó', don.ma_don; end if;

  if viec = 'kich_hoat' then
    -- Cộng dồn: nếu gói còn hạn thì gia hạn tiếp từ ngày hết hạn
    select greatest(coalesce(goi_het_han, now()), now()) + make_interval(months => don.so_thang)
      into han from public.profiles where id = don.user_id;
    update public.profiles set goi = 'hoc_sinh', goi_het_han = han where id = don.user_id;
    update public.don_hang set trang_thai = 'da_kich_hoat', xu_ly_luc = now(), xu_ly_boi = auth.uid(), ghi_chu = ghi_chu_them
    where id = don.id;
    return format('Đã kích hoạt đơn %s. Gói dùng đến %s.', don.ma_don, to_char(han at time zone 'Asia/Ho_Chi_Minh', 'DD/MM/YYYY'));
  elsif viec = 'huy' then
    update public.don_hang set trang_thai = 'da_huy', xu_ly_luc = now(), xu_ly_boi = auth.uid(), ghi_chu = ghi_chu_them
    where id = don.id;
    return format('Đã hủy đơn %s.', don.ma_don);
  end if;
  raise exception 'Việc không hợp lệ';
end $$;

revoke all on function public.tao_don(int), public.huy_don_cua_toi(text), public.qt_ds_don(text),
  public.qt_xu_ly_don(text, text, text), public.la_quan_tri() from public, anon;
grant execute on function public.tao_don(int), public.huy_don_cua_toi(text), public.qt_ds_don(text),
  public.qt_xu_ly_don(text, text, text), public.la_quan_tri() to authenticated;

-- Kiểm tra
select u.email, p.vai_tro, p.la_quan_tri from public.profiles p join auth.users u on u.id = p.id where p.la_quan_tri;
