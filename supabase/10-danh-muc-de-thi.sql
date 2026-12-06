-- =====================================================================
-- HỌC TOÁN MỖI NGÀY · Danh mục đề thi
--   giua_ki_1 : Ôn tập giữa kì I       cuoi_ki_1 : Ôn tập cuối kì I
--   giua_ki_2 : Ôn tập giữa kì II      cuoi_ki_2 : Ôn tập cuối kì II
--   hsg       : Đề thi chọn học sinh giỏi
--   clb       : Đề thi chọn CLB Toán
--   khac      : Đề khác (mặc định)
-- Chạy trong Supabase > SQL Editor > New query > Run (SAU file 06).
-- Chạy lại nhiều lần cũng không sao.
-- =====================================================================

alter table public.de_thi add column if not exists danh_muc text not null default 'khac';
alter table public.de_thi drop constraint if exists de_thi_danh_muc_check;
alter table public.de_thi add constraint de_thi_danh_muc_check
  check (danh_muc in ('giua_ki_1', 'cuoi_ki_1', 'giua_ki_2', 'cuoi_ki_2', 'hsg', 'clb', 'khac'));

-- Đổi danh mục cho một đề đã có, ví dụ đề số 1 thành "Ôn tập cuối kì I":
--   update public.de_thi set danh_muc = 'cuoi_ki_1' where id = 1;
