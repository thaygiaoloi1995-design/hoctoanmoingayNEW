-- =====================================================================
-- HỌC TOÁN MỖI NGÀY · Giai đoạn 6 · Thi thử, tiến độ, lớp học của giáo viên
-- Chạy trong Supabase > SQL Editor > New query > Run (chỉ chạy một lần,
-- SAU các file 01 đến 05)
-- =====================================================================


-- =====================================================================
-- PHẦN 1. THI THỬ
-- =====================================================================

-- Đề thi: một bộ nhiều câu, có thời gian làm bài
create table public.de_thi (
  id              bigint generated always as identity primary key,
  ten             text not null,
  mo_ta           text,
  khoi_lop        smallint check (khoi_lop between 6 and 12),
  thoi_gian_phut  smallint not null default 30 check (thoi_gian_phut between 1 and 240),
  created_at      timestamptz not null default now()
);

-- Các câu trong đề thi (lấy từ bảng problems)
create table public.de_thi_cau (
  de_thi_id   bigint not null references public.de_thi(id) on delete cascade,
  problem_id  bigint not null references public.problems(id) on delete cascade,
  thu_tu      smallint not null default 1,          -- câu số mấy
  he_so       numeric(4,2) not null default 1,      -- câu khó có thể cho hệ số 2
  primary key (de_thi_id, problem_id)
);

-- Mỗi lần học sinh bấm "Bắt đầu thi" là một lượt thi
create table public.luot_thi (
  id          bigint generated always as identity primary key,
  de_thi_id   bigint not null references public.de_thi(id) on delete cascade,
  user_id     uuid not null default auth.uid() references public.profiles(id) on delete cascade,
  bat_dau     timestamptz not null default now(),   -- máy chủ ghi giờ, học sinh không sửa được
  nop_luc     timestamptz                           -- lúc nộp bài (null = đang làm)
);

-- Bài làm trong lúc thi gắn với lượt thi
alter table public.submissions
  add column if not exists luot_thi_id bigint references public.luot_thi(id) on delete cascade;

-- Giờ nộp luôn do máy chủ ghi, không tin giờ của trình duyệt
create function public.ghi_gio_nop()
returns trigger
language plpgsql
set search_path = ''
as $$
begin
  new.bat_dau := old.bat_dau;
  new.de_thi_id := old.de_thi_id;
  new.user_id := old.user_id;
  new.nop_luc := now();
  return new;
end;
$$;

create trigger khi_nop_bai_thi
  before update on public.luot_thi
  for each row execute function public.ghi_gio_nop();


-- =====================================================================
-- PHẦN 2. LỚP HỌC CỦA GIÁO VIÊN
-- (Muốn một tài khoản thành giáo viên: Table Editor > profiles >
--  đổi cột vai_tro thành giao_vien)
-- =====================================================================

create table public.lop (
  id            bigint generated always as identity primary key,
  ten           text not null check (char_length(ten) between 1 and 100),
  ma_moi        text not null unique default upper(substr(md5(random()::text), 1, 6)),
  giao_vien_id  uuid not null default auth.uid() references public.profiles(id) on delete cascade,
  created_at    timestamptz not null default now()
);

create table public.lop_hoc_sinh (
  lop_id       bigint not null references public.lop(id) on delete cascade,
  hoc_sinh_id  uuid not null references public.profiles(id) on delete cascade,
  tham_gia_luc timestamptz not null default now(),
  primary key (lop_id, hoc_sinh_id)
);

-- Bài giáo viên giao cho lớp: một bài lẻ HOẶC một đề thi
create table public.giao_bai (
  id          bigint generated always as identity primary key,
  lop_id      bigint not null references public.lop(id) on delete cascade,
  problem_id  bigint references public.problems(id) on delete cascade,
  de_thi_id   bigint references public.de_thi(id) on delete cascade,
  han_nop     date,
  ghi_chu     text check (ghi_chu is null or char_length(ghi_chu) <= 500),
  created_at  timestamptz not null default now(),
  check ((problem_id is null) <> (de_thi_id is null))
);


-- =====================================================================
-- PHẦN 3. HÀM KIỂM TRA QUYỀN (dùng trong các quy tắc bảo mật)
-- security definer: chạy với quyền chủ bảng để tránh vòng lặp quy tắc
-- =====================================================================

-- Người đang đăng nhập có phải giáo viên dạy học sinh này không?
create function public.la_giao_vien_cua(hoc_sinh uuid)
returns boolean
language sql stable security definer set search_path = ''
as $$
  select exists (
    select 1 from public.lop_hoc_sinh m
    join public.lop l on l.id = m.lop_id
    where m.hoc_sinh_id = hoc_sinh and l.giao_vien_id = auth.uid()
  );
$$;

-- Người đang đăng nhập có phải giáo viên của lớp này không?
create function public.la_giao_vien_lop(lop bigint)
returns boolean
language sql stable security definer set search_path = ''
as $$
  select exists (select 1 from public.lop l where l.id = lop and l.giao_vien_id = auth.uid());
$$;

-- Người đang đăng nhập có phải học sinh trong lớp này không?
create function public.la_thanh_vien_lop(lop bigint)
returns boolean
language sql stable security definer set search_path = ''
as $$
  select exists (select 1 from public.lop_hoc_sinh m where m.lop_id = lop and m.hoc_sinh_id = auth.uid());
$$;

-- Người đang đăng nhập có vai trò giáo viên không?
create function public.la_giao_vien()
returns boolean
language sql stable security definer set search_path = ''
as $$
  select exists (select 1 from public.profiles p where p.id = auth.uid() and p.vai_tro = 'giao_vien');
$$;

-- Học sinh vào lớp bằng mã mời (không cho học sinh xem danh sách mã)
create function public.tham_gia_lop(ma text)
returns text
language plpgsql security definer set search_path = ''
as $$
declare
  lop_tim record;
begin
  if auth.uid() is null then
    raise exception 'Bạn cần đăng nhập';
  end if;
  select id, ten into lop_tim from public.lop where ma_moi = upper(trim(ma));
  if lop_tim.id is null then
    raise exception 'Mã lớp không đúng';
  end if;
  insert into public.lop_hoc_sinh (lop_id, hoc_sinh_id)
  values (lop_tim.id, auth.uid())
  on conflict do nothing;
  return lop_tim.ten;
end;
$$;

revoke execute on function public.la_giao_vien_cua(uuid), public.la_giao_vien_lop(bigint),
  public.la_thanh_vien_lop(bigint), public.la_giao_vien(), public.tham_gia_lop(text) from public, anon;
grant execute on function public.la_giao_vien_cua(uuid), public.la_giao_vien_lop(bigint),
  public.la_thanh_vien_lop(bigint), public.la_giao_vien(), public.tham_gia_lop(text) to authenticated;


-- =====================================================================
-- PHẦN 4. BẢO MẬT (Row Level Security) VÀ CẤP QUYỀN
-- =====================================================================
alter table public.de_thi        enable row level security;
alter table public.de_thi_cau    enable row level security;
alter table public.luot_thi      enable row level security;
alter table public.lop           enable row level security;
alter table public.lop_hoc_sinh  enable row level security;
alter table public.giao_bai      enable row level security;

-- Đề thi: người đã đăng nhập đều xem được
create policy "Xem đề thi" on public.de_thi for select to authenticated using (true);
create policy "Xem câu trong đề thi" on public.de_thi_cau for select to authenticated using (true);
grant select on public.de_thi, public.de_thi_cau to authenticated;

-- Lượt thi: học sinh tạo và nộp lượt của mình; giáo viên xem lượt của học sinh lớp mình
create policy "Xem lượt thi" on public.luot_thi for select to authenticated
  using ((select auth.uid()) = user_id or public.la_giao_vien_cua(user_id));
create policy "Bắt đầu thi" on public.luot_thi for insert to authenticated
  with check ((select auth.uid()) = user_id);
create policy "Nộp bài thi" on public.luot_thi for update to authenticated
  using ((select auth.uid()) = user_id and nop_luc is null)
  with check ((select auth.uid()) = user_id);
grant select on public.luot_thi to authenticated;
grant insert (de_thi_id) on public.luot_thi to authenticated;
grant update (nop_luc) on public.luot_thi to authenticated;

-- Bài làm: nộp bài trong lượt thi chỉ được khi còn giờ (cho thêm 2 phút trễ mạng)
drop policy "Nộp bài của mình" on public.submissions;
create policy "Nộp bài của mình" on public.submissions for insert to authenticated
  with check (
    (select auth.uid()) = user_id
    and (
      luot_thi_id is null
      or exists (
        select 1 from public.luot_thi l
        join public.de_thi d on d.id = l.de_thi_id
        where l.id = luot_thi_id
          and l.user_id = (select auth.uid())
          and l.nop_luc is null
          and now() <= l.bat_dau + make_interval(mins => d.thoi_gian_phut) + interval '2 minutes'
      )
    )
  );
grant insert (problem_id, cac_buoc, hinh_ve, luot_thi_id) on public.submissions to authenticated;

-- Giáo viên xem bài làm và hồ sơ của học sinh lớp mình
create policy "Giáo viên xem bài làm học sinh" on public.submissions for select to authenticated
  using (public.la_giao_vien_cua(user_id));
create policy "Giáo viên xem hồ sơ học sinh" on public.profiles for select to authenticated
  using (public.la_giao_vien_cua(id));

-- Lớp: giáo viên quản lý lớp của mình; học sinh xem lớp mình tham gia
create policy "Xem lớp" on public.lop for select to authenticated
  using (giao_vien_id = (select auth.uid()) or public.la_thanh_vien_lop(id));
create policy "Giáo viên tạo lớp" on public.lop for insert to authenticated
  with check (giao_vien_id = (select auth.uid()) and public.la_giao_vien());
create policy "Giáo viên sửa lớp" on public.lop for update to authenticated
  using (giao_vien_id = (select auth.uid())) with check (giao_vien_id = (select auth.uid()));
create policy "Giáo viên xóa lớp" on public.lop for delete to authenticated
  using (giao_vien_id = (select auth.uid()));
grant select, delete on public.lop to authenticated;
grant insert (ten), update (ten) on public.lop to authenticated;

-- Thành viên lớp: vào lớp chỉ qua hàm tham_gia_lop; giáo viên xóa được học sinh; học sinh tự rời lớp
create policy "Xem thành viên lớp" on public.lop_hoc_sinh for select to authenticated
  using (hoc_sinh_id = (select auth.uid()) or public.la_giao_vien_lop(lop_id));
create policy "Rời lớp hoặc xóa học sinh" on public.lop_hoc_sinh for delete to authenticated
  using (hoc_sinh_id = (select auth.uid()) or public.la_giao_vien_lop(lop_id));
grant select, delete on public.lop_hoc_sinh to authenticated;

-- Giao bài: giáo viên giao và xóa; học sinh trong lớp xem
create policy "Xem bài được giao" on public.giao_bai for select to authenticated
  using (public.la_giao_vien_lop(lop_id) or public.la_thanh_vien_lop(lop_id));
create policy "Giáo viên giao bài" on public.giao_bai for insert to authenticated
  with check (public.la_giao_vien_lop(lop_id));
create policy "Giáo viên xóa bài đã giao" on public.giao_bai for delete to authenticated
  using (public.la_giao_vien_lop(lop_id));
grant select, delete on public.giao_bai to authenticated;
grant insert (lop_id, problem_id, de_thi_id, han_nop, ghi_chu) on public.giao_bai to authenticated;

-- Máy chủ chấm bài (service_role) đọc được các bảng mới nếu cần
grant select on public.de_thi, public.de_thi_cau, public.luot_thi to service_role;


-- =====================================================================
-- PHẦN 5. MỘT ĐỀ THI MẪU: 3 câu lớp 9 trong 15 phút
-- =====================================================================
with de as (
  insert into public.de_thi (ten, mo_ta, khoi_lop, thoi_gian_phut)
  values ('Đề luyện lớp 9 số 1', 'Phương trình bậc hai, căn bậc hai, hệ phương trình', 9, 15)
  returning id
)
insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu)
select de.id, p.id, row_number() over (order by p.id)
from de, public.problems p
where p.khoi_lop = 9;
