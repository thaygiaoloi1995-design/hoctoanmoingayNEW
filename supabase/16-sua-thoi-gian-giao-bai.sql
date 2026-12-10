-- =====================================================================
-- HỌC TOÁN MỖI NGÀY · Sửa thời gian bài đã giao + hẹn ngày giao
-- Cách dùng: Supabase > SQL Editor > New query > dán toàn bộ file > Run
-- Chạy lại nhiều lần cũng không sao. Không cần sửa gì trong file.
--
-- Sau khi chạy:
--   • Giáo viên sửa được "Giao từ ngày", "Hạn nộp", "Lời dặn" của bài đã giao.
--   • "Giao từ ngày": học sinh chỉ thấy bài từ ngày đó (để trống = thấy ngay).
-- =====================================================================

-- 1. Cột mới: ngày bắt đầu giao
alter table public.giao_bai add column if not exists mo_tu date;

-- Hạn nộp không được trước ngày giao
alter table public.giao_bai drop constraint if exists giao_bai_han_sau_mo;
alter table public.giao_bai add constraint giao_bai_han_sau_mo
  check (mo_tu is null or han_nop is null or han_nop >= mo_tu);

-- 2. Học sinh chỉ thấy bài đã tới ngày giao (giờ Việt Nam); giáo viên luôn thấy
drop policy if exists "Xem bài được giao" on public.giao_bai;
create policy "Xem bài được giao" on public.giao_bai for select to authenticated
  using (
    public.la_giao_vien_lop(lop_id)
    or (public.la_thanh_vien_lop(lop_id)
        and (mo_tu is null or mo_tu <= (now() at time zone 'Asia/Ho_Chi_Minh')::date))
  );

-- 3. Giáo viên của lớp được sửa thời gian và lời dặn (không đổi được bài hay lớp)
drop policy if exists "Giáo viên sửa bài đã giao" on public.giao_bai;
create policy "Giáo viên sửa bài đã giao" on public.giao_bai for update to authenticated
  using (public.la_giao_vien_lop(lop_id))
  with check (public.la_giao_vien_lop(lop_id));

grant update (mo_tu, han_nop, ghi_chu) on public.giao_bai to authenticated;
grant insert (lop_id, problem_id, de_thi_id, han_nop, ghi_chu, mo_tu) on public.giao_bai to authenticated;

select 'Xong: đã bật sửa thời gian giao bài' as ket_qua;
