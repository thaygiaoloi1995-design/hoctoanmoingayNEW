-- =====================================================================
-- HỌC TOÁN MỖI NGÀY · Bật 3 dạng câu khách quan (CHƯA cần trang Soạn đề)
--   trac_nghiem   : 4 lựa chọn A, B, C, D
--   dung_sai      : 1 đến 4 ý, mỗi ý Đúng hoặc Sai
--   tra_loi_ngan  : học sinh điền một đáp số
--   tu_luan       : dạng cũ (mặc định)
-- Chạy trong Supabase > SQL Editor > New query > Run (SAU các file 01 đến 06).
-- Chạy lại nhiều lần cũng không sao.
-- Sau này làm trang Soạn đề vẫn chạy 07, 08, 09 bình thường.
-- =====================================================================

-- Hình vẽ kèm đề bài (dùng cùng lệnh vẽ như học sinh)
alter table public.problems add column if not exists hinh_ve text
  check (hinh_ve is null or char_length(hinh_ve) <= 3000);

-- Dạng câu
alter table public.problems add column if not exists loai text not null default 'tu_luan'
  check (loai in ('tu_luan', 'trac_nghiem', 'dung_sai', 'tra_loi_ngan'));

-- Các lựa chọn (trắc nghiệm) hoặc các ý (đúng/sai). Học sinh xem được, KHÔNG chứa đáp án.
alter table public.problems add column if not exists lua_chon jsonb;
alter table public.problems drop constraint if exists problems_lua_chon_check;
alter table public.problems add constraint problems_lua_chon_check
  check (lua_chon is null or (jsonb_typeof(lua_chon) = 'array' and jsonb_array_length(lua_chon) between 1 and 4));
