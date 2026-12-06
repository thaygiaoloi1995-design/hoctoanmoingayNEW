-- =====================================================================
-- HỌC TOÁN MỖI NGÀY · Trợ lí AI cho giáo viên
-- Bảng ghi lại mỗi lần giáo viên hỏi trợ lí (để giới hạn số lượt mỗi ngày
-- và xem chi phí). Chỉ hàm "tro-li" (khóa máy chủ) được ghi; giáo viên
-- chỉ xem được nhật ký của chính mình.
-- Chạy trong Supabase > SQL Editor > New query > Run. Chạy lại không sao.
-- =====================================================================

create table if not exists public.tro_li_nhat_ky (
  id           bigint generated always as identity primary key,
  user_id      uuid not null references auth.users(id) on delete cascade,
  che_do       text not null default 'hoi_dap',
  co_anh       boolean not null default false,
  cau_hoi      text,                     -- 300 ký tự đầu của câu hỏi (để xem lại)
  so_token_vao integer,
  so_token_ra  integer,
  created_at   timestamptz not null default now()
);
create index if not exists tro_li_nhat_ky_user_ngay on public.tro_li_nhat_ky (user_id, created_at);

alter table public.tro_li_nhat_ky enable row level security;

drop policy if exists "Giáo viên xem nhật ký của mình" on public.tro_li_nhat_ky;
create policy "Giáo viên xem nhật ký của mình" on public.tro_li_nhat_ky
  for select to authenticated using (user_id = auth.uid());

-- Dự án này không tự cấp quyền cho bảng mới, nên cấp tay:
grant select on public.tro_li_nhat_ky to authenticated;
grant select, insert on public.tro_li_nhat_ky to service_role;
grant select on public.profiles to service_role;

-- Xem số lượt dùng trợ lí theo ngày (chạy riêng khi cần):
--   select date(created_at at time zone 'Asia/Ho_Chi_Minh') as ngay, count(*), sum(so_token_vao) as vao, sum(so_token_ra) as ra
--   from public.tro_li_nhat_ky group by 1 order by 1 desc;
