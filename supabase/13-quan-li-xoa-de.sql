-- =====================================================================
-- HỌC TOÁN MỖI NGÀY · Quản lí và xóa bài tập, đề thi (tài khoản giáo viên)
--   • "Xóa" = chuyển vào THÙNG RÁC: học sinh không còn thấy, giáo viên khôi phục được.
--   • "Xóa vĩnh viễn": chỉ khi chưa có học sinh nào làm (để không mất bài làm của học sinh).
--   • Giáo viên chỉ xóa được bài/đề do mình sở hữu (cột tao_boi).
--
-- Cách dùng:
--   1. Sửa email ở dòng  <-- SỬA EMAIL Ở ĐÂY  thành email tài khoản giáo viên của bạn.
--      Tất cả bài tập và đề thi CHƯA CÓ CHỦ (ví dụ 24 câu mẫu, 10 đề ôn tập nhập bằng SQL)
--      sẽ được giao cho tài khoản này, để bạn xóa được.
--   2. Supabase > SQL Editor > New query > dán toàn bộ file > Run. Chạy lại không sao.
-- =====================================================================

-- ---------- 1. Cột mới ----------
alter table public.problems add column if not exists tao_boi uuid references public.profiles(id) on delete set null;
alter table public.de_thi   add column if not exists tao_boi uuid references public.profiles(id) on delete set null;
alter table public.problems add column if not exists an_luc timestamptz;   -- khác null = đang ở thùng rác
alter table public.de_thi   add column if not exists an_luc timestamptz;

-- ---------- 2. Giao các bài, đề chưa có chủ cho giáo viên quản trị ----------
do $$
declare
  email_gv text := 'thaygiaoloi1995@gmail.com';   -- <-- SỬA EMAIL Ở ĐÂY
  ma_tk uuid;
  n1 int; n2 int;
begin
  select u.id into ma_tk from auth.users u join public.profiles p on p.id = u.id
  where lower(u.email) = lower(trim(email_gv)) and p.vai_tro = 'giao_vien';
  if ma_tk is null then
    raise exception 'Không tìm thấy tài khoản GIÁO VIÊN có email "%". Kiểm tra lại email, hoặc chạy file Cap quyen giao vien.sql trước.', email_gv;
  end if;
  update public.problems set tao_boi = ma_tk where tao_boi is null;  get diagnostics n1 = row_count;
  update public.de_thi   set tao_boi = ma_tk where tao_boi is null;  get diagnostics n2 = row_count;
  raise notice 'Đã giao % bài tập và % đề thi chưa có chủ cho %', n1, n2, email_gv;
end $$;

-- ---------- 3. Ai được xem ----------
-- Học sinh: không thấy bài/đề trong thùng rác, TRỪ bài/đề mình đã làm (để xem lại lịch sử).
drop policy if exists "Ai cũng xem được đề bài" on public.problems;
drop policy if exists "Xem đề bài" on public.problems;
create policy "Xem đề bài" on public.problems for select to anon, authenticated
  using (
    an_luc is null
    or tao_boi = auth.uid()
    or exists (select 1 from public.submissions s where s.problem_id = problems.id and s.user_id = auth.uid())
  );

drop policy if exists "Xem đề thi" on public.de_thi;
create policy "Xem đề thi" on public.de_thi for select to authenticated
  using (
    an_luc is null
    or tao_boi = auth.uid()
    or exists (select 1 from public.luot_thi l where l.de_thi_id = de_thi.id and l.user_id = auth.uid())
  );

-- ---------- 4. Danh sách để quản lí (kèm số bài làm của học sinh) ----------
drop function if exists public.ql_ds_bai_tap();
create function public.ql_ds_bai_tap()
returns table (id bigint, khoi_lop int, chu_de text, de_bai text, loai text, ngay_dang date,
               an_luc timestamptz, so_bai_lam bigint, trong_de_thi text)
language sql security definer set search_path = public stable as $$
  select p.id, p.khoi_lop, p.chu_de, p.de_bai, coalesce(to_jsonb(p)->>'loai', 'tu_luan'), p.ngay_dang, p.an_luc,
         (select count(*) from public.submissions s where s.problem_id = p.id),
         (select string_agg(d.ten, '; ') from public.de_thi_cau c join public.de_thi d on d.id = c.de_thi_id
           where c.problem_id = p.id and d.an_luc is null)
  from public.problems p
  where p.tao_boi = auth.uid() and public.la_giao_vien()
  order by p.an_luc nulls first, p.khoi_lop, p.ngay_dang nulls last, p.id;
$$;

drop function if exists public.ql_ds_de_thi();
create function public.ql_ds_de_thi()
returns table (id bigint, ten text, khoi_lop int, danh_muc text, thoi_gian_phut int,
               an_luc timestamptz, so_cau bigint, so_luot_thi bigint)
language sql security definer set search_path = public stable as $$
  select d.id, d.ten, d.khoi_lop, coalesce(to_jsonb(d)->>'danh_muc', 'khac'), d.thoi_gian_phut, d.an_luc,
         (select count(*) from public.de_thi_cau c where c.de_thi_id = d.id),
         (select count(*) from public.luot_thi l where l.de_thi_id = d.id)
  from public.de_thi d
  where d.tao_boi = auth.uid() and public.la_giao_vien()
  order by d.an_luc nulls first, d.khoi_lop, d.id;
$$;

-- ---------- 5. Chuyển vào thùng rác / khôi phục / xóa vĩnh viễn ----------
-- loai_muc: 'bai' (bài tập) hoặc 'de' (đề thi); viec: 'an' | 'khoi_phuc' | 'xoa_han'
drop function if exists public.ql_xoa(text, bigint, text);
create function public.ql_xoa(loai_muc text, ma bigint, viec text)
returns text
language plpgsql security definer set search_path = public as $$
declare
  so int;
  ten_de text;
begin
  if not public.la_giao_vien() then raise exception 'Chỉ giáo viên mới dùng được chức năng này'; end if;
  if viec not in ('an', 'khoi_phuc', 'xoa_han') then raise exception 'Việc không hợp lệ'; end if;

  if loai_muc = 'bai' then
    if not exists (select 1 from public.problems where id = ma and tao_boi = auth.uid()) then
      raise exception 'Bạn chỉ xóa được bài tập do mình sở hữu';
    end if;
    if viec = 'an' then
      select string_agg(d.ten, '; ') into ten_de from public.de_thi_cau c join public.de_thi d on d.id = c.de_thi_id
      where c.problem_id = ma and d.an_luc is null;
      if ten_de is not null then
        raise exception 'Bài này đang nằm trong đề thi "%". Hãy xóa đề thi đó trước.', ten_de;
      end if;
      update public.problems set an_luc = now() where id = ma;
      delete from public.giao_bai where problem_id = ma;            -- gỡ khỏi các lớp đã giao
      return 'Đã chuyển bài vào thùng rác';
    elsif viec = 'khoi_phuc' then
      update public.problems set an_luc = null where id = ma;
      return 'Đã khôi phục bài';
    else
      if not exists (select 1 from public.problems where id = ma and an_luc is not null) then
        raise exception 'Hãy chuyển bài vào thùng rác trước khi xóa vĩnh viễn';
      end if;
      select count(*) into so from public.submissions where problem_id = ma;
      if so > 0 then raise exception 'Đã có % bài làm của học sinh nên không xóa vĩnh viễn được. Bài vẫn ở thùng rác, học sinh không thấy.', so; end if;
      if exists (select 1 from public.de_thi_cau where problem_id = ma) then
        raise exception 'Bài này thuộc một đề thi (kể cả đề trong thùng rác). Hãy xóa vĩnh viễn đề thi đó trước.';
      end if;
      delete from public.problems where id = ma and an_luc is not null;
      return 'Đã xóa vĩnh viễn bài';
    end if;

  elsif loai_muc = 'de' then
    if not exists (select 1 from public.de_thi where id = ma and tao_boi = auth.uid()) then
      raise exception 'Bạn chỉ xóa được đề thi do mình sở hữu';
    end if;
    if viec = 'an' then
      update public.de_thi set an_luc = now() where id = ma;
      delete from public.giao_bai where de_thi_id = ma;
      return 'Đã chuyển đề thi vào thùng rác';
    elsif viec = 'khoi_phuc' then
      update public.de_thi set an_luc = null where id = ma;
      return 'Đã khôi phục đề thi';
    else
      if not exists (select 1 from public.de_thi where id = ma and an_luc is not null) then
        raise exception 'Hãy chuyển đề thi vào thùng rác trước khi xóa vĩnh viễn';
      end if;
      select count(*) into so from public.luot_thi where de_thi_id = ma;
      if so > 0 then raise exception 'Đã có % lượt thi của học sinh nên không xóa vĩnh viễn được. Đề vẫn ở thùng rác, học sinh không thấy.', so; end if;
      -- Xóa luôn các câu chỉ dùng trong đề này (không có ngày đăng, không ở đề khác, chưa ai làm)
      create temp table if not exists tam_cau (id bigint) on commit drop;
      delete from tam_cau;
      insert into tam_cau
        select c.problem_id from public.de_thi_cau c join public.problems p on p.id = c.problem_id
        where c.de_thi_id = ma and p.ngay_dang is null and p.tao_boi = auth.uid()
          and not exists (select 1 from public.de_thi_cau c2 where c2.problem_id = c.problem_id and c2.de_thi_id <> ma)
          and not exists (select 1 from public.submissions s where s.problem_id = c.problem_id);
      delete from public.de_thi where id = ma and an_luc is not null;
      delete from public.problems where id in (select id from tam_cau);
      return 'Đã xóa vĩnh viễn đề thi';
    end if;
  end if;
  raise exception 'Loại không hợp lệ';
end $$;

revoke all on function public.ql_ds_bai_tap(), public.ql_ds_de_thi(), public.ql_xoa(text, bigint, text) from public, anon;
grant execute on function public.ql_ds_bai_tap(), public.ql_ds_de_thi(), public.ql_xoa(text, bigint, text) to authenticated;
