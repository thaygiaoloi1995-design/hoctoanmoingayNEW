-- =====================================================================
-- HỌC TOÁN MỖI NGÀY · 10 đề ôn tập cuối kì I (Toán 6: 5 đề, Toán 8: 5 đề)
-- File này CÓ ĐÁP ÁN: chỉ dán vào Supabase > SQL Editor > Run, KHÔNG đưa lên GitHub.
-- Cần chạy trước: 08a-chi-them-dang-cau.sql và 10-danh-muc-de-thi.sql
-- Chạy lại không bị trùng đề (đề đã có cùng tên sẽ được bỏ qua).
-- Các câu của đề không có ngày đăng nên KHÔNG hiện ở trang Bài hôm nay.
-- =====================================================================

do $kiem_tra$ begin
  if not exists (select 1 from information_schema.columns where table_schema = 'public' and table_name = 'problems' and column_name = 'loai') then
    raise exception 'Chưa chạy file 08a-chi-them-dang-cau.sql';
  end if;
  if not exists (select 1 from information_schema.columns where table_schema = 'public' and table_name = 'de_thi' and column_name = 'danh_muc') then
    raise exception 'Chưa chạy file 10-danh-muc-de-thi.sql';
  end if;
end $kiem_tra$;

-- ---------------------------------------------------------------------
-- Đề ôn tập cuối kì I – Toán 6 – Đề 01
-- ---------------------------------------------------------------------
do $de$
declare de_id bigint; p_id bigint;
begin
  if exists (select 1 from public.de_thi where ten = 'Đề ôn tập cuối kì I – Toán 6 – Đề 01') then
    raise notice 'Bỏ qua (đã có): %', 'Đề ôn tập cuối kì I – Toán 6 – Đề 01';
    return;
  end if;
  insert into public.de_thi (ten, mo_ta, khoi_lop, thoi_gian_phut, danh_muc)
  values ('Đề ôn tập cuối kì I – Toán 6 – Đề 01', '10 câu trắc nghiệm, đúng/sai, trả lời ngắn + 11 ý tự luận. Điểm mỗi câu theo hướng dẫn chấm.', 6, 90, 'cuoi_ki_1') returning id into de_id;

  -- Câu 1: Câu 1 (trac_nghiem, 0.25 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (6, 'Ôn tập cuối kì I', 1, 'Số $20$ có bao nhiêu ước tự nhiên?', 'trac_nghiem', '["$4$", "$5$", "$6$", "$8$"]'::jsonb, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'C', null);
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 1, 0.25);

  -- Câu 2: Câu 2 (trac_nghiem, 0.25 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (6, 'Ôn tập cuối kì I', 1, 'Sắp xếp các số nguyên $0;\ - 5;\ 3;\ - 13;\ 8$ theo thứ tự tăng dần, ta được kết quả nào dưới đây?', 'trac_nghiem', '["$- 13;\\ - 5;\\ 0;\\ 3;\\ 8$", "$8;\\ 3;\\ 0;\\ - 5;\\ - 13$", "$- 13;\\ 0;\\ - 5;\\ 3;\\ 8$", "$0;\\ 3;\\ - 5;\\ 8;\\ - 13$"]'::jsonb, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'A', null);
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 2, 0.25);

  -- Câu 3: Câu 3 (trac_nghiem, 0.25 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (6, 'Ôn tập cuối kì I', 1, 'Giá trị của biểu thức $( - 2)^{3} + 5 \cdot ( - 4) - ( - 30)$ là:', 'trac_nghiem', '["$4$", "$- 2$", "$- 58$", "$2$"]'::jsonb, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'D', null);
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 3, 0.25);

  -- Câu 4: Câu 4 (trac_nghiem, 0.25 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (6, 'Ôn tập cuối kì I', 1, 'Dòng chữ dưới đây có bao nhiêu chữ cái có trục đối xứng? (Mỗi chữ cái xuất hiện bao nhiêu lần thì được tính bấy nhiêu lần)', 'trac_nghiem', '["$4$", "$5$", "$6$", "$7$"]'::jsonb, 'anh hinh-de/cki-6-01-cau4.png', null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'B', null);
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 4, 0.25);

  -- Câu 5: Câu 5 (dung_sai, 0.25 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (6, 'Ôn tập cuối kì I', 1, 'Xét tính đúng sai của khẳng định sau:', 'dung_sai', '["Số nguyên tố nhỏ nhất có hai chữ số là $11$ và số nguyên tố lớn nhất có hai chữ số là $97$."]'::jsonb, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'D', null);
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 5, 0.25);

  -- Câu 6: Câu 6 (dung_sai, 0.25 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (6, 'Ôn tập cuối kì I', 1, 'Xét tính đúng sai của khẳng định sau:', 'dung_sai', '["$( - 1)^{2026} + ( - 1)^{2027} = 0$."]'::jsonb, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'D', null);
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 6, 0.25);

  -- Câu 7: Câu 7 (dung_sai, 0.25 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (6, 'Ôn tập cuối kì I', 1, 'Xét tính đúng sai của khẳng định sau:', 'dung_sai', '["Có đúng $6$ số nguyên $x$ thỏa mãn $- 3 < x \\leq 2$."]'::jsonb, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'S', null);
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 7, 0.25);

  -- Câu 8: Câu 8 (dung_sai, 0.25 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (6, 'Ôn tập cuối kì I', 1, 'Xét tính đúng sai của khẳng định sau:', 'dung_sai', '["Hình thang cân có tâm đối xứng."]'::jsonb, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'S', null);
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 8, 0.25);

  -- Câu 9: Câu 9 (tra_loi_ngan, 0.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (6, 'Ôn tập cuối kì I', 1, 'Nhiệt độ trong một chiếc tủ đông là $- 18\,^{\circ}C$. Do mất điện nên cứ mỗi giờ nhiệt độ trong tủ tăng thêm $4\,^{\circ}C$. Hỏi sau $3$ giờ mất điện, nhiệt độ trong tủ là bao nhiêu độ C?', 'tra_loi_ngan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '-6', 'Đáp số: $- 6\,^{\circ}C$');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 9, 0.5);

  -- Câu 10: Câu 10 (tra_loi_ngan, 0.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (6, 'Ôn tập cuối kì I', 1, 'Một mảnh vải hình chữ nhật dài $14\ m$, rộng $9\ m$. Người ta cắt bỏ ở một góc mảnh vải một hình vuông có cạnh $3\ m$. Tính diện tích phần vải còn lại (đơn vị: $m^{2}$).', 'tra_loi_ngan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '117', 'Đáp số: $117\ m^{2}$');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 10, 0.5);

  -- Câu 11: Bài 1a (tu_luan, 0.75 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (6, 'Ôn tập cuối kì I', 2, 'Bài 1. Thực hiện phép tính (tính hợp lí nếu có thể):
a) $( - 140) + 96 + 140 - ( - 54)$', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$150$', '$( - 140) + 96 + 140 - ( - 54) = \left\lbrack ( - 140) + 140 \right\rbrack + (96 + 54) = 0 + 150 = \mathbf{150}$');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 11, 0.75);

  -- Câu 12: Bài 1b (tu_luan, 0.75 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (6, 'Ôn tập cuối kì I', 2, 'Bài 1. Thực hiện phép tính (tính hợp lí nếu có thể):
b) $\left\lbrack ( - 6) \cdot 57 + ( - 6) \cdot 43 \right\rbrack:( - 20)$', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$30$', '$\left\lbrack ( - 6) \cdot 57 + ( - 6) \cdot 43 \right\rbrack:( - 20) = ( - 6) \cdot (57 + 43):( - 20) = ( - 6) \cdot 100:( - 20) = ( - 600):( - 20) = \mathbf{30}$');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 12, 0.75);

  -- Câu 13: Bài 1c (tu_luan, 0.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (6, 'Ôn tập cuối kì I', 2, 'Bài 1. Thực hiện phép tính (tính hợp lí nếu có thể):
c) $3^{4}:9 + \left\lbrack ( - 2)^{3} + 4 \cdot (13 - 8) \right\rbrack \cdot 2 - 5$', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$28$', '$3^{4}:9 + \left\lbrack ( - 2)^{3} + 4 \cdot (13 - 8) \right\rbrack \cdot 2 - 5 = 81:9 + \lbrack - 8 + 4 \cdot 5\rbrack \cdot 2 - 5 = 9 + 12 \cdot 2 - 5 = 9 + 24 - 5 = \mathbf{28}$');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 13, 0.5);

  -- Câu 14: Bài 2a (tu_luan, 0.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (6, 'Ôn tập cuối kì I', 2, 'Bài 2. Tìm $x\mathbb{\in Z}$, biết:
a) $( - 3) \cdot (x - 2) + 10 = - 5$', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$x = 7$', '$( - 3) \cdot (x - 2) = - 5 - 10 = - 15 \Rightarrow x - 2 = 5 \Rightarrow \mathbf{x = 7}$');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 14, 0.5);

  -- Câu 15: Bài 2b (tu_luan, 0.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (6, 'Ôn tập cuối kì I', 2, 'Bài 2. Tìm $x\mathbb{\in Z}$, biết:
b) $3 \cdot 2^{x} = 96$', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$x = 5$', '$2^{x} = 96:3 = 32 = 2^{5} \Rightarrow \mathbf{x = 5}$');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 15, 0.5);

  -- Câu 16: Bài 2c (tu_luan, 0.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (6, 'Ôn tập cuối kì I', 2, 'Bài 2. Tìm $x\mathbb{\in Z}$, biết:
c) $(x - 6)^{2} - 3 = 13$', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$x = 10$ hoặc $x = 2$', '$(x - 6)^{2} = 13 + 3 = 16 = 4^{2} = ( - 4)^{2}$
$\Rightarrow x - 6 = 4$ hoặc $x - 6 = - 4 \Rightarrow \mathbf{x = 10}$ hoặc $\mathbf{x = 2}$');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 16, 0.5);

  -- Câu 17: Bài 3 (tu_luan, 2.0 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (6, 'Ôn tập cuối kì I', 2, 'Bài 3. Một cửa hàng có số viên gạch trong khoảng từ $200$ đến $500$ viên. Khi xếp số gạch thành từng chồng $4$ viên, $6$ viên hoặc $10$ viên thì đều thiếu $2$ viên mới đủ một chồng, nhưng khi xếp thành từng chồng $17$ viên thì vừa đủ. Tính số viên gạch của cửa hàng.', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$238$', 'Gọi số viên gạch của một cửa hàng là $a$ ($a \in \mathbb{N}^{*}$, $200 < a < 500$).
Xếp số gạch thành từng chồng $4$ viên, $6$ viên hoặc $10$ viên đều thiếu $2$ viên mới đủ chồng nên $(a + 2) \in \text{BC}(4,6,10)$.
Ta có: $4 = 2^{2};\ 6 = 2 \cdot 3;\ 10 = 2 \cdot 5$
$\Rightarrow \text{BCNN}(4,6,10) = 2^{2} \cdot 3 \cdot 5 = 60$.
$\Rightarrow a + 2 \in \text{BC}(4,6,10) = \{ 0;\ 60;\ 120;\ 180;\ \ldots\}$
$\Rightarrow a \in \{ 58;\ 118;\ \ldots;\ 238;\ 298;\ 358;\ 418;\ 478;\ 538;\ \ldots\}$.
Vì $200 < a < 500$ nên $a \in \{ 238;\ 298;\ 358;\ 418;\ 478\}$.
Xếp thành từng chồng $17$ viên thì vừa đủ nên $a \vdots 17$, chỉ có $238 = 17 \cdot 14$ chia hết cho $17$
nên $a = 238$. Kết luận: cửa hàng có $\mathbf{238}$ viên gạch.');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 17, 2.0);

  -- Câu 18: Bài 4a (tu_luan, 0.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (6, 'Ôn tập cuối kì I', 2, 'Bài 4. Một mảnh đất có dạng chữ L như hình vẽ (các góc đều vuông): đáy dài $20\ m$, chiều cao $15\ m$; phần khuyết ở góc trên bên phải là hình chữ nhật có chiều dài $8\ m$ và chiều rộng $6\ m$.
a) Tính chu vi và diện tích mảnh đất.', 'tu_luan', null, 'anh hinh-de/cki-6-01-bai4a.png', null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Chu vi $70$ m; diện tích $252\ m^2$', 'Hai cạnh còn lại có độ dài $15 - 6 = 9\ (m)$ và $20 - 8 = 12\ (m)$.
Chu vi mảnh đất: $20 + 9 + 8 + 6 + 12 + 15 = 70\ (m)$.
Diện tích mảnh đất bằng diện tích hình chữ nhật $20\ m \times 15\ m$ trừ diện tích phần khuyết:
$20 \cdot 15 - 8 \cdot 6 = 300 - 48 = 252\ \left( m^{2} \right)$.');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 18, 0.5);

  -- Câu 19: Bài 4b (tu_luan, 0.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (6, 'Ôn tập cuối kì I', 2, 'Bài 4. Một mảnh đất có dạng chữ L như hình vẽ (các góc đều vuông): đáy dài $20\ m$, chiều cao $15\ m$; phần khuyết ở góc trên bên phải là hình chữ nhật có chiều dài $8\ m$ và chiều rộng $6\ m$.
b) Người ta làm hàng rào xung quanh mảnh đất với giá $150\, 000$ đồng$/m$ và trồng cỏ toàn bộ mảnh đất với giá $30\, 000$ đồng$/m^{2}$. Tính tổng chi phí.', 'tu_luan', null, 'anh hinh-de/cki-6-01-bai4a.png', null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$18\,060\,000$', 'Tiền làm hàng rào: $70 \cdot 150\, 000 = 10\, 500\, 000$ (đồng).
Tiền trồng cỏ: $252 \cdot 30\, 000 = 7\, 560\, 000$ (đồng).
Tổng chi phí: $10\, 500\, 000 + 7\, 560\, 000 = \mathbf{18\, 060\, 000}$ (đồng).');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 19, 0.5);

  -- Câu 20: Bài 5a (tu_luan, 0.25 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (6, 'Ôn tập cuối kì I', 3, 'Bài 5. a) Tìm số nguyên tố $p$ sao cho $2p^{2} + 1$ cũng là số nguyên tố.', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$p = 3$', 'Với $p = 2$ thì $2p^{2} + 1 = 9$ là hợp số (loại). Với $p = 3$ thì $2p^{2} + 1 = 19$ là số nguyên tố (thỏa mãn).
Với $p > 3$: $p = 3k + 1$ hoặc $p = 3k + 2$ nên $p^{2} = 9k^{2} + 6k + 1$ hoặc $p^{2} = 9k^{2} + 12k + 4$, trong cả hai trường hợp $p^{2}$ chia $3$ dư $1$. Khi đó $2p^{2} + 1$ chia $3$ dư $2 \cdot 1 + 1 = 3$, tức là $2p^{2} + 1 \vdots 3$ và $2p^{2} + 1 > 3$ nên là hợp số (loại). Vậy $\mathbf{p = 3}$.');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 20, 0.25);

  -- Câu 21: Bài 5b (tu_luan, 0.25 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (6, 'Ôn tập cuối kì I', 3, 'Bài 5. b) Chín số, gồm tám số $1$ và một số $- 1$, được viết quanh một vòng tròn. Mỗi lượt, chọn hai số kề nhau rồi đổi dấu cả hai số đó. Hỏi sau một số hữu hạn lượt, có thể làm cho cả chín số đều bằng $1$ hay không? Vì sao?', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'không thể', 'Gọi $T$ là tích của chín số trên vòng tròn. Lúc đầu $T = 1^{8} \cdot ( - 1) = - 1$.
Đổi dấu hai số $a,b$ thì tích $a \cdot b$ không đổi (vì $( - a) \cdot ( - b) = a \cdot b$) nên $T$ luôn bằng $- 1$ sau mỗi lượt.
Nếu cả chín số đều bằng $1$ thì $T = 1 \neq - 1$. Vậy không thể.');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 21, 0.25);

end $de$;

-- ---------------------------------------------------------------------
-- Đề ôn tập cuối kì I – Toán 6 – Đề 02
-- ---------------------------------------------------------------------
do $de$
declare de_id bigint; p_id bigint;
begin
  if exists (select 1 from public.de_thi where ten = 'Đề ôn tập cuối kì I – Toán 6 – Đề 02') then
    raise notice 'Bỏ qua (đã có): %', 'Đề ôn tập cuối kì I – Toán 6 – Đề 02';
    return;
  end if;
  insert into public.de_thi (ten, mo_ta, khoi_lop, thoi_gian_phut, danh_muc)
  values ('Đề ôn tập cuối kì I – Toán 6 – Đề 02', '10 câu trắc nghiệm, đúng/sai, trả lời ngắn + 11 ý tự luận. Điểm mỗi câu theo hướng dẫn chấm.', 6, 90, 'cuoi_ki_1') returning id into de_id;

  -- Câu 1: Câu 1 (trac_nghiem, 0.25 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (6, 'Ôn tập cuối kì I', 1, 'Số nào dưới đây là bội chung của $6$ và $9$?', 'trac_nghiem', '["$12$", "$27$", "$45$", "$54$"]'::jsonb, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'D', null);
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 1, 0.25);

  -- Câu 2: Câu 2 (trac_nghiem, 0.25 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (6, 'Ôn tập cuối kì I', 1, 'Sắp xếp các số nguyên $12;\ - 12;\ 5;\ - 7;\ 0$ theo thứ tự giảm dần, ta được kết quả nào dưới đây?', 'trac_nghiem', '["$- 12;\\ - 7;\\ 0;\\ 5;\\ 12$", "$12;\\ 5;\\ 0;\\ - 7;\\ - 12$", "$12;\\ 0;\\ 5;\\ - 7;\\ - 12$", "$12;\\ - 12;\\ - 7;\\ 5;\\ 0$"]'::jsonb, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'B', null);
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 2, 0.25);

  -- Câu 3: Câu 3 (trac_nghiem, 0.25 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (6, 'Ôn tập cuối kì I', 1, 'Giá trị của biểu thức $45:( - 9) - ( - 6) \cdot 3 + 2$ là:', 'trac_nghiem', '["$- 21$", "$11$", "$- 11$", "$15$"]'::jsonb, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'D', null);
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 3, 0.25);

  -- Câu 4: Câu 4 (trac_nghiem, 0.25 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (6, 'Ôn tập cuối kì I', 1, 'Dòng chữ dưới đây có bao nhiêu chữ cái có trục đối xứng? (Mỗi chữ cái xuất hiện bao nhiêu lần thì được tính bấy nhiêu lần)', 'trac_nghiem', '["$5$", "$6$", "$7$", "$8$"]'::jsonb, 'anh hinh-de/cki-6-02-cau4.png', null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'C', null);
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 4, 0.25);

  -- Câu 5: Câu 5 (dung_sai, 0.25 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (6, 'Ôn tập cuối kì I', 1, 'Xét tính đúng sai của khẳng định sau:', 'dung_sai', '["Số $2^{3} \\cdot 5 + 7$ là số nguyên tố."]'::jsonb, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'D', null);
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 5, 0.25);

  -- Câu 6: Câu 6 (dung_sai, 0.25 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (6, 'Ôn tập cuối kì I', 1, 'Xét tính đúng sai của khẳng định sau:', 'dung_sai', '["Tích của $4$ số nguyên âm là một số nguyên dương."]'::jsonb, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'D', null);
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 6, 0.25);

  -- Câu 7: Câu 7 (dung_sai, 0.25 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (6, 'Ôn tập cuối kì I', 1, 'Xét tính đúng sai của khẳng định sau:', 'dung_sai', '["$- ( - 3 + 7) - (5 - 9) = 0$."]'::jsonb, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'D', null);
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 7, 0.25);

  -- Câu 8: Câu 8 (dung_sai, 0.25 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (6, 'Ôn tập cuối kì I', 1, 'Xét tính đúng sai của khẳng định sau:', 'dung_sai', '["Tam giác cân (không phải tam giác đều) có $3$ trục đối xứng."]'::jsonb, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'S', null);
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 8, 0.25);

  -- Câu 9: Câu 9 (tra_loi_ngan, 0.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (6, 'Ôn tập cuối kì I', 1, 'Đỉnh núi $A$ cao $2\, 300\ m$ so với mực nước biển, còn đáy hồ $B$ nằm ở độ cao $- 45\ m$ so với mực nước biển. Hỏi đỉnh núi $A$ cao hơn đáy hồ $B$ bao nhiêu mét?', 'tra_loi_ngan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '2345', 'Đáp số: $2\, 345\ m$');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 9, 0.5);

  -- Câu 10: Câu 10 (tra_loi_ngan, 0.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (6, 'Ôn tập cuối kì I', 1, 'Một miếng bìa hình bình hành có chu vi $76\ cm$ và một cạnh dài $22\ cm$. Tính độ dài cạnh kề với cạnh đó (đơn vị: $cm$).', 'tra_loi_ngan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '16', 'Đáp số: $16\ cm$');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 10, 0.5);

  -- Câu 11: Bài 1a (tu_luan, 0.75 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (6, 'Ôn tập cuối kì I', 2, 'Bài 1. Thực hiện phép tính (tính hợp lí nếu có thể):
a) $( - 39) + 42 + 39 + ( - 62)$', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$- 20$', '$( - 39) + 42 + 39 + ( - 62) = \left\lbrack ( - 39) + 39 \right\rbrack + \left\lbrack 42 + ( - 62) \right\rbrack = 0 + ( - 20) = \mathbf{- 20}$');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 11, 0.75);

  -- Câu 12: Bài 1b (tu_luan, 0.75 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (6, 'Ôn tập cuối kì I', 2, 'Bài 1. Thực hiện phép tính (tính hợp lí nếu có thể):
b) $\left\lbrack ( - 5) \cdot 28 + 28 \cdot ( - 15) \right\rbrack:( - 40)$', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$14$', '$\left\lbrack ( - 5) \cdot 28 + 28 \cdot ( - 15) \right\rbrack:( - 40) = 28 \cdot \left\lbrack ( - 5) + ( - 15) \right\rbrack:( - 40) = 28 \cdot ( - 20):( - 40) = ( - 560):( - 40) = \mathbf{14}$');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 12, 0.75);

  -- Câu 13: Bài 1c (tu_luan, 0.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (6, 'Ôn tập cuối kì I', 2, 'Bài 1. Thực hiện phép tính (tính hợp lí nếu có thể):
c) $( - 3)^{2} \cdot 5 - 2 \cdot \left\lbrack 4^{3}:8 + (15 - 3 \cdot 2) \right\rbrack$', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$11$', '$( - 3)^{2} \cdot 5 - 2 \cdot \left\lbrack 4^{3}:8 + (15 - 3 \cdot 2) \right\rbrack = 9 \cdot 5 - 2 \cdot \left\lbrack 64:8 + (15 - 6) \right\rbrack = 45 - 2 \cdot \lbrack 8 + 9\rbrack = 45 - 34 = \mathbf{11}$');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 13, 0.5);

  -- Câu 14: Bài 2a (tu_luan, 0.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (6, 'Ôn tập cuối kì I', 2, 'Bài 2. Tìm $x\mathbb{\in Z}$, biết:
a) $12 - 3 \cdot (x + 2) = - 9$', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$x = 5$', '$3 \cdot (x + 2) = 12 - ( - 9) = 21 \Rightarrow x + 2 = 7 \Rightarrow \mathbf{x = 5}$');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 14, 0.5);

  -- Câu 15: Bài 2b (tu_luan, 0.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (6, 'Ôn tập cuối kì I', 2, 'Bài 2. Tìm $x\mathbb{\in Z}$, biết:
b) $4^{x + 1} = 64$', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$x = 2$', '$4^{x + 1} = 64 = 4^{3} \Rightarrow x + 1 = 3 \Rightarrow \mathbf{x = 2}$');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 15, 0.5);

  -- Câu 16: Bài 2c (tu_luan, 0.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (6, 'Ôn tập cuối kì I', 2, 'Bài 2. Tìm $x\mathbb{\in Z}$, biết:
c) $(x + 4)^{3} + 5 = - 22$', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$x = - 7$', '$(x + 4)^{3} = - 22 - 5 = - 27 = ( - 3)^{3} \Rightarrow x + 4 = - 3 \Rightarrow \mathbf{x = - 7}$');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 16, 0.5);

  -- Câu 17: Bài 3 (tu_luan, 2.0 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (6, 'Ôn tập cuối kì I', 2, 'Bài 3. Một tiệm bánh có số bánh trong khoảng từ $100$ đến $200$ chiếc. Khi đóng số bánh vào các hộp $6$ chiếc, $10$ chiếc hoặc $15$ chiếc thì đều thừa $1$ chiếc, nhưng khi đóng vào các hộp $11$ chiếc thì vừa đủ. Tính số bánh của tiệm.', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$121$', 'Gọi số chiếc bánh của một tiệm là $a$ ($a \in \mathbb{N}^{*}$, $100 < a < 200$).
Đóng số bánh vào các hộp $6$ chiếc, $10$ chiếc hoặc $15$ chiếc đều thừa $1$ chiếc nên $(a - 1) \in \text{BC}(6,10,15)$.
Ta có: $6 = 2 \cdot 3;\ 10 = 2 \cdot 5;\ 15 = 3 \cdot 5$
$\Rightarrow \text{BCNN}(6,10,15) = 2 \cdot 3 \cdot 5 = 30$.
$\Rightarrow a - 1 \in \text{BC}(6,10,15) = \{ 0;\ 30;\ 60;\ 90;\ \ldots\}$
$\Rightarrow a \in \{ 1;\ 31;\ \ldots;\ 121;\ 151;\ 181;\ 211;\ \ldots\}$.
Vì $100 < a < 200$ nên $a \in \{ 121;\ 151;\ 181\}$.
Đóng vào các hộp $11$ chiếc thì vừa đủ nên $a \vdots 11$, chỉ có $121 = 11 \cdot 11$ chia hết cho $11$
nên $a = 121$. Kết luận: tiệm có $\mathbf{121}$ chiếc bánh.');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 17, 2.0);

  -- Câu 18: Bài 4a (tu_luan, 0.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (6, 'Ôn tập cuối kì I', 2, 'Bài 4. Một mảnh vườn hình chữ nhật có chiều dài $36\ m$ và chiều rộng $24\ m$. Người ta rào xung quanh mảnh vườn, chỉ chừa lại một cổng ra vào rộng $4\ m$ (hình vẽ).
a) Tính chu vi và diện tích mảnh vườn.', 'tu_luan', null, 'anh hinh-de/cki-6-02-bai4a.png', null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Chu vi $120$ m; diện tích $864\ m^2$', 'Chu vi mảnh vườn: $(36 + 24) \cdot 2 = 120\ (m)$.
Diện tích mảnh vườn: $36 \cdot 24 = 864\ \left( m^{2} \right)$.');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 18, 0.5);

  -- Câu 19: Bài 4b (tu_luan, 0.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (6, 'Ôn tập cuối kì I', 2, 'Bài 4. Một mảnh vườn hình chữ nhật có chiều dài $36\ m$ và chiều rộng $24\ m$. Người ta rào xung quanh mảnh vườn, chỉ chừa lại một cổng ra vào rộng $4\ m$ (hình vẽ).
b) Biết giá làm hàng rào là $150\, 000$ đồng$/m$. Tính số tiền làm hàng rào.', 'tu_luan', null, 'anh hinh-de/cki-6-02-bai4a.png', null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$17\,400\,000$', 'Chiều dài đoạn hàng rào: $120 - 4 = 116\ (m)$ (không rào đoạn cổng).
Số tiền làm hàng rào: $116 \cdot 150\, 000 = \mathbf{17\, 400\, 000}$ (đồng).');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 19, 0.5);

  -- Câu 20: Bài 5a (tu_luan, 0.25 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (6, 'Ôn tập cuối kì I', 3, 'Bài 5. a) Tìm số chính phương có bốn chữ số dạng $\overline{aabb}$ (với $a,b$ là các chữ số, $a \neq 0$).', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$7744$', 'Ta có $\overline{aabb} = 1\, 100a + 11b = 11 \cdot (100a + b)$. Vì $\overline{aabb}$ là số chính phương chia hết cho số nguyên tố $11$ nên $\overline{aabb}$ chia hết cho $11^{2} = 121$, suy ra $(100a + b) \vdots 11$. Mà $100a + b = 99a + (a + b)$ nên $(a + b) \vdots 11$. Vì $1 \leq a + b \leq 18$ nên $a + b = 11$.
Khi đó $\overline{aabb} = 11 \cdot (100a + 11 - a) = 11 \cdot 11 \cdot (9a + 1) = 121 \cdot (9a + 1)$, nên $9a + 1$ phải là số chính phương với $2 \leq a \leq 9$.
Thử $a = 2;3;\ldots;9$ thì $9a + 1 = 19;28;37;46;55;64;73;82$, chỉ có $a = 7$ cho $64 = 8^{2}$. Khi đó $b = 4$ và $\overline{aabb} = 121 \cdot 64 = \mathbf{7744} = 88^{2}$.');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 20, 0.25);

  -- Câu 21: Bài 5b (tu_luan, 0.25 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (6, 'Ôn tập cuối kì I', 3, 'Bài 5. b) Cho bảng ô vuông $3 \times 3$, trong đó ô ở giữa ghi số $- 1$ và $8$ ô còn lại đều ghi số $1$. Mỗi lượt, chọn một hình vuông $2 \times 2$ gồm $4$ ô trong bảng rồi đổi dấu cả $4$ số trong đó. Hỏi sau một số hữu hạn lượt, có thể làm cho cả $9$ ô đều ghi số $1$ hay không? Vì sao?', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'không thể', 'Gọi $T$ là tích của $9$ số trong bảng. Lúc đầu $T = 1^{8} \cdot ( - 1) = - 1$.
Mỗi lượt đổi dấu $4$ số nên $T$ được nhân với $( - 1)^{4} = 1$, tức là $T$ không đổi, luôn bằng $- 1$.
Nếu cả $9$ ô đều ghi $1$ thì $T = 1 \neq - 1$. Vậy không thể.');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 21, 0.25);

end $de$;

-- ---------------------------------------------------------------------
-- Đề ôn tập cuối kì I – Toán 6 – Đề 03
-- ---------------------------------------------------------------------
do $de$
declare de_id bigint; p_id bigint;
begin
  if exists (select 1 from public.de_thi where ten = 'Đề ôn tập cuối kì I – Toán 6 – Đề 03') then
    raise notice 'Bỏ qua (đã có): %', 'Đề ôn tập cuối kì I – Toán 6 – Đề 03';
    return;
  end if;
  insert into public.de_thi (ten, mo_ta, khoi_lop, thoi_gian_phut, danh_muc)
  values ('Đề ôn tập cuối kì I – Toán 6 – Đề 03', '10 câu trắc nghiệm, đúng/sai, trả lời ngắn + 11 ý tự luận. Điểm mỗi câu theo hướng dẫn chấm.', 6, 90, 'cuoi_ki_1') returning id into de_id;

  -- Câu 1: Câu 1 (trac_nghiem, 0.25 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (6, 'Ôn tập cuối kì I', 1, 'Có bao nhiêu số tự nhiên $x$ thỏa mãn $x \in \text{B}(5)$ và $12 \leq x \leq 28$?', 'trac_nghiem', '["$2$", "$3$", "$4$", "$5$"]'::jsonb, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'B', null);
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 1, 0.25);

  -- Câu 2: Câu 2 (trac_nghiem, 0.25 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (6, 'Ôn tập cuối kì I', 1, 'Sắp xếp các số nguyên $- 1;\ 6;\ - 8;\ 2;\ - 3$ theo thứ tự tăng dần, ta được kết quả nào dưới đây?', 'trac_nghiem', '["$6;\\ 2;\\ - 1;\\ - 3;\\ - 8$", "$- 8;\\ - 1;\\ - 3;\\ 2;\\ 6$", "$- 1;\\ 2;\\ - 3;\\ 6;\\ - 8$", "$- 8;\\ - 3;\\ - 1;\\ 2;\\ 6$"]'::jsonb, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'D', null);
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 2, 0.25);

  -- Câu 3: Câu 3 (trac_nghiem, 0.25 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (6, 'Ôn tập cuối kì I', 1, 'Giá trị của biểu thức $( - 7) \cdot ( - 4) - 36:( - 4) + ( - 10)$ là:', 'trac_nghiem', '["$27$", "$9$", "$47$", "$- 27$"]'::jsonb, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'A', null);
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 3, 0.25);

  -- Câu 4: Câu 4 (trac_nghiem, 0.25 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (6, 'Ôn tập cuối kì I', 1, 'Dòng chữ dưới đây có bao nhiêu chữ cái có tâm đối xứng? (Mỗi chữ cái xuất hiện bao nhiêu lần thì được tính bấy nhiêu lần)', 'trac_nghiem', '["$1$", "$2$", "$3$", "$4$"]'::jsonb, 'anh hinh-de/cki-6-03-cau4.png', null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'C', null);
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 4, 0.25);

  -- Câu 5: Câu 5 (dung_sai, 0.25 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (6, 'Ôn tập cuối kì I', 1, 'Xét tính đúng sai của khẳng định sau:', 'dung_sai', '["Mọi số nguyên tố đều là số lẻ."]'::jsonb, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'S', null);
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 5, 0.25);

  -- Câu 6: Câu 6 (dung_sai, 0.25 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (6, 'Ôn tập cuối kì I', 1, 'Xét tính đúng sai của khẳng định sau:', 'dung_sai', '["Thương của hai số nguyên âm là một số nguyên âm."]'::jsonb, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'S', null);
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 6, 0.25);

  -- Câu 7: Câu 7 (dung_sai, 0.25 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (6, 'Ôn tập cuối kì I', 1, 'Xét tính đúng sai của khẳng định sau:', 'dung_sai', '["Nếu $a - b = 5$ thì $(a + 3) - (b + 3) = 8$."]'::jsonb, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'S', null);
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 7, 0.25);

  -- Câu 8: Câu 8 (dung_sai, 0.25 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (6, 'Ôn tập cuối kì I', 1, 'Xét tính đúng sai của khẳng định sau:', 'dung_sai', '["Hình lục giác đều có $6$ trục đối xứng và có tâm đối xứng."]'::jsonb, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'D', null);
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 8, 0.25);

  -- Câu 9: Câu 9 (tra_loi_ngan, 0.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (6, 'Ôn tập cuối kì I', 1, 'Cửa hàng ghi sổ như sau: tháng $1$ lãi $15$ triệu đồng, tháng $2$ lỗ $22$ triệu đồng, tháng $3$ lãi $9$ triệu đồng, tháng $4$ lỗ $6$ triệu đồng. Hỏi sau $4$ tháng cửa hàng lãi hay lỗ bao nhiêu triệu đồng? (Ghi số dương nếu lãi, số âm nếu lỗ.)', 'tra_loi_ngan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '-4', 'Đáp số: Lỗ $4$ triệu đồng');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 9, 0.5);

  -- Câu 10: Câu 10 (tra_loi_ngan, 0.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (6, 'Ôn tập cuối kì I', 1, 'Một hình chữ nhật có diện tích $240\ m^{2}$ và chiều rộng $12\ m$. Tính chu vi hình chữ nhật (đơn vị: $m$).', 'tra_loi_ngan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '64', 'Đáp số: $64\ m$');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 10, 0.5);

  -- Câu 11: Bài 1a (tu_luan, 0.75 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (6, 'Ôn tập cuối kì I', 2, 'Bài 1. Thực hiện phép tính (tính hợp lí nếu có thể):
a) $( - 250) + 79 + 250 + ( - 29)$', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$50$', '$( - 250) + 79 + 250 + ( - 29) = \left\lbrack ( - 250) + 250 \right\rbrack + \left\lbrack 79 + ( - 29) \right\rbrack = 0 + 50 = \mathbf{50}$');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 11, 0.75);

  -- Câu 12: Bài 1b (tu_luan, 0.75 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (6, 'Ôn tập cuối kì I', 2, 'Bài 1. Thực hiện phép tính (tính hợp lí nếu có thể):
b) $\left\lbrack ( - 13) \cdot 36 + ( - 13) \cdot 64 \right\rbrack:26$', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$- 50$', '$\left\lbrack ( - 13) \cdot 36 + ( - 13) \cdot 64 \right\rbrack:26 = ( - 13) \cdot (36 + 64):26 = ( - 13) \cdot 100:26 = ( - 1\, 300):26 = \mathbf{- 50}$');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 12, 0.75);

  -- Câu 13: Bài 1c (tu_luan, 0.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (6, 'Ôn tập cuối kì I', 2, 'Bài 1. Thực hiện phép tính (tính hợp lí nếu có thể):
c) $2^{3} \cdot 3 - \left\lbrack 10^{2}:4 - (2 \cdot 6 - 7) \right\rbrack \cdot 3$', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$- 36$', '$2^{3} \cdot 3 - \left\lbrack 10^{2}:4 - (2 \cdot 6 - 7) \right\rbrack \cdot 3 = 8 \cdot 3 - \left\lbrack 100:4 - (12 - 7) \right\rbrack \cdot 3 = 24 - \lbrack 25 - 5\rbrack \cdot 3 = 24 - 60 = \mathbf{- 36}$');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 13, 0.5);

  -- Câu 14: Bài 2a (tu_luan, 0.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (6, 'Ôn tập cuối kì I', 2, 'Bài 2. Tìm $x\mathbb{\in Z}$, biết:
a) $(x - 6) \cdot ( - 4) - 7 = 17$', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$x = 0$', '$(x - 6) \cdot ( - 4) = 17 + 7 = 24 \Rightarrow x - 6 = - 6 \Rightarrow \mathbf{x = 0}$');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 14, 0.5);

  -- Câu 15: Bài 2b (tu_luan, 0.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (6, 'Ôn tập cuối kì I', 2, 'Bài 2. Tìm $x\mathbb{\in Z}$, biết:
b) $2^{x} + 2^{x + 1} = 48$', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$x = 4$', '$2^{x} + 2^{x} \cdot 2 = 48 \Rightarrow 2^{x} \cdot (1 + 2) = 48 \Rightarrow 2^{x} = 16 = 2^{4} \Rightarrow \mathbf{x = 4}$');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 15, 0.5);

  -- Câu 16: Bài 2c (tu_luan, 0.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (6, 'Ôn tập cuối kì I', 2, 'Bài 2. Tìm $x\mathbb{\in Z}$, biết:
c) $(x + 5)^{3} = 8$', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$x = - 3$', '$(x + 5)^{3} = 8 = 2^{3} \Rightarrow x + 5 = 2 \Rightarrow \mathbf{x = - 3}$');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 16, 0.5);

  -- Câu 17: Bài 3 (tu_luan, 2.0 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (6, 'Ôn tập cuối kì I', 2, 'Bài 3. Số học sinh khối $6$ tham gia buổi lao động của một trường trong khoảng từ $250$ đến $400$ em. Khi chia thành các nhóm $9$ người, $12$ người hoặc $18$ người thì đều còn dư $5$ người, nhưng khi chia thành các nhóm $7$ người thì vừa đủ. Tính số học sinh tham gia buổi lao động.', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$329$', 'Gọi số học sinh khối $6$ tham gia lao động là $a$ ($a \in \mathbb{N}^{*}$, $250 < a < 400$).
Chia số học sinh thành các nhóm $9$ người, $12$ người hoặc $18$ người đều còn dư $5$ người nên $(a - 5) \in \text{BC}(9,12,18)$.
Ta có: $9 = 3^{2};\ 12 = 2^{2} \cdot 3;\ 18 = 2 \cdot 3^{2}$
$\Rightarrow \text{BCNN}(9,12,18) = 2^{2} \cdot 3^{2} = 36$.
$\Rightarrow a - 5 \in \text{BC}(9,12,18) = \{ 0;\ 36;\ 72;\ 108;\ \ldots\}$
$\Rightarrow a \in \{ 5;\ 41;\ \ldots;\ 257;\ 293;\ 329;\ 365;\ 401;\ \ldots\}$.
Vì $250 < a < 400$ nên $a \in \{ 257;\ 293;\ 329;\ 365\}$.
Chia thành các nhóm $7$ người thì vừa đủ nên $a \vdots 7$, chỉ có $329 = 7 \cdot 47$ chia hết cho $7$
nên $a = 329$. Kết luận: có $\mathbf{329}$ học sinh tham gia lao động.');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 17, 2.0);

  -- Câu 18: Bài 4a (tu_luan, 0.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (6, 'Ôn tập cuối kì I', 2, 'Bài 4. Một căn phòng hình chữ nhật có chiều dài $8\ m$ và chiều rộng $6\ m$. Người ta lát nền bằng những viên gạch hình vuông cạnh $40\ cm$ (hình vẽ), các viên gạch lát khít nhau và không phải cắt viên nào.
a) Tính chu vi và diện tích căn phòng.', 'tu_luan', null, 'anh hinh-de/cki-6-03-bai4a.png', null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Chu vi $28$ m; diện tích $48\ m^2$', 'Chu vi căn phòng: $(8 + 6) \cdot 2 = 28\ (m)$.
Diện tích căn phòng: $8 \cdot 6 = 48\ \left( m^{2} \right)$.');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 18, 0.5);

  -- Câu 19: Bài 4b (tu_luan, 0.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (6, 'Ôn tập cuối kì I', 2, 'Bài 4. Một căn phòng hình chữ nhật có chiều dài $8\ m$ và chiều rộng $6\ m$. Người ta lát nền bằng những viên gạch hình vuông cạnh $40\ cm$ (hình vẽ), các viên gạch lát khít nhau và không phải cắt viên nào.
b) Tính số viên gạch cần dùng và số tiền mua gạch, biết mỗi viên gạch giá $45\, 000$ đồng.', 'tu_luan', null, 'anh hinh-de/cki-6-03-bai4a.png', null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$13\,500\,000$', 'Đổi $8\ m = 800\ cm$; $6\ m = 600\ cm$. Theo chiều dài lát được $800:40 = 20$ viên, theo chiều rộng lát được $600:40 = 15$ viên.
Số viên gạch cần dùng: $20 \cdot 15 = 300$ (viên).
Số tiền mua gạch: $300 \cdot 45\, 000 = \mathbf{13\, 500\, 000}$ (đồng).');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 19, 0.5);

  -- Câu 20: Bài 5a (tu_luan, 0.25 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (6, 'Ôn tập cuối kì I', 3, 'Bài 5. a) Tìm số nguyên tố $p$ sao cho $p + 6$, $p + 12$, $p + 18$ và $p + 24$ đều là số nguyên tố.', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$p = 5$', 'Với $p = 2$ thì $p + 6 = 8$ và với $p = 3$ thì $p + 6 = 9$ đều là hợp số (loại). Với $p = 5$ thì $11;17;23;29$ đều là số nguyên tố (thỏa mãn).
Với $p > 5$, xét năm số $p;\ p + 6;\ p + 12;\ p + 18;\ p + 24$. Khi chia cho $5$, chúng lần lượt có cùng số dư với $p;\ p + 1;\ p + 2;\ p + 3;\ p + 4$, tức là năm số dư khác nhau $0;1;2;3;4$. Do đó có một số chia hết cho $5$ và lớn hơn $5$ nên là hợp số, trái với giả thiết (loại). Vậy $\mathbf{p = 5}$.');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 20, 0.25);

  -- Câu 21: Bài 5b (tu_luan, 0.25 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (6, 'Ôn tập cuối kì I', 3, 'Bài 5. b) Cho bảng ô vuông $5 \times 5$ có tất cả $25$ ô đều ghi số $1$. Mỗi lượt, chọn một hàng hoặc một cột rồi đổi dấu cả $5$ số trong hàng (cột) đó. Hỏi sau đúng $2025$ lượt, trong bảng có thể có đúng $12$ ô ghi số $- 1$ hay không? Vì sao?', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'không thể', 'Gọi $T$ là tích của $25$ số trong bảng. Lúc đầu $T = 1$.
Mỗi lượt đổi dấu $5$ số nên $T$ được nhân với $( - 1)^{5} = - 1$, tức là $T$ đổi dấu sau mỗi lượt. Sau $2025$ lượt (số lẻ lần), $T = ( - 1)^{2025} = - 1$.
Nếu có đúng $12$ ô ghi $- 1$ thì $T = ( - 1)^{12} = 1 \neq - 1$. Vậy không thể.');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 21, 0.25);

end $de$;

-- ---------------------------------------------------------------------
-- Đề ôn tập cuối kì I – Toán 6 – Đề 04
-- ---------------------------------------------------------------------
do $de$
declare de_id bigint; p_id bigint;
begin
  if exists (select 1 from public.de_thi where ten = 'Đề ôn tập cuối kì I – Toán 6 – Đề 04') then
    raise notice 'Bỏ qua (đã có): %', 'Đề ôn tập cuối kì I – Toán 6 – Đề 04';
    return;
  end if;
  insert into public.de_thi (ten, mo_ta, khoi_lop, thoi_gian_phut, danh_muc)
  values ('Đề ôn tập cuối kì I – Toán 6 – Đề 04', '10 câu trắc nghiệm, đúng/sai, trả lời ngắn + 11 ý tự luận. Điểm mỗi câu theo hướng dẫn chấm.', 6, 90, 'cuoi_ki_1') returning id into de_id;

  -- Câu 1: Câu 1 (trac_nghiem, 0.25 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (6, 'Ôn tập cuối kì I', 1, 'Tìm số tự nhiên $x$, biết $x \vdots 15$ và $20 < x < 40$. Số $x$ là:', 'trac_nghiem', '["$25$", "$30$", "$35$", "$45$"]'::jsonb, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'B', null);
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 1, 0.25);

  -- Câu 2: Câu 2 (trac_nghiem, 0.25 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (6, 'Ôn tập cuối kì I', 1, 'Sắp xếp các số nguyên $- 6;\ 11;\ - 14;\ 3;\ 0$ theo thứ tự giảm dần, ta được kết quả nào dưới đây?', 'trac_nghiem', '["$11;\\ 3;\\ 0;\\ - 6;\\ - 14$", "$- 14;\\ - 6;\\ 0;\\ 3;\\ 11$", "$11;\\ 0;\\ 3;\\ - 6;\\ - 14$", "$- 14;\\ 11;\\ - 6;\\ 3;\\ 0$"]'::jsonb, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'A', null);
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 2, 0.25);

  -- Câu 3: Câu 3 (trac_nghiem, 0.25 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (6, 'Ôn tập cuối kì I', 1, 'Giá trị của biểu thức $5 \cdot ( - 6) - ( - 48):8 + 14$ là:', 'trac_nghiem', '["$- 22$", "$10$", "$- 10$", "$- 38$"]'::jsonb, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'C', null);
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 3, 0.25);

  -- Câu 4: Câu 4 (trac_nghiem, 0.25 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (6, 'Ôn tập cuối kì I', 1, 'Dòng chữ dưới đây có bao nhiêu chữ cái có trục đối xứng? (Mỗi chữ cái xuất hiện bao nhiêu lần thì được tính bấy nhiêu lần)', 'trac_nghiem', '["$1$", "$2$", "$3$", "$4$"]'::jsonb, 'anh hinh-de/cki-6-04-cau4.png', null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'D', null);
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 4, 0.25);

  -- Câu 5: Câu 5 (dung_sai, 0.25 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (6, 'Ôn tập cuối kì I', 1, 'Xét tính đúng sai của khẳng định sau:', 'dung_sai', '["Có đúng $3$ số nguyên tố $p$ nhỏ hơn $20$ sao cho $p + 2$ cũng là số nguyên tố."]'::jsonb, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'S', null);
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 5, 0.25);

  -- Câu 6: Câu 6 (dung_sai, 0.25 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (6, 'Ôn tập cuối kì I', 1, 'Xét tính đúng sai của khẳng định sau:', 'dung_sai', '["Tích $( - 7) \\cdot 0 \\cdot ( - 3)$ bằng $0$."]'::jsonb, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'D', null);
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 6, 0.25);

  -- Câu 7: Câu 7 (dung_sai, 0.25 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (6, 'Ôn tập cuối kì I', 1, 'Xét tính đúng sai của khẳng định sau:', 'dung_sai', '["Số nguyên $x$ thỏa mãn $3x - 5 = - 17$ là $x = - 4$."]'::jsonb, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'D', null);
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 7, 0.25);

  -- Câu 8: Câu 8 (dung_sai, 0.25 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (6, 'Ôn tập cuối kì I', 1, 'Xét tính đúng sai của khẳng định sau:', 'dung_sai', '["Chữ cái $H$ vừa có tâm đối xứng, vừa có trục đối xứng."]'::jsonb, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'D', null);
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 8, 0.25);

  -- Câu 9: Câu 9 (tra_loi_ngan, 0.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (6, 'Ôn tập cuối kì I', 1, 'Trong $4$ ván cờ liên tiếp, bạn An lần lượt được $+ 8$, $- 5$, $- 9$ và $+ 12$ điểm. Hỏi sau $4$ ván, tổng điểm của bạn An là bao nhiêu?', 'tra_loi_ngan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '6', 'Đáp số: $6$ điểm');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 9, 0.5);

  -- Câu 10: Câu 10 (tra_loi_ngan, 0.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (6, 'Ôn tập cuối kì I', 1, 'Một hình vuông có cạnh $8\ m$. Người ta tăng độ dài mỗi cạnh thêm $2\ m$. Hỏi diện tích hình vuông tăng thêm bao nhiêu $m^{2}$?', 'tra_loi_ngan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '36', 'Đáp số: $36\ m^{2}$');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 10, 0.5);

  -- Câu 11: Bài 1a (tu_luan, 0.75 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (6, 'Ôn tập cuối kì I', 2, 'Bài 1. Thực hiện phép tính (tính hợp lí nếu có thể):
a) $( - 98) + 65 + 98 + ( - 45)$', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$20$', '$( - 98) + 65 + 98 + ( - 45) = \left\lbrack ( - 98) + 98 \right\rbrack + \left\lbrack 65 + ( - 45) \right\rbrack = 0 + 20 = \mathbf{20}$');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 11, 0.75);

  -- Câu 12: Bài 1b (tu_luan, 0.75 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (6, 'Ôn tập cuối kì I', 2, 'Bài 1. Thực hiện phép tính (tính hợp lí nếu có thể):
b) $\left\lbrack ( - 11) \cdot 28 + ( - 11) \cdot 72 \right\rbrack:( - 44)$', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$25$', '$\left\lbrack ( - 11) \cdot 28 + ( - 11) \cdot 72 \right\rbrack:( - 44) = ( - 11) \cdot (28 + 72):( - 44) = ( - 11) \cdot 100:( - 44) = ( - 1\, 100):( - 44) = \mathbf{25}$');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 12, 0.75);

  -- Câu 13: Bài 1c (tu_luan, 0.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (6, 'Ôn tập cuối kì I', 2, 'Bài 1. Thực hiện phép tính (tính hợp lí nếu có thể):
c) $( - 2)^{3} \cdot 5 + 24:\left\lbrack 2^{2} + (9 - 5) \right\rbrack$', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$- 37$', '$( - 2)^{3} \cdot 5 + 24:\left\lbrack 2^{2} + (9 - 5) \right\rbrack = ( - 8) \cdot 5 + 24:\lbrack 4 + 4\rbrack = - 40 + 24:8 = - 40 + 3 = \mathbf{- 37}$');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 13, 0.5);

  -- Câu 14: Bài 2a (tu_luan, 0.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (6, 'Ôn tập cuối kì I', 2, 'Bài 2. Tìm $x\mathbb{\in Z}$, biết:
a) $6 - (x + 4) \cdot 2 = - 8$', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$x = 3$', '$(x + 4) \cdot 2 = 6 - ( - 8) = 14 \Rightarrow x + 4 = 7 \Rightarrow \mathbf{x = 3}$');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 14, 0.5);

  -- Câu 15: Bài 2b (tu_luan, 0.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (6, 'Ôn tập cuối kì I', 2, 'Bài 2. Tìm $x\mathbb{\in Z}$, biết:
b) $5^{x + 1} - 25 = 100$', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$x = 2$', '$5^{x + 1} = 100 + 25 = 125 = 5^{3} \Rightarrow x + 1 = 3 \Rightarrow \mathbf{x = 2}$');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 15, 0.5);

  -- Câu 16: Bài 2c (tu_luan, 0.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (6, 'Ôn tập cuối kì I', 2, 'Bài 2. Tìm $x\mathbb{\in Z}$, biết:
c) $(x - 4)^{2} + 6 = 70$', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$x = 12$ hoặc $x = - 4$', '$(x - 4)^{2} = 70 - 6 = 64 = 8^{2} = ( - 8)^{2}$
$\Rightarrow x - 4 = 8$ hoặc $x - 4 = - 8 \Rightarrow \mathbf{x = 12}$ hoặc $\mathbf{x = - 4}$');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 16, 0.5);

  -- Câu 17: Bài 3 (tu_luan, 2.0 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (6, 'Ôn tập cuối kì I', 2, 'Bài 3. Cô giáo mua số bóng bay trong khoảng từ $400$ đến $800$ quả. Khi buộc số bóng bay thành các chùm $6$ quả, $8$ quả hoặc $9$ quả thì đều thiếu $3$ quả mới đủ một chùm, nhưng khi buộc thành các chùm $11$ quả thì vừa đủ. Tính số bóng bay cô giáo đã mua.', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$429$', 'Gọi số quả bóng bay là $a$ ($a \in \mathbb{N}^{*}$, $400 < a < 800$).
Buộc số bóng bay thành các chùm $6$ quả, $8$ quả hoặc $9$ quả đều thiếu $3$ quả mới đủ chùm nên $(a + 3) \in \text{BC}(6,8,9)$.
Ta có: $6 = 2 \cdot 3;\ 8 = 2^{3};\ 9 = 3^{2}$
$\Rightarrow \text{BCNN}(6,8,9) = 2^{3} \cdot 3^{2} = 72$.
$\Rightarrow a + 3 \in \text{BC}(6,8,9) = \{ 0;\ 72;\ 144;\ 216;\ \ldots\}$
$\Rightarrow a \in \{ 69;\ 141;\ \ldots;\ 429;\ 501;\ 573;\ 645;\ 717;\ 789;\ 861;\ \ldots\}$.
Vì $400 < a < 800$ nên $a \in \{ 429;\ 501;\ 573;\ 645;\ 717;\ 789\}$.
Buộc thành các chùm $11$ quả thì vừa đủ nên $a \vdots 11$, chỉ có $429 = 11 \cdot 39$ chia hết cho $11$
nên $a = 429$. Kết luận: cô giáo mua $\mathbf{429}$ quả bóng bay.');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 17, 2.0);

  -- Câu 18: Bài 4a (tu_luan, 0.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (6, 'Ôn tập cuối kì I', 2, 'Bài 4. Một mảnh đất hình chữ nhật có chiều dài $40\ m$ và chiều rộng $24\ m$. Người ta chia mảnh đất thành một phần hình vuông để trồng hoa và phần còn lại là hình chữ nhật để trồng cỏ (hình vẽ).
a) Tính chu vi mảnh đất và diện tích phần đất trồng hoa.', 'tu_luan', null, 'anh hinh-de/cki-6-04-bai4a.png', null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Chu vi $128$ m; diện tích trồng hoa $576\ m^2$', 'Chu vi mảnh đất: $(40 + 24) \cdot 2 = 128\ (m)$.
Phần trồng hoa là hình vuông có cạnh bằng chiều rộng mảnh đất, bằng $24\ m$.
Diện tích phần trồng hoa: $24 \cdot 24 = 576\ \left( m^{2} \right)$.');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 18, 0.5);

  -- Câu 19: Bài 4b (tu_luan, 0.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (6, 'Ôn tập cuối kì I', 2, 'Bài 4. Một mảnh đất hình chữ nhật có chiều dài $40\ m$ và chiều rộng $24\ m$. Người ta chia mảnh đất thành một phần hình vuông để trồng hoa và phần còn lại là hình chữ nhật để trồng cỏ (hình vẽ).
b) Giá trồng hoa là $80\, 000$ đồng$/m^{2}$, giá trồng cỏ là $30\, 000$ đồng$/m^{2}$. Tính tổng số tiền trồng hoa và trồng cỏ.', 'tu_luan', null, 'anh hinh-de/cki-6-04-bai4a.png', null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$57\,600\,000$', 'Phần trồng cỏ là hình chữ nhật có chiều dài $40 - 24 = 16\ (m)$, chiều rộng $24\ m$, diện tích $16 \cdot 24 = 384\ \left( m^{2} \right)$.
Tiền trồng hoa: $576 \cdot 80\, 000 = 46\, 080\, 000$ (đồng).
Tiền trồng cỏ: $384 \cdot 30\, 000 = 11\, 520\, 000$ (đồng).
Tổng số tiền: $46\, 080\, 000 + 11\, 520\, 000 = \mathbf{57\, 600\, 000}$ (đồng).');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 19, 0.5);

  -- Câu 20: Bài 5a (tu_luan, 0.25 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (6, 'Ôn tập cuối kì I', 3, 'Bài 5. a) Tìm số nguyên tố $p$ sao cho $p^{2} + 4$ và $p^{2} + 6$ đều là số nguyên tố.', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$p = 5$', 'Với $p = 2$ thì $p^{2} + 4 = 8$ là hợp số; với $p = 3$ thì $p^{2} + 6 = 15$ là hợp số (loại). Với $p = 5$ thì $p^{2} + 4 = 29$ và $p^{2} + 6 = 31$ đều là số nguyên tố (thỏa mãn).
Với $p > 5$: $p$ không chia hết cho $5$ nên $p$ có dạng $5k \pm 1$ hoặc $5k \pm 2$, suy ra $p^{2}$ chia $5$ dư $1$ hoặc dư $4$. Nếu $p^{2}$ chia $5$ dư $1$ thì $p^{2} + 4 \vdots 5$; nếu $p^{2}$ chia $5$ dư $4$ thì $p^{2} + 6 \vdots 5$. Các số này lớn hơn $5$ nên là hợp số (loại). Vậy $\mathbf{p = 5}$.');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 20, 0.25);

  -- Câu 21: Bài 5b (tu_luan, 0.25 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (6, 'Ôn tập cuối kì I', 3, 'Bài 5. b) Có $2026$ số $a_{1},a_{2},\ldots,a_{2026}$, mỗi số bằng $1$ hoặc $- 1$, được viết quanh một vòng tròn. Đặt $S = a_{1}a_{2} + a_{2}a_{3} + \ldots + a_{2025}a_{2026} + a_{2026}a_{1}$. Hỏi $S$ có thể bằng $0$ hay không? Vì sao?', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'không thể', 'Giả sử $S = 0$. $S$ là tổng của $2026$ số hạng, mỗi số hạng bằng $1$ hoặc $- 1$, tổng bằng $0$ nên có đúng $1\, 013$ số hạng bằng $1$ và $1\, 013$ số hạng bằng $- 1$.
Tích của $2026$ số hạng này là $( - 1)^{1\, 013} = - 1$ (vì $1\, 013$ là số lẻ).
Mặt khác, trong tích đó mỗi số $a_{i}$ xuất hiện đúng hai lần nên tích bằng $\left( a_{1}a_{2}\cdots a_{2026} \right)^{2} = 1$. Mâu thuẫn $- 1 \neq 1$. Vậy không thể có $S = 0$.');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 21, 0.25);

end $de$;

-- ---------------------------------------------------------------------
-- Đề ôn tập cuối kì I – Toán 6 – Đề 05
-- ---------------------------------------------------------------------
do $de$
declare de_id bigint; p_id bigint;
begin
  if exists (select 1 from public.de_thi where ten = 'Đề ôn tập cuối kì I – Toán 6 – Đề 05') then
    raise notice 'Bỏ qua (đã có): %', 'Đề ôn tập cuối kì I – Toán 6 – Đề 05';
    return;
  end if;
  insert into public.de_thi (ten, mo_ta, khoi_lop, thoi_gian_phut, danh_muc)
  values ('Đề ôn tập cuối kì I – Toán 6 – Đề 05', '10 câu trắc nghiệm, đúng/sai, trả lời ngắn + 11 ý tự luận. Điểm mỗi câu theo hướng dẫn chấm.', 6, 90, 'cuoi_ki_1') returning id into de_id;

  -- Câu 1: Câu 1 (trac_nghiem, 0.25 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (6, 'Ôn tập cuối kì I', 1, 'Phân tích số $180$ ra thừa số nguyên tố, ta được:', 'trac_nghiem', '["$2^{2} \\cdot 3 \\cdot 5^{2}$", "$2 \\cdot 3^{2} \\cdot 5^{2}$", "$2^{2} \\cdot 3^{2} \\cdot 5$", "$2^{3} \\cdot 3 \\cdot 5$"]'::jsonb, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'C', null);
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 1, 0.25);

  -- Câu 2: Câu 2 (trac_nghiem, 0.25 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (6, 'Ôn tập cuối kì I', 1, 'Sắp xếp các số nguyên $7;\ - 9;\ 0;\ - 2;\ 4$ theo thứ tự tăng dần, ta được kết quả nào dưới đây?', 'trac_nghiem', '["$7;\\ 4;\\ 0;\\ - 2;\\ - 9$", "$- 9;\\ 0;\\ - 2;\\ 4;\\ 7$", "$- 9;\\ - 2;\\ 0;\\ 4;\\ 7$", "$0;\\ - 2;\\ 4;\\ 7;\\ - 9$"]'::jsonb, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'C', null);
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 2, 0.25);

  -- Câu 3: Câu 3 (trac_nghiem, 0.25 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (6, 'Ôn tập cuối kì I', 1, 'Giá trị của biểu thức $( - 5)^{2} - 3 \cdot ( - 4) + ( - 27):3$ là:', 'trac_nghiem', '["$4$", "$28$", "$46$", "$- 28$"]'::jsonb, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'B', null);
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 3, 0.25);

  -- Câu 4: Câu 4 (trac_nghiem, 0.25 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (6, 'Ôn tập cuối kì I', 1, 'Dòng chữ dưới đây có bao nhiêu chữ cái có trục đối xứng? (Mỗi chữ cái xuất hiện bao nhiêu lần thì được tính bấy nhiêu lần)', 'trac_nghiem', '["$4$", "$5$", "$6$", "$7$"]'::jsonb, 'anh hinh-de/cki-6-05-cau4.png', null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'A', null);
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 4, 0.25);

  -- Câu 5: Câu 5 (dung_sai, 0.25 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (6, 'Ôn tập cuối kì I', 1, 'Xét tính đúng sai của khẳng định sau:', 'dung_sai', '["Tổng $3 \\cdot 5 \\cdot 7 + 11$ là một hợp số."]'::jsonb, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'D', null);
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 5, 0.25);

  -- Câu 6: Câu 6 (dung_sai, 0.25 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (6, 'Ôn tập cuối kì I', 1, 'Xét tính đúng sai của khẳng định sau:', 'dung_sai', '["Thương $( - 72):8$ là một số nguyên dương."]'::jsonb, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'S', null);
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 6, 0.25);

  -- Câu 7: Câu 7 (dung_sai, 0.25 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (6, 'Ôn tập cuối kì I', 1, 'Xét tính đúng sai của khẳng định sau:', 'dung_sai', '["$- 5 - (7 - 12) = - 5 - 7 + 12 = 0$."]'::jsonb, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'D', null);
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 7, 0.25);

  -- Câu 8: Câu 8 (dung_sai, 0.25 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (6, 'Ôn tập cuối kì I', 1, 'Xét tính đúng sai của khẳng định sau:', 'dung_sai', '["Hình bình hành (không phải hình chữ nhật, không phải hình thoi) có hai trục đối xứng."]'::jsonb, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'S', null);
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 8, 0.25);

  -- Câu 9: Câu 9 (tra_loi_ngan, 0.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (6, 'Ôn tập cuối kì I', 1, 'Nhà toán học Archimedes sinh năm $287$ trước Công nguyên và mất năm $212$ trước Công nguyên. Nếu biểu diễn các năm trước Công nguyên bằng số nguyên âm (năm $287$ TCN là năm $- 287$) thì ông thọ bao nhiêu tuổi?', 'tra_loi_ngan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '75', 'Đáp số: $75$ tuổi');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 9, 0.5);

  -- Câu 10: Câu 10 (tra_loi_ngan, 0.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (6, 'Ôn tập cuối kì I', 1, 'Một hình thoi có chu vi $80\ m$. Người ta thu nhỏ hình thoi bằng cách giảm độ dài mỗi cạnh đi $3\ m$. Hỏi chu vi hình thoi sau khi thu nhỏ là bao nhiêu mét?', 'tra_loi_ngan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '68', 'Đáp số: $68\ m$');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 10, 0.5);

  -- Câu 11: Bài 1a (tu_luan, 0.75 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (6, 'Ôn tập cuối kì I', 2, 'Bài 1. Thực hiện phép tính (tính hợp lí nếu có thể):
a) $( - 154) + 87 + 154 + ( - 37)$', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$50$', '$( - 154) + 87 + 154 + ( - 37) = \left\lbrack ( - 154) + 154 \right\rbrack + \left\lbrack 87 + ( - 37) \right\rbrack = 0 + 50 = \mathbf{50}$');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 11, 0.75);

  -- Câu 12: Bài 1b (tu_luan, 0.75 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (6, 'Ôn tập cuối kì I', 2, 'Bài 1. Thực hiện phép tính (tính hợp lí nếu có thể):
b) $\left\lbrack ( - 14) \cdot 55 + 45 \cdot ( - 14) \right\rbrack:( - 28)$', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$50$', '$\left\lbrack ( - 14) \cdot 55 + 45 \cdot ( - 14) \right\rbrack:( - 28) = ( - 14) \cdot (55 + 45):( - 28) = ( - 14) \cdot 100:( - 28) = ( - 1\, 400):( - 28) = \mathbf{50}$');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 12, 0.75);

  -- Câu 13: Bài 1c (tu_luan, 0.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (6, 'Ôn tập cuối kì I', 2, 'Bài 1. Thực hiện phép tính (tính hợp lí nếu có thể):
c) $100 - 2 \cdot \left\lbrack 3^{3} - \left( 2^{4} - 7 \right) \cdot 2 \right\rbrack$', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$82$', '$100 - 2 \cdot \left\lbrack 3^{3} - \left( 2^{4} - 7 \right) \cdot 2 \right\rbrack = 100 - 2 \cdot \left\lbrack 27 - (16 - 7) \cdot 2 \right\rbrack = 100 - 2 \cdot \lbrack 27 - 18\rbrack = 100 - 2 \cdot 9 = 100 - 18 = \mathbf{82}$');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 13, 0.5);

  -- Câu 14: Bài 2a (tu_luan, 0.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (6, 'Ôn tập cuối kì I', 2, 'Bài 2. Tìm $x\mathbb{\in Z}$, biết:
a) $( - 3) \cdot (2x - 1) - 4 = 11$', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$x= -2$', '$( - 3) \cdot (2x - 1) = 11 + 4 = 15 \Rightarrow 2x - 1 = - 5 \Rightarrow 2x = - 4 \Rightarrow \mathbf{x}\mathbf{= -}\mathbf{2}$');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 14, 0.5);

  -- Câu 15: Bài 2b (tu_luan, 0.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (6, 'Ôn tập cuối kì I', 2, 'Bài 2. Tìm $x\mathbb{\in Z}$, biết:
b) $3^{x - 2} + 3^{x - 1} = 36$', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$x=4$', '$3^{x - 2} + 3^{x - 2} \cdot 3 = 36 \Rightarrow 3^{x - 2} \cdot (1 + 3) = 36 \Rightarrow 3^{x - 2} = 9 = 3^{2} \Rightarrow x - 2 = 2 \Rightarrow \mathbf{x}\mathbf{=}\mathbf{4}$');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 15, 0.5);

  -- Câu 16: Bài 2c (tu_luan, 0.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (6, 'Ôn tập cuối kì I', 2, 'Bài 2. Tìm $x\mathbb{\in Z}$, biết:
c) $(x + 4)^{3} = 125$', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$x=1$', '$(x + 4)^{3} = 125 = 5^{3} \Rightarrow x + 4 = 5 \Rightarrow \mathbf{x}\mathbf{=}\mathbf{1}$');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 16, 0.5);

  -- Câu 17: Bài 3 (tu_luan, 2.0 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (6, 'Ôn tập cuối kì I', 2, 'Bài 3. Cô giáo có số quyển vở trong khoảng từ $500$ đến $900$ quyển. Khi chia số vở vào các hộp $12$ quyển, $15$ quyển hoặc $20$ quyển thì đều dư $8$ quyển, nhưng khi chia vào các hộp $13$ quyển thì vừa đủ. Tính số quyển vở của cô giáo.', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$728$', 'Gọi số quyển vở là $a$ ($a \in \mathbb{N}^{*}$, $500 < a < 900$).
Chia số vở vào các hộp $12$ quyển, $15$ quyển hoặc $20$ quyển đều dư $8$ quyển nên $(a - 8) \in \text{BC}(12,15,20)$.
Ta có: $12 = 2^{2} \cdot 3;\ 15 = 3 \cdot 5;\ 20 = 2^{2} \cdot 5$
$\Rightarrow \text{BCNN}(12,15,20) = 2^{2} \cdot 3 \cdot 5 = 60$.
$\Rightarrow a - 8 \in \text{BC}(12,15,20) = \{ 0;\ 60;\ 120;\ 180;\ \ldots\}$
$\Rightarrow a \in \{ 8;\ 68;\ \ldots;\ 548;\ 608;\ 668;\ 728;\ 788;\ 848;\ 908;\ \ldots\}$.
Vì $500 < a < 900$ nên $a \in \{ 548;\ 608;\ 668;\ 728;\ 788;\ 848\}$.
Chia vào các hộp $13$ quyển thì vừa đủ nên $a \vdots 13$, chỉ có $728 = 13 \cdot 56$ chia hết cho $13$
nên $a = 728$. Kết luận: có $\mathbf{728}$ quyển vở.');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 17, 2.0);

  -- Câu 18: Bài 4a (tu_luan, 0.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (6, 'Ôn tập cuối kì I', 2, 'Bài 4. Một sân trường hình chữ nhật có chiều dài $30\ m$, chiều rộng $20\ m$. Ở bốn góc sân, người ta làm bốn bồn hoa hình vuông, mỗi bồn có cạnh $4\ m$; phần còn lại của sân được trồng cỏ (hình vẽ).
a) Tính chu vi sân trường và diện tích phần sân trồng cỏ.', 'tu_luan', null, 'anh hinh-de/cki-6-05-bai4a.png', null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Chu vi $100$ m; diện tích trồng cỏ $536\ m^2$', 'Chu vi sân trường: $(30 + 20) \cdot 2 = 100\ (m)$.
Diện tích sân trường: $30 \cdot 20 = 600\ \left( m^{2} \right)$; diện tích bốn bồn hoa: $4 \cdot (4 \cdot 4) = 64\ \left( m^{2} \right)$.
Diện tích phần sân trồng cỏ: $600 - 64 = 536\ \left( m^{2} \right)$.');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 18, 0.5);

  -- Câu 19: Bài 4b (tu_luan, 0.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (6, 'Ôn tập cuối kì I', 2, 'Bài 4. Một sân trường hình chữ nhật có chiều dài $30\ m$, chiều rộng $20\ m$. Ở bốn góc sân, người ta làm bốn bồn hoa hình vuông, mỗi bồn có cạnh $4\ m$; phần còn lại của sân được trồng cỏ (hình vẽ).
b) Giá trồng cỏ là $28\, 000$ đồng$/m^{2}$, giá lát đá cho bồn hoa là $150\, 000$ đồng$/m^{2}$. Tính tổng chi phí.', 'tu_luan', null, 'anh hinh-de/cki-6-05-bai4a.png', null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$24\,608\,000$', 'Tiền trồng cỏ: $536 \cdot 28\, 000 = 15\, 008\, 000$ (đồng).
Tiền lát đá bồn hoa: $64 \cdot 150\, 000 = 9\, 600\, 000$ (đồng).
Tổng chi phí: $15\, 008\, 000 + 9\, 600\, 000 = \mathbf{24}\mathbf{\,}\mathbf{608}\mathbf{\,}\mathbf{000}$ (đồng).');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 19, 0.5);

  -- Câu 20: Bài 5a (tu_luan, 0.25 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (6, 'Ôn tập cuối kì I', 3, 'Bài 5. a) Tìm số nguyên tố $p$ sao cho $2^{p} + p^{2}$ cũng là số nguyên tố.', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$p=3$', 'Với $p = 2$ thì $2^{2} + 2^{2} = 8$ là hợp số (loại). Với $p = 3$ thì $2^{3} + 3^{2} = 17$ là số nguyên tố (thỏa mãn).
Với $p > 3$: $p$ là số lẻ nên $p = 2m + 1$, khi đó $2^{p} = 2 \cdot 4^{m}$. Vì $4^{m}$ chia $3$ dư $1$ nên $2^{p}$ chia $3$ dư $2$. Lại có $p$ không chia hết cho $3$ nên $p^{2}$ chia $3$ dư $1$. Do đó $2^{p} + p^{2}$ chia hết cho $3$ và lớn hơn $3$ nên là hợp số (loại). Vậy $\mathbf{p}\mathbf{=}\mathbf{3}$.');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 20, 0.25);

  -- Câu 21: Bài 5b (tu_luan, 0.25 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (6, 'Ôn tập cuối kì I', 3, 'Bài 5. b) Viết các số $1,2,3,\ldots,2026$ rồi đặt trước mỗi số một dấu "$+$" hoặc dấu "$-$". Hỏi có thể chọn các dấu sao cho tổng nhận được bằng $0$ hay không? Vì sao?', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'không thể', 'Khi đặt toàn dấu "$+$" thì tổng là $1 + 2 + \ldots + 2026 = 2026 \cdot 2027:2 = 1\, 013 \cdot 2027$, là số lẻ (tích của hai số lẻ).
Đổi dấu của một số $k$ từ "$+$" thành "$-$" thì tổng giảm đi $2k$, là số chẵn. Vì vậy dù chọn dấu thế nào, tổng luôn có cùng tính chẵn lẻ với $1 + 2 + \ldots + 2026$, tức là luôn là số lẻ.
Mà $0$ là số chẵn nên không thể chọn các dấu để tổng bằng $0$.');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 21, 0.25);

end $de$;

-- ---------------------------------------------------------------------
-- Đề ôn tập cuối kì I – Toán 8 – Đề 01
-- ---------------------------------------------------------------------
do $de$
declare de_id bigint; p_id bigint;
begin
  if exists (select 1 from public.de_thi where ten = 'Đề ôn tập cuối kì I – Toán 8 – Đề 01') then
    raise notice 'Bỏ qua (đã có): %', 'Đề ôn tập cuối kì I – Toán 8 – Đề 01';
    return;
  end if;
  insert into public.de_thi (ten, mo_ta, khoi_lop, thoi_gian_phut, danh_muc)
  values ('Đề ôn tập cuối kì I – Toán 8 – Đề 01', '5 câu trắc nghiệm, đúng/sai, trả lời ngắn + 16 ý tự luận. Điểm mỗi câu theo hướng dẫn chấm.', 8, 90, 'cuoi_ki_1') returning id into de_id;

  -- Câu 1: Câu 1 (trac_nghiem, 0.25 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (8, 'Ôn tập cuối kì I', 1, 'Thu gọn đa thức $2x^{2}y + 3xy^{2} - 5x^{2}y$ ta được:', 'trac_nghiem', '["$3x^{2}y + 3xy^{2}$", "$- 3x^{2}y + 3xy^{2}$", "$- 3x^{2}y - 3xy^{2}$", "$- 3x^{2}y^{2}$"]'::jsonb, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'B', null);
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 1, 0.25);

  -- Câu 2: Câu 2 (trac_nghiem, 0.25 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (8, 'Ôn tập cuối kì I', 1, 'Khai triển $(x - 2)\left( x^{2} + 2x + 4 \right)$ ta được:', 'trac_nghiem', '["$x^{3} - 8$", "$x^{3} + 8$", "$x^{3} - 4$", "$x^{3} - 6$"]'::jsonb, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'A', null);
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 2, 0.25);

  -- Câu 3: Câu 3 (trac_nghiem, 0.25 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (8, 'Ôn tập cuối kì I', 1, 'Cho tứ giác $ABCD$ có $\widehat{A} + \widehat{C} = 200^{\circ}$. Tổng $\widehat{B} + \widehat{D}$ bằng:', 'trac_nghiem', '["$200^{\\circ}$", "$180^{\\circ}$", "$100^{\\circ}$", "$160^{\\circ}$"]'::jsonb, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'D', null);
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 3, 0.25);

  -- Câu 4: Câu 4 (trac_nghiem, 0.25 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (8, 'Ôn tập cuối kì I', 1, 'Tứ giác nào sau đây có hai đường chéo bằng nhau và vuông góc với nhau?', 'trac_nghiem', '["Hình chữ nhật", "Hình thoi", "Hình vuông", "Hình bình hành"]'::jsonb, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'C', null);
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 4, 0.25);

  -- Câu 5: Câu 5 (dung_sai, 1.0 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (8, 'Ôn tập cuối kì I', 1, 'Cho các khẳng định sau. Hãy cho biết mỗi khẳng định đúng hay sai?', 'dung_sai', '["Đa thức $x^{2} - 2x + 1$ luôn nhận giá trị không âm với mọi $x$.", "Tổng các góc của một tứ giác bằng $360^{\\circ}$.", "Biểu đồ cột kép dùng để so sánh hai nhóm dữ liệu cùng loại.", "Hình thang có hai đường chéo vuông góc là hình thang cân."]'::jsonb, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'DDDS', null);
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 5, 1.0);

  -- Câu 6: Bài 1a (tu_luan, 0.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (8, 'Ôn tập cuối kì I', 2, 'Bài 1. Cho biểu thức $A = (x + 3)(x - 4) + (x - 2)^{2} - x(x - 3)$.
a) Chứng minh rằng $A = x^{2} - 2x - 8$.', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Chứng minh $A = x^{2} - 2x - 8$', 'Ta có $A = \left( x^{2} - x - 12 \right) + \left( x^{2} - 4x + 4 \right) - \left( x^{2} - 3x \right)$
$= x^{2} - x - 12 + x^{2} - 4x + 4 - x^{2} + 3x = x^{2} - 2x - 8$ (đpcm).');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 6, 0.5);

  -- Câu 7: Bài 1b (tu_luan, 0.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (8, 'Ôn tập cuối kì I', 2, 'Bài 1. Cho biểu thức $A = (x + 3)(x - 4) + (x - 2)^{2} - x(x - 3)$.
b) Tìm giá trị nhỏ nhất của $A$ và giá trị của $x$ tương ứng.', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$A$ nhỏ nhất bằng $-9$ khi $x = 1$', '$A = x^{2} - 2x - 8 = (x - 1)^{2} - 9$.
Vì $(x - 1)^{2} \geq 0$ với mọi $x$ nên $A \geq - 9$. Vậy giá trị nhỏ nhất của $A$ là $\mathbf{-}\mathbf{9}$, đạt được khi $x - 1 = 0$ hay $\mathbf{x}\mathbf{=}\mathbf{1}$.');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 7, 0.5);

  -- Câu 8: Bài 1c (tu_luan, 0.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (8, 'Ôn tập cuối kì I', 2, 'Bài 1. Cho biểu thức $A = (x + 3)(x - 4) + (x - 2)^{2} - x(x - 3)$.
c) Tìm $x$ để $A = 0$.', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$x = 4$ hoặc $x = -2$', '$A = 0 \Leftrightarrow x^{2} - 2x - 8 = 0 \Leftrightarrow x^{2} - 2x - 8 = 0 \Leftrightarrow (x - 4)(x + 2) = 0$.
$\Leftrightarrow \mathbf{x}\mathbf{=}\mathbf{4}$ hoặc $\mathbf{x}\mathbf{= -}\mathbf{2}$.');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 8, 0.5);

  -- Câu 9: Bài 2a (tu_luan, 0.25 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (8, 'Ôn tập cuối kì I', 2, 'Bài 2. Phân tích các đa thức sau thành nhân tử:
a) $x^{2} - 2xy + y^{2} - 16$', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$(x-y-4)(x-y+4)$', '$x^{2} - 2xy + y^{2} - 16 = \left( x^{2} - 2xy + y^{2} \right) - 16 = (x - y)^{2} - 4^{2} = \left( \mathbf{x}\mathbf{-}\mathbf{y}\mathbf{-}\mathbf{4} \right)\left( \mathbf{x}\mathbf{-}\mathbf{y}\mathbf{+}\mathbf{4} \right)$.');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 9, 0.25);

  -- Câu 10: Bài 2b (tu_luan, 0.25 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (8, 'Ôn tập cuối kì I', 2, 'Bài 2. Phân tích các đa thức sau thành nhân tử:
b) $x^{2} - xy - 5x + 5y$', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$(x-y)(x-5)$', '$x^{2} - xy - 5x + 5y = \left( x^{2} - xy \right) - (5x - 5y) = x(x - y) - 5(x - y) = \left( \mathbf{x}\mathbf{-}\mathbf{y} \right)\left( \mathbf{x}\mathbf{-}\mathbf{5} \right)$.');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 10, 0.25);

  -- Câu 11: Bài 2c (tu_luan, 0.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (8, 'Ôn tập cuối kì I', 2, 'Bài 2. Phân tích các đa thức sau thành nhân tử:
c) $3x^{2} - xy - 2y^{2}$', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$(x-y)(3x+2y)$', '$3x^{2} - xy - 2y^{2} = 3x^{2} - 3xy + 2xy - 2y^{2} = 3x(x - y) + 2y(x - y)$
$= \left( \mathbf{x}\mathbf{-}\mathbf{y} \right)\left( \mathbf{3x}\mathbf{+}\mathbf{2y} \right)$.');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 11, 0.5);

  -- Câu 12: Bài 2d (tu_luan, 0.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (8, 'Ôn tập cuối kì I', 2, 'Bài 2. Phân tích các đa thức sau thành nhân tử:
d) $(x + y)^{2} + 4(x + y) + 3$', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$(x+y+1)(x+y+3)$', 'Đặt $t = x + y$. Biểu thức trở thành $t^{2} + 4t + 3 = (t + 1)(t + 3)$.
Thay $t = x + y$ ta được $(x + y + 1)(x + y + 3)$.');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 12, 0.5);

  -- Câu 13: Bài 3a (tu_luan, 0.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (8, 'Ôn tập cuối kì I', 2, 'Bài 3. Biểu đồ quạt tròn dưới đây biểu diễn tỉ lệ phần trăm các môn thể thao yêu thích của $120$ học sinh khối $8$.
a) Lập bảng thống kê số học sinh yêu thích mỗi môn thể thao.', 'tu_luan', null, 'anh hinh-de/cki-8-01-bai3a.png', null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Loại | Bóng đá | Bóng chuyền | Cầu lông | Bơi lội | Khác; Tỉ lệ | 35% | 20% | 25% | 10% | 10%; Số học sinh | 42 | 24 | 30 | 12 | 12', 'Loại | Bóng đá | Bóng chuyền | Cầu lông | Bơi lội | Khác
Tỉ lệ | 35% | 20% | 25% | 10% | 10%
Số học sinh | 42 | 24 | 30 | 12 | 12');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 13, 0.5);

  -- Câu 14: Bài 3b (tu_luan, 0.25 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (8, 'Ôn tập cuối kì I', 2, 'Bài 3. Biểu đồ quạt tròn dưới đây biểu diễn tỉ lệ phần trăm các môn thể thao yêu thích của $120$ học sinh khối $8$.
b) Môn thể thao nào được yêu thích nhất?', 'tu_luan', null, 'anh hinh-de/cki-8-01-bai3a.png', null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Bóng đá ($42$ học sinh)', 'Môn thể thao được yêu thích nhất là Bóng đá (chiếm $35\%$, tức $42$ học sinh).');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 14, 0.25);

  -- Câu 15: Bài 3c (tu_luan, 0.25 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (8, 'Ôn tập cuối kì I', 2, 'Bài 3. Biểu đồ quạt tròn dưới đây biểu diễn tỉ lệ phần trăm các môn thể thao yêu thích của $120$ học sinh khối $8$.
c) Có bao nhiêu học sinh yêu thích Bóng đá hoặc Bóng chuyền?', 'tu_luan', null, 'anh hinh-de/cki-8-01-bai3a.png', null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$66$ học sinh', 'Tỉ lệ học sinh yêu thích Bóng đá hoặc Bóng chuyền là $35\% + 20\% = 55\%$. Số học sinh là $120 \cdot 55\% = 66$ (học sinh).');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 15, 0.25);

  -- Câu 16: Bài 41 (tu_luan, 0.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (8, 'Ôn tập cuối kì I', 2, 'Bài 4. 1) Khung mái nhà có dạng tam giác $ABC$. Thanh ngang $DE$ nối $D \in AB$ và $E \in AC$ sao cho $DE \parallel BC$ (hình vẽ). Biết $AD = 2\ m$, $DB = 1\ m$, $DE = 4\ m$. Tính chiều rộng $BC$ của ngôi nhà.', 'tu_luan', null, 'anh hinh-de/cki-8-01-bai41.png', null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$BC = 6$ m', 'Vì $DE \parallel BC$ nên theo hệ quả của định lí Thales: $\frac{DE}{BC} = \frac{AD}{AB}$, trong đó $AB = AD + DB = 2 + 1 = 3\ (m)$.
Suy ra $BC = \frac{DE \cdot AB}{AD} = \frac{4 \cdot 3}{2} = \mathbf{6}\ (m)$.');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 16, 0.5);

  -- Câu 17: Bài 42a (tu_luan, 1.0 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (8, 'Ôn tập cuối kì I', 2, 'Bài 4. 2) Cho hình thoi $ABCD$, hai đường chéo $AC$ và $BD$ cắt nhau tại $O$. Qua $B$ kẻ đường thẳng song song với $AC$, qua $C$ kẻ đường thẳng song song với $BD$, hai đường thẳng này cắt nhau tại $K$. Kẻ $OT\bot AK$ tại $T$.
a) Chứng minh tứ giác $OBKC$ là hình chữ nhật.', 'tu_luan', null, 'anh hinh-de/cki-8-01-bai42a.png', null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Chứng minh tứ giác $OBKC$ là hình chữ nhật', 'Tứ giác $OBKC$ có $BK \parallel OC$ (vì $BK \parallel AC$) và $CK \parallel OB$ (vì $CK \parallel BD$) nên là hình bình hành.
Vì $ABCD$ là hình thoi nên hai đường chéo vuông góc, $AC\bot BD$ tại $O$, suy ra $\widehat{BOC} = 90^{\circ}$.
Hình bình hành $OBKC$ có một góc vuông nên là hình chữ nhật.');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 17, 1.0);

  -- Câu 18: Bài 42b (tu_luan, 1.0 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (8, 'Ôn tập cuối kì I', 2, 'Bài 4. 2) Cho hình thoi $ABCD$, hai đường chéo $AC$ và $BD$ cắt nhau tại $O$. Qua $B$ kẻ đường thẳng song song với $AC$, qua $C$ kẻ đường thẳng song song với $BD$, hai đường thẳng này cắt nhau tại $K$. Kẻ $OT\bot AK$ tại $T$.
b) Chứng minh rằng $\widehat{BTC} = 90^{\circ}$.', 'tu_luan', null, 'anh hinh-de/cki-8-01-bai42a.png', null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Chứng minh $\widehat{BTC} = 90^{\circ}$', 'Gọi $S$ là giao điểm của $OK$ và $BC$. Hình chữ nhật $OBKC$ có hai đường chéo $OK$, $BC$ bằng nhau và cắt nhau tại trung điểm $S$ của mỗi đường: $SO = SK = SB = SC = \frac{1}{2}BC$.
Xét $\bigtriangleup OTK$ có $\widehat{OTK} = 90^{\circ}$ (vì $OT\bot AK$, $T \in AK$) và $TS$ là đường trung tuyến ứng với cạnh huyền $OK$ nên $TS = \frac{1}{2}OK$.
Vì $OK = BC$ nên $TS = \frac{1}{2}BC$. Xét $\bigtriangleup BTC$ có $TS$ là đường trung tuyến ứng với cạnh $BC$ và $TS = \frac{1}{2}BC$.
Theo định lí đảo của tính chất đường trung tuyến ứng với cạnh huyền, tam giác $BTC$ vuông tại $T$, tức $\widehat{BTC} = 90^{\circ}$ (đpcm).');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 18, 1.0);

  -- Câu 19: Bài 42c (tu_luan, 1.0 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (8, 'Ôn tập cuối kì I', 2, 'Bài 4. 2) Cho hình thoi $ABCD$, hai đường chéo $AC$ và $BD$ cắt nhau tại $O$. Qua $B$ kẻ đường thẳng song song với $AC$, qua $C$ kẻ đường thẳng song song với $BD$, hai đường thẳng này cắt nhau tại $K$. Kẻ $OT\bot AK$ tại $T$.
c) Gọi $P$, $L$ lần lượt là giao điểm của $AK$ với $OB$ và $BC$. Chứng minh $P$ là trung điểm của $OB$ và $BL = \frac{1}{3}BC$.', 'tu_luan', null, 'anh hinh-de/cki-8-01-bai42a.png', null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Chứng minh $P$ là trung điểm của $OB$ và $BL = \frac{1}{3}BC$', 'Vì $OBKC$ là hình chữ nhật nên $BK = OC$; mà $O$ là trung điểm của $AC$ nên $OC = OA$. Suy ra $BK = OA$.
Vì $BK \parallel AO$, hai đường thẳng $AK$ và $OB$ cắt nhau tại $P$ nên theo hệ quả của định lí Thales: $\frac{PO}{PB} = \frac{OA}{BK} = 1$, suy ra $P$ là trung điểm của $OB$ (đpcm).
Vì $BK \parallel AC$, hai đường thẳng $AK$ và $BC$ cắt nhau tại $L$ nên $\frac{LB}{LC} = \frac{BK}{AC} = \frac{OC}{AC} = \frac{1}{2}$, suy ra $LC = 2LB$.
Vì $L$ nằm giữa $B$ và $C$ nên $BC = LB + LC = 3LB$, do đó $BL = \frac{1}{3}BC$ (đpcm).');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 19, 1.0);

  -- Câu 20: Bài 5a (tu_luan, 0.25 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (8, 'Ôn tập cuối kì I', 3, 'Bài 5. a) Một công ty vận tải hành khách đang vận hành một đội gồm $27$ xe khách cùng loại, với lợi nhuận trung bình của mỗi xe là $2$ triệu đồng một ngày. Để mở rộng mô hình kinh doanh, công ty dự định bổ sung một số xe khách cùng loại với xe đang vận hành. Công ty đã tiến hành khảo sát thị trường, kết quả cho thấy: cứ bổ sung thêm một xe khách cùng loại vào hoạt động thì lợi nhuận trung bình của mỗi xe trong cả đội lại giảm đi $50$ nghìn đồng một ngày. Hỏi công ty nên bổ sung bao nhiêu xe khách cùng loại để lợi nhuận trung bình mỗi ngày của cả đội xe là lớn nhất?', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Bổ sung $6$ hoặc $7$ xe (lợi nhuận lớn nhất $56{,}1$ triệu đồng/ngày)', 'Gọi số xe khách cần bổ sung là $x$ (xe khách). Điều kiện: $x\mathbb{\in N}$.
Số xe khách sau khi bổ sung là $27 + x$ (xe khách). Sau khi bổ sung ta có: lợi nhuận trung bình / ngày của một xe khách là $2 - 0,05x$ (triệu đồng); lợi nhuận trung bình / ngày của cả đội là $M = (27 + x)(2 - 0,05x)$ (triệu đồng).
Từ đó $M = - \frac{1}{20}(x - 6)(x - 7) + 56,1$. Với $x\mathbb{\in N}$ thì $(x - 6)(x - 7) \geq 0$ (vì giữa hai số nguyên liên tiếp $6$ và $7$ không có số nguyên nào) nên $M \leq 56,1$.
Do đó $M$ đạt giá trị lớn nhất là $\mathbf{56}\mathbf{,}\mathbf{1}$ triệu đồng, khi $x = 6$ hoặc $x = 7$. Kết luận: công ty nên bổ sung $\mathbf{6}$ hoặc $\mathbf{7}$ xe khách.');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 20, 0.25);

  -- Câu 21: Bài 5b (tu_luan, 0.25 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (8, 'Ôn tập cuối kì I', 3, 'Bài 5. b) Tìm số nguyên dương $n$ sao cho $n^{2} + 24n$ là một số chính phương.', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$n \in \{1; 3; 8; 25\}$', 'Đặt $n^{2} + 24n = k^{2}$ ($k\mathbb{\in N}$). Khi đó $(n + 12)^{2} - k^{2} = 144$, tức là $(n + 12 - k)(n + 12 + k) = 144$ với $0 \leq n + 12 - k < n + 12 + k$.
Hai thừa số có tổng $2(n + 12)$ chẵn nên cùng tính chẵn lẻ; tích $144$ chẵn nên cả hai cùng chẵn. Các cặp $(n + 12 - k;n + 12 + k)$ là $(2;72),(4;36),(6;24),(8;18),(12;12)$, suy ra $n + 12 = 37;20;15;13;12$, tức $n = 25;8;3;1;0$.
Loại $n = 0$ (không dương). Thử lại: $25^{2} + 24 \cdot 25 = 35^{2}$; $8^{2} + 24 \cdot 8 = 16^{2}$; $3^{2} + 24 \cdot 3 = 9^{2}$; $1 + 24 = 5^{2}$. Vậy $\mathbf{n}\mathbf{\in \{}\mathbf{1}\mathbf{;}\mathbf{3}\mathbf{;}\mathbf{8}\mathbf{;}\mathbf{25}\mathbf{\}}$.');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 21, 0.25);

end $de$;

-- ---------------------------------------------------------------------
-- Đề ôn tập cuối kì I – Toán 8 – Đề 02
-- ---------------------------------------------------------------------
do $de$
declare de_id bigint; p_id bigint;
begin
  if exists (select 1 from public.de_thi where ten = 'Đề ôn tập cuối kì I – Toán 8 – Đề 02') then
    raise notice 'Bỏ qua (đã có): %', 'Đề ôn tập cuối kì I – Toán 8 – Đề 02';
    return;
  end if;
  insert into public.de_thi (ten, mo_ta, khoi_lop, thoi_gian_phut, danh_muc)
  values ('Đề ôn tập cuối kì I – Toán 8 – Đề 02', '5 câu trắc nghiệm, đúng/sai, trả lời ngắn + 16 ý tự luận. Điểm mỗi câu theo hướng dẫn chấm.', 8, 90, 'cuoi_ki_1') returning id into de_id;

  -- Câu 1: Câu 1 (trac_nghiem, 0.25 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (8, 'Ôn tập cuối kì I', 1, 'Đơn thức $- 2x^{3}y^{2}z$ có bậc là:', 'trac_nghiem', '["$5$", "$7$", "$3$", "$6$"]'::jsonb, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'D', null);
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 1, 0.25);

  -- Câu 2: Câu 2 (trac_nghiem, 0.25 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (8, 'Ôn tập cuối kì I', 1, 'Biểu thức $(x + y)^{2} - (x - y)^{2}$ bằng:', 'trac_nghiem', '["$2xy$", "$2x^{2} + 2y^{2}$", "$4xy$", "$0$"]'::jsonb, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'C', null);
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 2, 0.25);

  -- Câu 3: Câu 3 (trac_nghiem, 0.25 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (8, 'Ôn tập cuối kì I', 1, 'Cho hình chữ nhật $ABCD$ có $AC = 10\ cm$. Độ dài $BD$ là:', 'trac_nghiem', '["$5\\ cm$", "$10\\ cm$", "$20\\ cm$", "$100\\ cm$"]'::jsonb, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'B', null);
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 3, 0.25);

  -- Câu 4: Câu 4 (trac_nghiem, 0.25 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (8, 'Ôn tập cuối kì I', 1, 'Cho tam giác $ABC$ có $AB = 6\ cm$, $AC = 9\ cm$, $AD$ là đường phân giác ($D \in BC$). Tỉ số $\frac{DB}{DC}$ bằng:', 'trac_nghiem', '["$\\frac{2}{3}$", "$\\frac{3}{2}$", "$\\frac{2}{5}$", "$\\frac{1}{3}$"]'::jsonb, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'A', null);
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 4, 0.25);

  -- Câu 5: Câu 5 (dung_sai, 1.0 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (8, 'Ôn tập cuối kì I', 1, 'Cho các khẳng định sau. Hãy cho biết mỗi khẳng định đúng hay sai?', 'dung_sai', '["$x^{3} - 1 = (x - 1)\\left( x^{2} + x + 1 \\right)$.", "Nếu $DE \\parallel BC$ ($D \\in AB$, $E \\in AC$) thì $\\frac{AD}{AB} = \\frac{AE}{EC}$.", "Hình thoi có một góc vuông là hình vuông.", "Dữ liệu về xếp loại học lực (Tốt, Khá, Đạt, Chưa đạt) là dữ liệu định lượng."]'::jsonb, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'DSDS', null);
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 5, 1.0);

  -- Câu 6: Bài 1a (tu_luan, 0.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (8, 'Ôn tập cuối kì I', 2, 'Bài 1. Cho biểu thức $A = (x + 3)(x - 4) - (x + 3)^{2} - x(x - 1)$.
a) Chứng minh rằng $A = - x^{2} - 6x - 21$.', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Chứng minh $A = - x^{2} - 6x - 21$', 'Ta có $A = \left( x^{2} - x - 12 \right) - \left( x^{2} + 6x + 9 \right) - \left( x^{2} - x \right)$
$= x^{2} - x - 12 - x^{2} - 6x - 9 - x^{2} + x = - x^{2} - 6x - 21$ (đpcm).');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 6, 0.5);

  -- Câu 7: Bài 1b (tu_luan, 0.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (8, 'Ôn tập cuối kì I', 2, 'Bài 1. Cho biểu thức $A = (x + 3)(x - 4) - (x + 3)^{2} - x(x - 1)$.
b) Tìm giá trị lớn nhất của $A$ và giá trị của $x$ tương ứng.', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$A$ lớn nhất bằng $-12$ khi $x = -3$', '$A = - x^{2} - 6x - 21 = - (x + 3)^{2} - 12$.
Vì $- (x + 3)^{2} \leq 0$ với mọi $x$ nên $A \leq - 12$. Vậy giá trị lớn nhất của $A$ là $\mathbf{- 12}$, đạt được khi $x + 3 = 0$ hay $\mathbf{x = - 3}$.');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 7, 0.5);

  -- Câu 8: Bài 1c (tu_luan, 0.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (8, 'Ôn tập cuối kì I', 2, 'Bài 1. Cho biểu thức $A = (x + 3)(x - 4) - (x + 3)^{2} - x(x - 1)$.
c) Tìm $x$ để $A = - 16$.', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$x = -1$ hoặc $x = -5$', '$A = - 16 \Leftrightarrow - x^{2} - 6x - 21 = - 16 \Leftrightarrow x^{2} + 6x + 5 = 0 \Leftrightarrow (x + 1)(x + 5) = 0$.
$\Leftrightarrow \mathbf{x = - 1}$ hoặc $\mathbf{x = - 5}$.');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 8, 0.5);

  -- Câu 9: Bài 2a (tu_luan, 0.25 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (8, 'Ôn tập cuối kì I', 2, 'Bài 2. Phân tích các đa thức sau thành nhân tử:
a) $25 - x^{2} - 4xy - 4y^{2}$', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$(5-x-2y)(5+x+2y)$', '$25 - x^{2} - 4xy - 4y^{2} = 25 - \left( x^{2} + 4xy + 4y^{2} \right) = 5^{2} - (x + 2y)^{2} = \left( \mathbf{5 - x - 2y} \right)\left( \mathbf{5 + x + 2y} \right)$.');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 9, 0.25);

  -- Câu 10: Bài 2b (tu_luan, 0.25 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (8, 'Ôn tập cuối kì I', 2, 'Bài 2. Phân tích các đa thức sau thành nhân tử:
b) $3x^{2} + 6xy - 2x - 4y$', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$(3x-2)(x+2y)$', '$3x^{2} + 6xy - 2x - 4y = \left( 3x^{2} + 6xy \right) - (2x + 4y) = 3x(x + 2y) - 2(x + 2y) = \left( \mathbf{3x - 2} \right)\left( \mathbf{x + 2y} \right)$.');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 10, 0.25);

  -- Câu 11: Bài 2c (tu_luan, 0.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (8, 'Ôn tập cuối kì I', 2, 'Bài 2. Phân tích các đa thức sau thành nhân tử:
c) $x^{2} - 6xy + 8y^{2}$', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$(x-2y)(x-4y)$', '$x^{2} - 6xy + 8y^{2} = x^{2} - 2xy - 4xy + 8y^{2} = x(x - 2y) - 4y(x - 2y)$
$= \left( \mathbf{x - 2y} \right)\left( \mathbf{x - 4y} \right)$.');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 11, 0.5);

  -- Câu 12: Bài 2d (tu_luan, 0.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (8, 'Ôn tập cuối kì I', 2, 'Bài 2. Phân tích các đa thức sau thành nhân tử:
d) $\left( x^{2} - 3x \right)^{2} - 2\left( x^{2} - 3x \right) - 8$', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$(x-4)(x+1)(x-1)(x-2)$', 'Đặt $t = x^{2} - 3x$. Biểu thức trở thành $t^{2} - 2t - 8 = (t - 4)(t + 2)$.
Thay $t = x^{2} - 3x$: $\left( x^{2} - 3x - 4 \right)\left( x^{2} - 3x + 2 \right) = (x - 4)(x + 1)(x - 1)(x - 2)$.');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 12, 0.5);

  -- Câu 13: Bài 3a (tu_luan, 0.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (8, 'Ôn tập cuối kì I', 2, 'Bài 3. Biểu đồ cột kép dưới đây cho biết số sản phẩm mà hai tổ sản xuất $1$ và $2$ làm được trong $5$ ngày liên tiếp.
a) Lập bảng thống kê số sản phẩm của mỗi tổ làm được trong từng ngày.', 'tu_luan', null, 'anh hinh-de/cki-8-02-bai3a.png', null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Ngày | Ngày 1 | Ngày 2 | Ngày 3 | Ngày 4 | Ngày 5; Tổ 1 | 40 | 35 | 50 | 45 | 30; Tổ 2 | 30 | 45 | 40 | 60 | 25', 'Ngày | Ngày 1 | Ngày 2 | Ngày 3 | Ngày 4 | Ngày 5
Tổ 1 | 40 | 35 | 50 | 45 | 30
Tổ 2 | 30 | 45 | 40 | 60 | 25');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 13, 0.5);

  -- Câu 14: Bài 3b (tu_luan, 0.25 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (8, 'Ôn tập cuối kì I', 2, 'Bài 3. Biểu đồ cột kép dưới đây cho biết số sản phẩm mà hai tổ sản xuất $1$ và $2$ làm được trong $5$ ngày liên tiếp.
b) Trong ngày nào cả hai tổ làm được nhiều sản phẩm nhất?', 'tu_luan', null, 'anh hinh-de/cki-8-02-bai3a.png', null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Ngày $4$ ($105$ sản phẩm)', 'Tổng số sản phẩm hai tổ: Ngày 1: $70$; Ngày 2: $80$; Ngày 3: $90$; Ngày 4: $60 + 45 = 105$; Ngày 5: $55$.
Vậy ngày 4 hai tổ làm được nhiều sản phẩm nhất (105 sản phẩm).');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 14, 0.25);

  -- Câu 15: Bài 3c (tu_luan, 0.25 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (8, 'Ôn tập cuối kì I', 2, 'Bài 3. Biểu đồ cột kép dưới đây cho biết số sản phẩm mà hai tổ sản xuất $1$ và $2$ làm được trong $5$ ngày liên tiếp.
c) Số sản phẩm tổ $2$ làm trong ngày $4$ chiếm bao nhiêu phần trăm số sản phẩm tổ $2$ làm trong cả $5$ ngày?', 'tu_luan', null, 'anh hinh-de/cki-8-02-bai3a.png', null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$30\%$', 'Số sản phẩm tổ 2 làm trong 5 ngày: $30 + 45 + 40 + 60 + 25 = 200$. Tỉ lệ cần tính: $\frac{60}{200} \cdot 100\% = 30\%$.');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 15, 0.25);

  -- Câu 16: Bài 41 (tu_luan, 0.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (8, 'Ôn tập cuối kì I', 2, 'Bài 4. 1) Một bóng đèn nhỏ $O$ đặt trên bàn chiếu bóng của tấm bìa $AB$ cao $20\ cm$ lên bức tường thẳng đứng ($AB$ và bóng $A^{''}B^{''}$ cùng vuông góc với mặt bàn; $O$, $A$, $A^{''}$ thẳng hàng; $O$, $B$, $B^{''}$ thẳng hàng, hình vẽ). Biết $OA = 50\ cm$, $OA^{''} = 200\ cm$. Tính chiều cao $A^{''}B^{''}$ của bóng trên tường.', 'tu_luan', null, 'anh hinh-de/cki-8-02-bai41.png', null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$A''B'' = 80$ cm', 'Vì $AB \parallel A^{''}B^{''}$ (cùng vuông góc với mặt bàn) nên trong $\bigtriangleup OA^{''}B^{''}$, theo hệ quả của định lí Thales: $\frac{A^{''}B^{''}}{AB} = \frac{OA^{''}}{OA}$.
Suy ra $A^{''}B^{''} = \frac{AB \cdot OA^{''}}{OA} = \frac{20 \cdot 200}{50} = \mathbf{80}\ (cm)$.');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 16, 0.5);

  -- Câu 17: Bài 42a (tu_luan, 1.0 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (8, 'Ôn tập cuối kì I', 2, 'Bài 4. 2) Cho tam giác $ABC$ cân tại $A$. Gọi $M$, $N$ lần lượt là trung điểm của $BC$ và $AC$; $D$ là điểm đối xứng với $M$ qua $N$. Kẻ $MT\bot BD$ tại $T$.
a) Chứng minh tứ giác $AMCD$ là hình chữ nhật.', 'tu_luan', null, 'anh hinh-de/cki-8-02-bai42a.png', null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Chứng minh tứ giác $AMCD$ là hình chữ nhật', 'Tứ giác $AMCD$ có hai đường chéo $AC$ và $MD$ cắt nhau tại trung điểm $N$ của mỗi đường nên là hình bình hành.
Tam giác $ABC$ cân tại $A$ có $AM$ là đường trung tuyến nên $AM$ cũng là đường cao, suy ra $\widehat{AMC} = 90^{\circ}$.
Hình bình hành $AMCD$ có một góc vuông nên là hình chữ nhật.');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 17, 1.0);

  -- Câu 18: Bài 42b (tu_luan, 1.0 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (8, 'Ôn tập cuối kì I', 2, 'Bài 4. 2) Cho tam giác $ABC$ cân tại $A$. Gọi $M$, $N$ lần lượt là trung điểm của $BC$ và $AC$; $D$ là điểm đối xứng với $M$ qua $N$. Kẻ $MT\bot BD$ tại $T$.
b) Chứng minh rằng $\widehat{ATC} = 90^{\circ}$.', 'tu_luan', null, 'anh hinh-de/cki-8-02-bai42a.png', null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Chứng minh $\widehat{ATC} = 90^{\circ}$', 'Hình chữ nhật $AMCD$ có hai đường chéo $AC$, $MD$ bằng nhau và cắt nhau tại trung điểm $N$ của mỗi đường: $NA = NC = NM = ND = \frac{1}{2}AC = \frac{1}{2}MD$.
Xét $\bigtriangleup MTD$ có $\widehat{MTD} = 90^{\circ}$ (vì $MT\bot BD$, $T \in BD$) và $TN$ là đường trung tuyến ứng với cạnh huyền $MD$ nên $TN = \frac{1}{2}MD$.
Vì $MD = AC$ nên $TN = \frac{1}{2}AC$. Xét $\bigtriangleup ATC$ có $TN$ là đường trung tuyến ứng với cạnh $AC$ và $TN = \frac{1}{2}AC$.
Theo định lí đảo của tính chất đường trung tuyến ứng với cạnh huyền, tam giác $ATC$ vuông tại $T$, tức $\widehat{ATC} = 90^{\circ}$ (đpcm).');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 18, 1.0);

  -- Câu 19: Bài 42c (tu_luan, 1.0 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (8, 'Ôn tập cuối kì I', 2, 'Bài 4. 2) Cho tam giác $ABC$ cân tại $A$. Gọi $M$, $N$ lần lượt là trung điểm của $BC$ và $AC$; $D$ là điểm đối xứng với $M$ qua $N$. Kẻ $MT\bot BD$ tại $T$.
c) Gọi $K$ là giao điểm của $AC$ và $BD$. Chứng minh $\frac{KA}{KC} = \frac{KD}{KB} = \frac{1}{2}$. Qua $K$ kẻ đường thẳng song song với $BC$ cắt $AB$, $CD$ lần lượt tại $P$, $Q$; chứng minh $K$ là trung điểm của $PQ$.', 'tu_luan', null, 'anh hinh-de/cki-8-02-bai42a.png', null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Chứng minh $\frac{KA}{KC} = \frac{KD}{KB} = \frac{1}{2}$. Qua $K$ kẻ đường thẳng song song với $BC$ cắt $AB$, $CD$ lần lượt tại $P$, $Q$; chứng minh $K$ là trung điểm của $PQ$', 'Vì $AMCD$ là hình chữ nhật nên $AD \parallel MC$ và $AD = MC = \frac{1}{2}BC$; do đó $AD \parallel BC$. Xét $\bigtriangleup KBC$ có $AD \parallel BC$ ($A \in KC$, $D \in KB$): $\frac{KA}{KC} = \frac{KD}{KB} = \frac{AD}{BC} = \frac{1}{2}$ (đpcm).
Suy ra $AK = \frac{1}{3}AC$ và $DK = \frac{1}{3}DB$.
Xét $\bigtriangleup ABC$ có $KP \parallel BC$: $\frac{KP}{BC} = \frac{AK}{AC} = \frac{1}{3}$. Xét $\bigtriangleup DBC$ có $KQ \parallel BC$ ($K \in DB$, $Q \in DC$): $\frac{KQ}{BC} = \frac{DK}{DB} = \frac{1}{3}$. Suy ra $KP = KQ = \frac{1}{3}BC$.
Ba điểm $P$, $K$, $Q$ thẳng hàng ($K$ nằm giữa $P$ và $Q$) và $KP = KQ$ nên $K$ là trung điểm của $PQ$ (đpcm).');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 19, 1.0);

  -- Câu 20: Bài 5a (tu_luan, 0.25 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (8, 'Ôn tập cuối kì I', 3, 'Bài 5. a) Một tiệm bánh bán hộp bánh quy với giá $150$ nghìn đồng thì mỗi ngày bán được $40$ hộp. Cứ giảm giá $5$ nghìn đồng mỗi hộp thì bán thêm $4$ hộp mỗi ngày. Biết giá vốn mỗi hộp là $90$ nghìn đồng. Hỏi tiệm nên bán với giá bao nhiêu để lợi nhuận mỗi ngày lớn nhất? Tìm lợi nhuận lớn nhất đó.', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Giá bán $145$ nghìn đồng, lợi nhuận lớn nhất $2420$ nghìn đồng/ngày', 'Gọi $x$ là số lần giảm giá $5$ nghìn đồng $(0 < x < 12)$. Khi đó giá bán là $150 - 5x$ (nghìn đồng), số hộp bán được mỗi ngày là $40 + 4x$, lãi mỗi hộp là $60 - 5x$ (nghìn đồng).
Lợi nhuận mỗi ngày là $L = (60 - 5x)(40 + 4x) = 20(12 - x)(10 + x)$.
Vì $(12 - x)(10 + x) = 121 - (x - 1)^{2}$ (do $(12 - x) + (10 + x) = 22$ không đổi) nên $L = 20\left\lbrack 121 - (x - 1)^{2} \right\rbrack \leq 20 \cdot 121 = 2420$.
Dấu "$=$" xảy ra khi $x = 1$. Vậy cần giảm giá $1$ lần, tức giảm $5$ nghìn đồng: giá bán là $\mathbf{145}$ nghìn đồng, lợi nhuận lớn nhất là $\mathbf{2420}$ nghìn đồng mỗi ngày.');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 20, 0.25);

  -- Câu 21: Bài 5b (tu_luan, 0.25 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (8, 'Ôn tập cuối kì I', 3, 'Bài 5. b) Tìm số nguyên tố $p$ sao cho $2p + 1$ là lập phương của một số tự nhiên.', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$p = 13$', 'Đặt $2p + 1 = n^{3}$ ($n\mathbb{\in N}$). Khi đó $n$ lẻ và $2p = n^{3} - 1 = (n - 1)\left( n^{2} + n + 1 \right)$, trong đó $n - 1$ chẵn, còn $n^{2} + n + 1$ lẻ và lớn hơn $1$ (vì $n \geq 3$).
Vì $n^{2} + n + 1$ là ước lẻ lớn hơn $1$ của $2p$ nên $n^{2} + n + 1 = p$, từ đó $n - 1 = 2$, tức là $n = 3$ và $p = 3^{2} + 3 + 1 = 13$.
Thử lại: $2 \cdot 13 + 1 = 27 = 3^{3}$. Vậy $\mathbf{p = 13}$.');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 21, 0.25);

end $de$;

-- ---------------------------------------------------------------------
-- Đề ôn tập cuối kì I – Toán 8 – Đề 03
-- ---------------------------------------------------------------------
do $de$
declare de_id bigint; p_id bigint;
begin
  if exists (select 1 from public.de_thi where ten = 'Đề ôn tập cuối kì I – Toán 8 – Đề 03') then
    raise notice 'Bỏ qua (đã có): %', 'Đề ôn tập cuối kì I – Toán 8 – Đề 03';
    return;
  end if;
  insert into public.de_thi (ten, mo_ta, khoi_lop, thoi_gian_phut, danh_muc)
  values ('Đề ôn tập cuối kì I – Toán 8 – Đề 03', '5 câu trắc nghiệm, đúng/sai, trả lời ngắn + 16 ý tự luận. Điểm mỗi câu theo hướng dẫn chấm.', 8, 90, 'cuoi_ki_1') returning id into de_id;

  -- Câu 1: Câu 1 (trac_nghiem, 0.25 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (8, 'Ôn tập cuối kì I', 1, 'Cho $M + \left( x^{2} - 2x \right) = 3x^{2} + x - 1$. Đa thức $M$ là:', 'trac_nghiem', '["$4x^{2} - x - 1$", "$2x^{2} - x - 1$", "$2x^{2} + 3x - 1$", "$2x^{2} + 3x + 1$"]'::jsonb, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'C', null);
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 1, 0.25);

  -- Câu 2: Câu 2 (trac_nghiem, 0.25 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (8, 'Ôn tập cuối kì I', 1, 'Kết quả phân tích đa thức $2x^{2} - 8$ thành nhân tử là:', 'trac_nghiem', '["$2(x - 2)(x + 2)$", "$2(x - 4)(x + 4)$", "$2(x - 2)^{2}$", "$(x - 2)(x + 4)$"]'::jsonb, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'A', null);
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 2, 0.25);

  -- Câu 3: Câu 3 (trac_nghiem, 0.25 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (8, 'Ôn tập cuối kì I', 1, 'Tứ giác nào sau đây có hai đường chéo cắt nhau tại trung điểm của mỗi đường và vuông góc với nhau?', 'trac_nghiem', '["Hình thang cân", "Hình thoi", "Hình chữ nhật", "Hình thang vuông"]'::jsonb, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'B', null);
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 3, 0.25);

  -- Câu 4: Câu 4 (trac_nghiem, 0.25 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (8, 'Ôn tập cuối kì I', 1, 'Số liệu nào sau đây là số liệu rời rạc?', 'trac_nghiem', '["Khối lượng (kg) của mỗi bạn", "Thời gian (giây) chạy $100\\ m$", "Chiều cao (cm) của mỗi cây", "Số bàn thắng của mỗi trận đấu"]'::jsonb, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'D', null);
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 4, 0.25);

  -- Câu 5: Câu 5 (dung_sai, 1.0 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (8, 'Ôn tập cuối kì I', 1, 'Cho các khẳng định sau. Hãy cho biết mỗi khẳng định đúng hay sai?', 'dung_sai', '["Đa thức $A = 3x^{2} - 5x + 1$ có hệ số tự do bằng $1$.", "Với mọi số thực $x$ ta có $x^{2} + x + 1 > 0$.", "Trục đối xứng của hình thang cân là đường thẳng đi qua trung điểm hai đáy.", "Hình chữ nhật có bốn trục đối xứng."]'::jsonb, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'DDDS', null);
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 5, 1.0);

  -- Câu 6: Bài 1a (tu_luan, 0.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (8, 'Ôn tập cuối kì I', 2, 'Bài 1. Cho biểu thức $A = (x + 4)(x - 2) + (x + 5)^{2} - x(x + 4)$.
a) Chứng minh rằng $A = x^{2} + 8x + 17$.', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Chứng minh $A = x^{2} + 8x + 17$', 'Ta có $A = \left( x^{2} + 2x - 8 \right) + \left( x^{2} + 10x + 25 \right) - \left( x^{2} + 4x \right)$
$= x^{2} + 2x - 8 + x^{2} + 10x + 25 - x^{2} - 4x = x^{2} + 8x + 17$ (đpcm).');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 6, 0.5);

  -- Câu 7: Bài 1b (tu_luan, 0.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (8, 'Ôn tập cuối kì I', 2, 'Bài 1. Cho biểu thức $A = (x + 4)(x - 2) + (x + 5)^{2} - x(x + 4)$.
b) Tìm giá trị nhỏ nhất của $A$ và giá trị của $x$ tương ứng.', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$A$ nhỏ nhất bằng $1$ khi $x = -4$', '$A = x^{2} + 8x + 17 = (x + 4)^{2} + 1$.
Vì $(x + 4)^{2} \geq 0$ với mọi $x$ nên $A \geq 1$. Vậy giá trị nhỏ nhất của $A$ là $\mathbf{1}$, đạt được khi $x + 4 = 0$ hay $\mathbf{x}\mathbf{= -}\mathbf{4}$.');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 7, 0.5);

  -- Câu 8: Bài 1c (tu_luan, 0.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (8, 'Ôn tập cuối kì I', 2, 'Bài 1. Cho biểu thức $A = (x + 4)(x - 2) + (x + 5)^{2} - x(x + 4)$.
c) Tìm $x$ để $A = 5$.', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$x = -2$ hoặc $x = -6$', '$A = 5 \Leftrightarrow x^{2} + 8x + 17 = 5 \Leftrightarrow x^{2} + 8x + 12 = 0 \Leftrightarrow (x + 2)(x + 6) = 0$.
$\Leftrightarrow \mathbf{x}\mathbf{= -}\mathbf{2}$ hoặc $\mathbf{x}\mathbf{= -}\mathbf{6}$.');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 8, 0.5);

  -- Câu 9: Bài 2a (tu_luan, 0.25 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (8, 'Ôn tập cuối kì I', 2, 'Bài 2. Phân tích các đa thức sau thành nhân tử:
a) $4x^{2} - 4xy + y^{2} - 25$', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$(2x-y-5)(2x-y+5)$', '$4x^{2} - 4xy + y^{2} - 25 = \left( 4x^{2} - 4xy + y^{2} \right) - 25 = (2x - y)^{2} - 5^{2} = \left( \mathbf{2x}\mathbf{-}\mathbf{y}\mathbf{-}\mathbf{5} \right)\left( \mathbf{2x}\mathbf{-}\mathbf{y}\mathbf{+}\mathbf{5} \right)$.');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 9, 0.25);

  -- Câu 10: Bài 2b (tu_luan, 0.25 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (8, 'Ôn tập cuối kì I', 2, 'Bài 2. Phân tích các đa thức sau thành nhân tử:
b) $x^{2} - 4y^{2} + x + 2y$', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$(x+2y)(x-2y+1)$', '$x^{2} - 4y^{2} + x + 2y = \left( x^{2} - 4y^{2} \right) + (x + 2y) = (x - 2y)(x + 2y) + (x + 2y) = \left( \mathbf{x}\mathbf{+}\mathbf{2y} \right)\left( \mathbf{x}\mathbf{-}\mathbf{2y}\mathbf{+}\mathbf{1} \right)$.');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 10, 0.25);

  -- Câu 11: Bài 2c (tu_luan, 0.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (8, 'Ôn tập cuối kì I', 2, 'Bài 2. Phân tích các đa thức sau thành nhân tử:
c) $4x^{2} - 8xy + 3y^{2}$', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$(2x-y)(2x-3y)$', '$4x^{2} - 8xy + 3y^{2} = 4x^{2} - 2xy - 6xy + 3y^{2} = 2x(2x - y) - 3y(2x - y)$
$= \left( \mathbf{2x}\mathbf{-}\mathbf{y} \right)\left( \mathbf{2x}\mathbf{-}\mathbf{3y} \right)$.');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 11, 0.5);

  -- Câu 12: Bài 2d (tu_luan, 0.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (8, 'Ôn tập cuối kì I', 2, 'Bài 2. Phân tích các đa thức sau thành nhân tử:
d) $x(x + 1)(x + 2)(x + 3) + 1$', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$(x^2+3x+1)^2$', 'Ta có $x(x + 3) = x^{2} + 3x$ và $(x + 1)(x + 2) = x^{2} + 3x + 2$. Đặt $t = x^{2} + 3x$, biểu thức trở thành $t(t + 2) + 1 = (t + 1)^{2}$.
Thay $t = x^{2} + 3x$ ta được $\left( x^{2} + 3x + 1 \right)^{2}$.');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 12, 0.5);

  -- Câu 13: Bài 3a (tu_luan, 0.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (8, 'Ôn tập cuối kì I', 2, 'Bài 3. Biểu đồ quạt tròn dưới đây biểu diễn tỉ lệ phần trăm doanh thu theo loại sản phẩm của một cửa hàng điện tử trong tháng, với tổng doanh thu là $800$ triệu đồng.
a) Lập bảng thống kê doanh thu (triệu đồng) theo từng loại sản phẩm.', 'tu_luan', null, 'anh hinh-de/cki-8-03-bai3a.png', null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Loại | Điện thoại | Máy tính | Phụ kiện | Khác; Tỉ lệ | 40% | 25% | 20% | 15%; Triệu đồng | 320 | 200 | 160 | 120', 'Loại | Điện thoại | Máy tính | Phụ kiện | Khác
Tỉ lệ | 40% | 25% | 20% | 15%
Triệu đồng | 320 | 200 | 160 | 120');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 13, 0.5);

  -- Câu 14: Bài 3b (tu_luan, 0.25 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (8, 'Ôn tập cuối kì I', 2, 'Bài 3. Biểu đồ quạt tròn dưới đây biểu diễn tỉ lệ phần trăm doanh thu theo loại sản phẩm của một cửa hàng điện tử trong tháng, với tổng doanh thu là $800$ triệu đồng.
b) Loại sản phẩm nào có doanh thu thấp nhất? Doanh thu đó là bao nhiêu?', 'tu_luan', null, 'anh hinh-de/cki-8-03-bai3a.png', null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Loại "Khác", $120$ triệu đồng', 'Loại "Khác" có doanh thu thấp nhất, chiếm $15\%$, tức $800 \cdot 15\% = 120$ (triệu đồng).');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 14, 0.25);

  -- Câu 15: Bài 3c (tu_luan, 0.25 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (8, 'Ôn tập cuối kì I', 2, 'Bài 3. Biểu đồ quạt tròn dưới đây biểu diễn tỉ lệ phần trăm doanh thu theo loại sản phẩm của một cửa hàng điện tử trong tháng, với tổng doanh thu là $800$ triệu đồng.
c) Doanh thu từ điện thoại nhiều hơn doanh thu từ phụ kiện bao nhiêu triệu đồng?', 'tu_luan', null, 'anh hinh-de/cki-8-03-bai3a.png', null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$160$ triệu đồng', 'Doanh thu từ điện thoại nhiều hơn doanh thu từ phụ kiện là $320 - 160 = 160$ (triệu đồng).');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 15, 0.25);

  -- Câu 16: Bài 41 (tu_luan, 0.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (8, 'Ôn tập cuối kì I', 2, 'Bài 4. 1) Để đo khoảng cách giữa hai cây $A$, $B$ ở hai bên bờ một cái hồ, người ta chọn điểm $C$, rồi chọn $D$, $E$ sao cho $C$ nằm giữa $A$ và $E$, $C$ nằm giữa $B$ và $D$, $DE \parallel AB$ (hình vẽ). Đo được $AC = 60\ m$, $CE = 20\ m$, $DE = 15\ m$. Tính khoảng cách $AB$.', 'tu_luan', null, 'anh hinh-de/cki-8-03-bai41.png', null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$AB = 45$ m', 'Vì $DE \parallel AB$ nên theo hệ quả của định lí Thales (hai đường thẳng $AE$, $BD$ cắt nhau tại $C$): $\frac{AB}{DE} = \frac{CA}{CE}$.
Suy ra $AB = \frac{DE \cdot CA}{CE} = \frac{15 \cdot 60}{20} = \mathbf{45}\ (m)$.');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 16, 0.5);

  -- Câu 17: Bài 42a (tu_luan, 1.0 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (8, 'Ôn tập cuối kì I', 2, 'Bài 4. 2) Cho tam giác $ABC$ vuông tại $A$. Gọi $M$ là trung điểm của $BC$; $D$ là điểm đối xứng với $A$ qua $M$; $K$ là trung điểm của $AB$. Kẻ $AH\bot DK$ tại $H$ ($H$ thuộc đường thẳng $DK$).
a) Chứng minh tứ giác $ABDC$ là hình chữ nhật.', 'tu_luan', null, 'anh hinh-de/cki-8-03-bai42a.png', null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Chứng minh tứ giác $ABDC$ là hình chữ nhật', 'Tứ giác $ABDC$ có hai đường chéo $AD$ và $BC$ cắt nhau tại trung điểm $M$ của mỗi đường nên là hình bình hành.
Hình bình hành $ABDC$ có $\widehat{BAC} = 90^{\circ}$ (giả thiết).
Vậy $ABDC$ là hình chữ nhật.');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 17, 1.0);

  -- Câu 18: Bài 42b (tu_luan, 1.0 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (8, 'Ôn tập cuối kì I', 2, 'Bài 4. 2) Cho tam giác $ABC$ vuông tại $A$. Gọi $M$ là trung điểm của $BC$; $D$ là điểm đối xứng với $A$ qua $M$; $K$ là trung điểm của $AB$. Kẻ $AH\bot DK$ tại $H$ ($H$ thuộc đường thẳng $DK$).
b) Chứng minh rằng $\widehat{BHC} = 90^{\circ}$.', 'tu_luan', null, 'anh hinh-de/cki-8-03-bai42a.png', null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Chứng minh $\widehat{BHC} = 90^{\circ}$', 'Hình chữ nhật $ABDC$ có hai đường chéo $AD$, $BC$ bằng nhau và cắt nhau tại trung điểm $M$ của mỗi đường nên $MA = MD = MB = MC = \frac{1}{2}BC$.
Xét $\bigtriangleup AHD$ có $\widehat{AHD} = 90^{\circ}$ (vì $AH\bot DK$, $H \in DK$) và $HM$ là đường trung tuyến ứng với cạnh huyền $AD$ nên $HM = \frac{1}{2}AD$.
Vì $AD = BC$ nên $HM = \frac{1}{2}BC$. Xét $\bigtriangleup BHC$ có $HM$ là đường trung tuyến ứng với cạnh $BC$ và $HM = \frac{1}{2}BC$.
Theo định lí đảo của tính chất đường trung tuyến ứng với cạnh huyền, tam giác $BHC$ vuông tại $H$, tức $\widehat{BHC} = 90^{\circ}$ (đpcm).');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 18, 1.0);

  -- Câu 19: Bài 42c (tu_luan, 1.0 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (8, 'Ôn tập cuối kì I', 2, 'Bài 4. 2) Cho tam giác $ABC$ vuông tại $A$. Gọi $M$ là trung điểm của $BC$; $D$ là điểm đối xứng với $A$ qua $M$; $K$ là trung điểm của $AB$. Kẻ $AH\bot DK$ tại $H$ ($H$ thuộc đường thẳng $DK$).
c) Gọi $G$ là giao điểm của $DK$ và $BC$. Chứng minh $BG = \frac{1}{3}BC$.', 'tu_luan', null, 'anh hinh-de/cki-8-03-bai42a.png', null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Chứng minh $BG = \frac{1}{3}BC$', 'Vì $ABDC$ là hình chữ nhật nên $AB \parallel CD$ và $AB = CD$; do đó $KB \parallel CD$ và $KB = \frac{1}{2}AB = \frac{1}{2}CD$.
Hai đường thẳng $KD$ và $BC$ cắt nhau tại $G$ và $KB \parallel CD$ nên theo hệ quả của định lí Thales: $\frac{GB}{GC} = \frac{KB}{CD}$.
Suy ra $\frac{GB}{GC} = \frac{1}{2}$, tức $GC = 2GB$.
Vì $G$ nằm giữa $B$ và $C$ nên $BC = GB + GC = 3GB$, do đó $BG = \frac{1}{3}BC$ (đpcm).');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 19, 1.0);

  -- Câu 20: Bài 5a (tu_luan, 0.25 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (8, 'Ôn tập cuối kì I', 3, 'Bài 5. a) Một chuỗi cà phê đang vận hành $25$ máy pha cà phê tự động cùng loại đặt tại các cửa hàng, với lợi nhuận trung bình của mỗi máy là $1,2$ triệu đồng một ngày. Để mở rộng kinh doanh, chuỗi dự định lắp đặt thêm một số máy cùng loại với máy đang vận hành. Qua khảo sát và phân tích thị trường, kết quả cho thấy: cứ lắp thêm một máy cùng loại vào hoạt động thì lợi nhuận trung bình của mỗi máy trong cả hệ thống lại giảm đi $30$ nghìn đồng một ngày. Hỏi chuỗi nên lắp thêm bao nhiêu máy pha cà phê cùng loại để lợi nhuận trung bình mỗi ngày của cả hệ thống là lớn nhất?', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Bổ sung $7$ hoặc $8$ máy (lợi nhuận lớn nhất $31{,}68$ triệu đồng)', 'Gọi số máy pha cà phê cần bổ sung là $x$ (máy pha cà phê). Điều kiện: $x\mathbb{\in N}$.
Số máy pha cà phê sau khi bổ sung là $25 + x$ (máy pha cà phê). Sau khi bổ sung ta có: lợi nhuận trung bình / ngày của một máy pha cà phê là $1,2 - 0,03x$ (triệu đồng); lợi nhuận trung bình / ngày của cả đội là $M = (25 + x)(1,2 - 0,03x)$ (triệu đồng).
Từ đó $M = - \frac{3}{100}(x - 7)(x - 8) + 31,68$. Với $x\mathbb{\in N}$ thì $(x - 7)(x - 8) \geq 0$ (vì giữa hai số nguyên liên tiếp $7$ và $8$ không có số nguyên nào) nên $M \leq 31,68$.
Do đó $M$ đạt giá trị lớn nhất là $\mathbf{3}\mathbf{1}\mathbf{,}\mathbf{68}$ triệu đồng, khi $x = 7$ hoặc $x = 8$. Kết luận: chuỗi nên bổ sung $\mathbf{7}$ hoặc $\mathbf{8}$ máy pha cà phê.');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 20, 0.25);

  -- Câu 21: Bài 5b (tu_luan, 0.25 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (8, 'Ôn tập cuối kì I', 3, 'Bài 5. b) Tìm số nguyên tố $p$ sao cho $p^{2} + 11$ có đúng $6$ ước số nguyên dương.', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$p = 3$', 'Với $p = 2$: $p^{2} + 11 = 15$ có $4$ ước. Với $p = 3$: $p^{2} + 11 = 20$ có đúng $6$ ước ($1;2;4;5;10;20$), thoả mãn.
Với $p > 3$: $p$ lẻ nên $p^{2} - 1 = (p - 1)(p + 1)$ chia hết cho $8$ (hai số chẵn liên tiếp) và $p$ không chia hết cho $3$ nên $p^{2} - 1$ chia hết cho $3$, do đó $p^{2} - 1$ chia hết cho $24$ và $p^{2} + 11 = \left( p^{2} - 1 \right) + 12$ chia hết cho $12$.
Vì $p^{2} + 11 > 12$ nên $p^{2} + 11$ có ít nhất $7$ ước là $1;2;3;4;6;12$ và chính nó, không thoả mãn. Vậy $\mathbf{p}\mathbf{=}\mathbf{3}$.');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 21, 0.25);

end $de$;

-- ---------------------------------------------------------------------
-- Đề ôn tập cuối kì I – Toán 8 – Đề 04
-- ---------------------------------------------------------------------
do $de$
declare de_id bigint; p_id bigint;
begin
  if exists (select 1 from public.de_thi where ten = 'Đề ôn tập cuối kì I – Toán 8 – Đề 04') then
    raise notice 'Bỏ qua (đã có): %', 'Đề ôn tập cuối kì I – Toán 8 – Đề 04';
    return;
  end if;
  insert into public.de_thi (ten, mo_ta, khoi_lop, thoi_gian_phut, danh_muc)
  values ('Đề ôn tập cuối kì I – Toán 8 – Đề 04', '5 câu trắc nghiệm, đúng/sai, trả lời ngắn + 16 ý tự luận. Điểm mỗi câu theo hướng dẫn chấm.', 8, 90, 'cuoi_ki_1') returning id into de_id;

  -- Câu 1: Câu 1 (trac_nghiem, 0.25 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (8, 'Ôn tập cuối kì I', 1, 'Giá trị của đa thức $x^{2}y - xy^{2}$ tại $x = 3$, $y = - 2$ là:', 'trac_nghiem', '["$6$", "$- 30$", "$- 6$", "$30$"]'::jsonb, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'B', null);
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 1, 0.25);

  -- Câu 2: Câu 2 (trac_nghiem, 0.25 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (8, 'Ôn tập cuối kì I', 1, 'Kết quả của phép nhân $(x + 2)\left( x^{2} - 2x + 4 \right)$ là:', 'trac_nghiem', '["$x^{3} - 8$", "$x^{3} + 4$", "$x^{3} + 8$", "$x^{3} + 6$"]'::jsonb, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'C', null);
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 2, 0.25);

  -- Câu 3: Câu 3 (trac_nghiem, 0.25 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (8, 'Ôn tập cuối kì I', 1, 'Cho hình thang cân $ABCD$ ($AB \parallel CD$) có $\widehat{A} = 110^{\circ}$. Số đo $\widehat{D}$ là:', 'trac_nghiem', '["$110^{\\circ}$", "$80^{\\circ}$", "$90^{\\circ}$", "$70^{\\circ}$"]'::jsonb, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'D', null);
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 3, 0.25);

  -- Câu 4: Câu 4 (trac_nghiem, 0.25 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (8, 'Ôn tập cuối kì I', 1, 'Cho tam giác $ABC$, $D \in AB$, $E \in AC$, $DE \parallel BC$, $AD = 4\ cm$, $AB = 10\ cm$, $DE = 6\ cm$. Độ dài $BC$ là:', 'trac_nghiem', '["$15\\ cm$", "$9\\ cm$", "$24\\ cm$", "$7,5\\ cm$"]'::jsonb, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'A', null);
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 4, 0.25);

  -- Câu 5: Câu 5 (dung_sai, 1.0 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (8, 'Ôn tập cuối kì I', 1, 'Cho các khẳng định sau. Hãy cho biết mỗi khẳng định đúng hay sai?', 'dung_sai', '["Với mọi số thực $x$ ta có $(x - 2)^{2} + 1 > 0$.", "Hình bình hành có hai đường chéo vuông góc là hình thoi.", "Số liệu về nhiệt độ trung bình mỗi ngày trong một tuần là số liệu rời rạc.", "Hai đường chéo của hình chữ nhật vuông góc với nhau."]'::jsonb, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'DDSS', null);
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 5, 1.0);

  -- Câu 6: Bài 1a (tu_luan, 0.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (8, 'Ôn tập cuối kì I', 2, 'Bài 1. Cho biểu thức $A = (x + 2)(x + 1) - (x + 5)^{2} - x(x - 1)$.
a) Chứng minh rằng $A = - x^{2} - 6x - 23$.', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Chứng minh $A = - x^{2} - 6x - 23$', 'Ta có $A = \left( x^{2} + 3x + 2 \right) - \left( x^{2} + 10x + 25 \right) - \left( x^{2} - x \right)$
$= x^{2} + 3x + 2 - x^{2} - 10x - 25 - x^{2} + x = - x^{2} - 6x - 23$ (đpcm).');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 6, 0.5);

  -- Câu 7: Bài 1b (tu_luan, 0.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (8, 'Ôn tập cuối kì I', 2, 'Bài 1. Cho biểu thức $A = (x + 2)(x + 1) - (x + 5)^{2} - x(x - 1)$.
b) Tìm giá trị lớn nhất của $A$ và giá trị của $x$ tương ứng.', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$A$ lớn nhất bằng $-14$ khi $x = -3$', '$A = - x^{2} - 6x - 23 = - (x + 3)^{2} - 14$.
Vì $- (x + 3)^{2} \leq 0$ với mọi $x$ nên $A \leq - 14$. Vậy giá trị lớn nhất của $A$ là $\mathbf{-}\mathbf{14}$, đạt được khi $x + 3 = 0$ hay $\mathbf{x}\mathbf{= -}\mathbf{3}$.');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 7, 0.5);

  -- Câu 8: Bài 1c (tu_luan, 0.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (8, 'Ôn tập cuối kì I', 2, 'Bài 1. Cho biểu thức $A = (x + 2)(x + 1) - (x + 5)^{2} - x(x - 1)$.
c) Tìm $x$ để $A = - 23$.', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$x = 0$ hoặc $x = -6$', '$A = - 23 \Leftrightarrow - x^{2} - 6x - 23 = - 23 \Leftrightarrow x^{2} + 6x = 0 \Leftrightarrow (x + 0)(x + 6) = 0$.
$\Leftrightarrow \mathbf{x}\mathbf{=}\mathbf{0}$ hoặc $\mathbf{x}\mathbf{= -}\mathbf{6}$.');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 8, 0.5);

  -- Câu 9: Bài 2a (tu_luan, 0.25 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (8, 'Ôn tập cuối kì I', 2, 'Bài 2. Phân tích các đa thức sau thành nhân tử:
a) $y^{2} - x^{2} + 10x - 25$', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$(y-x+5)(y+x-5)$', '$y^{2} - x^{2} + 10x - 25 = y^{2} - \left( x^{2} - 10x + 25 \right) = y^{2} - (x - 5)^{2} = \left( \mathbf{y}\mathbf{-}\mathbf{x}\mathbf{+}\mathbf{5} \right)\left( \mathbf{y}\mathbf{+}\mathbf{x}\mathbf{-}\mathbf{5} \right)$.');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 9, 0.25);

  -- Câu 10: Bài 2b (tu_luan, 0.25 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (8, 'Ôn tập cuối kì I', 2, 'Bài 2. Phân tích các đa thức sau thành nhân tử:
b) $xy - 2x + 5y - 10$', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$(x+5)(y-2)$', '$xy - 2x + 5y - 10 = (xy - 2x) + (5y - 10) = x(y - 2) + 5(y - 2) = \left( \mathbf{x}\mathbf{+}\mathbf{5} \right)\left( \mathbf{y}\mathbf{-}\mathbf{2} \right)$.');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 10, 0.25);

  -- Câu 11: Bài 2c (tu_luan, 0.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (8, 'Ôn tập cuối kì I', 2, 'Bài 2. Phân tích các đa thức sau thành nhân tử:
c) $x^{2} + xy - 2y^{2}$', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$(x-y)(x+2y)$', '$x^{2} + xy - 2y^{2} = x^{2} - xy + 2xy - 2y^{2} = x(x - y) + 2y(x - y)$
$= \left( \mathbf{x}\mathbf{-}\mathbf{y} \right)\left( \mathbf{x}\mathbf{+}\mathbf{2y} \right)$.');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 11, 0.5);

  -- Câu 12: Bài 2d (tu_luan, 0.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (8, 'Ôn tập cuối kì I', 2, 'Bài 2. Phân tích các đa thức sau thành nhân tử:
d) $(x - 2y)^{2} - 5(x - 2y) + 6$', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$(x-2y-2)(x-2y-3)$', 'Đặt $t = x - 2y$. Biểu thức trở thành $t^{2} - 5t + 6 = (t - 2)(t - 3)$.
Thay $t = x - 2y$ ta được $(x - 2y - 2)(x - 2y - 3)$.');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 12, 0.5);

  -- Câu 13: Bài 3a (tu_luan, 0.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (8, 'Ôn tập cuối kì I', 2, 'Bài 3. Biểu đồ cột kép dưới đây cho biết số học sinh khối $7$ và khối $8$ đăng kí tham gia các môn thể thao của trường (mỗi học sinh chỉ đăng kí một môn).
a) Lập bảng thống kê số học sinh đăng kí mỗi môn thể thao của hai khối.', 'tu_luan', null, 'anh hinh-de/cki-8-04-bai3a.png', null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Môn | Bóng đá | Cầu lông | Bơi lội | Bóng rổ; Khối 7 | 30 | 20 | 25 | 25; Khối 8 | 32 | 18 | 15 | 35', 'Môn | Bóng đá | Cầu lông | Bơi lội | Bóng rổ
Khối 7 | 30 | 20 | 25 | 25
Khối 8 | 32 | 18 | 15 | 35');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 13, 0.5);

  -- Câu 14: Bài 3b (tu_luan, 0.25 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (8, 'Ôn tập cuối kì I', 2, 'Bài 3. Biểu đồ cột kép dưới đây cho biết số học sinh khối $7$ và khối $8$ đăng kí tham gia các môn thể thao của trường (mỗi học sinh chỉ đăng kí một môn).
b) Môn thể thao nào có tổng số học sinh đăng kí của hai khối ít nhất?', 'tu_luan', null, 'anh hinh-de/cki-8-04-bai3a.png', null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Cầu lông ($38$ học sinh)', 'Tổng số học sinh đăng kí: Bóng đá: $30 + 32 = 62$; Cầu lông: $20 + 18 = 38$; Bơi lội: $25 + 15 = 40$; Bóng rổ: $25 + 35 = 60$.
Vậy Cầu lông có tổng số học sinh đăng kí ít nhất (38 học sinh).');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 14, 0.25);

  -- Câu 15: Bài 3c (tu_luan, 0.25 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (8, 'Ôn tập cuối kì I', 2, 'Bài 3. Biểu đồ cột kép dưới đây cho biết số học sinh khối $7$ và khối $8$ đăng kí tham gia các môn thể thao của trường (mỗi học sinh chỉ đăng kí một môn).
c) Số học sinh khối $8$ đăng kí môn Bóng rổ chiếm bao nhiêu phần trăm số học sinh khối $8$ tham gia?', 'tu_luan', null, 'anh hinh-de/cki-8-04-bai3a.png', null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$35\%$', 'Số học sinh khối 8 tham gia: $32 + 18 + 15 + 35 = 100$. Tỉ lệ cần tính: $\frac{35}{100} \cdot 100\% = 35\%$.');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 15, 0.25);

  -- Câu 16: Bài 41 (tu_luan, 0.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (8, 'Ôn tập cuối kì I', 2, 'Bài 4. 1) Ba con đường thẳng song song $a$, $b$, $c$ cắt hai hàng rào thẳng $m$ và $n$ (hình vẽ). Trên hàng rào $m$ có $AB = 12\ m$, $BC = 18\ m$; trên hàng rào $n$ có $A^{''}B^{''} = 10\ m$. Tính độ dài $B^{''}C^{''}$.', 'tu_luan', null, 'anh hinh-de/cki-8-04-bai41.png', null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$B''C'' = 15$ m', 'Ba đường thẳng song song $a$, $b$, $c$ cắt hai đường thẳng $m$, $n$ nên theo định lí Thales: $\frac{AB}{BC} = \frac{A^{''}B^{''}}{B^{''}C^{''}}$.
Suy ra $B^{''}C^{''} = \frac{BC \cdot A^{''}B^{''}}{AB} = \frac{18 \cdot 10}{12} = \mathbf{15}\ (m)$.');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 16, 0.5);

  -- Câu 17: Bài 42a (tu_luan, 1.0 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (8, 'Ôn tập cuối kì I', 2, 'Bài 4. 2) Cho hình vuông $ABCD$. Gọi $E$, $F$ lần lượt là trung điểm của $AB$ và $CD$. Kẻ $AT\bot CE$ tại $T$ ($T$ thuộc đường thẳng $CE$). Gọi $Q$ là giao điểm của $CE$ và $BD$.
a) Chứng minh tứ giác $AEFD$ là hình chữ nhật.', 'tu_luan', null, 'anh hinh-de/cki-8-04-bai42a.png', null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Chứng minh tứ giác $AEFD$ là hình chữ nhật', 'Vì $AE = \frac{1}{2}AB = \frac{1}{2}CD = DF$ và $AE \parallel DF$ (do $AB \parallel CD$) nên $AEFD$ là hình bình hành.
Hình bình hành $AEFD$ có $\widehat{DAE} = 90^{\circ}$ (góc của hình vuông).
Vậy $AEFD$ là hình chữ nhật.');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 17, 1.0);

  -- Câu 18: Bài 42b (tu_luan, 1.0 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (8, 'Ôn tập cuối kì I', 2, 'Bài 4. 2) Cho hình vuông $ABCD$. Gọi $E$, $F$ lần lượt là trung điểm của $AB$ và $CD$. Kẻ $AT\bot CE$ tại $T$ ($T$ thuộc đường thẳng $CE$). Gọi $Q$ là giao điểm của $CE$ và $BD$.
b) Chứng minh rằng $\widehat{BTD} = 90^{\circ}$.', 'tu_luan', null, 'anh hinh-de/cki-8-04-bai42a.png', null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Chứng minh $\widehat{BTD} = 90^{\circ}$', 'Gọi $O$ là giao điểm của $AC$ và $BD$. Hình vuông $ABCD$ có hai đường chéo bằng nhau và cắt nhau tại trung điểm $O$ mỗi đường nên $OA = OC = OB = OD = \frac{1}{2}AC = \frac{1}{2}BD$.
Xét $\bigtriangleup ATC$ có $\widehat{ATC} = 90^{\circ}$ (vì $AT\bot CE$, $T \in CE$) và $TO$ là đường trung tuyến ứng với cạnh huyền $AC$ nên $TO = \frac{1}{2}AC$.
Vì $AC = BD$ nên $TO = \frac{1}{2}BD$. Xét $\bigtriangleup BTD$ có $TO$ là đường trung tuyến ứng với cạnh $BD$ và $TO = \frac{1}{2}BD$.
Theo định lí đảo của tính chất đường trung tuyến ứng với cạnh huyền, tam giác $BTD$ vuông tại $T$, tức $\widehat{BTD} = 90^{\circ}$ (đpcm).');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 18, 1.0);

  -- Câu 19: Bài 42c (tu_luan, 1.0 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (8, 'Ôn tập cuối kì I', 2, 'Bài 4. 2) Cho hình vuông $ABCD$. Gọi $E$, $F$ lần lượt là trung điểm của $AB$ và $CD$. Kẻ $AT\bot CE$ tại $T$ ($T$ thuộc đường thẳng $CE$). Gọi $Q$ là giao điểm của $CE$ và $BD$.
c) Chứng minh rằng $QD = 2QB$ và $Q$ là trọng tâm của tam giác $ABC$.', 'tu_luan', null, 'anh hinh-de/cki-8-04-bai42a.png', null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Chứng minh $QD = 2QB$ và $Q$ là trọng tâm của tam giác $ABC$', 'Vì $AB \parallel CD$ nên $BE \parallel DC$. Hai đường thẳng $CE$ và $BD$ cắt nhau tại $Q$ nên theo hệ quả của định lí Thales: $\frac{QB}{QD} = \frac{BE}{DC}$.
Vì $BE = \frac{1}{2}AB = \frac{1}{2}DC$ nên $\frac{QB}{QD} = \frac{1}{2}$, suy ra $QD = 2QB$ (đpcm).
Vì $Q$ nằm giữa $B$ và $D$ nên $BD = 3QB$, mà $BO = \frac{1}{2}BD$ nên $BQ = \frac{1}{3}BD = \frac{2}{3}BO$.
Trong $\bigtriangleup ABC$, $BO$ và $CE$ là hai đường trung tuyến ($O$, $E$ là trung điểm của $AC$, $AB$) cắt nhau tại $Q$ với $BQ = \frac{2}{3}BO$ nên $Q$ là trọng tâm của $\bigtriangleup ABC$ (đpcm).');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 19, 1.0);

  -- Câu 20: Bài 5a (tu_luan, 0.25 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (8, 'Ôn tập cuối kì I', 3, 'Bài 5. a) Một công ty vận tải tính được chi phí khai thác một tuyến xe buýt khi chạy $x$ chuyến mỗi ngày là $C(x) = 2x^{2} - 16x + 50$ (triệu đồng). Hỏi mỗi ngày công ty nên chạy bao nhiêu chuyến để chi phí nhỏ nhất? Tìm chi phí nhỏ nhất đó.', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$4$ chuyến mỗi ngày, chi phí nhỏ nhất $18$ triệu đồng', 'Chi phí là $C(x) = 2x^{2} - 16x + 50$ với $x > 0$.
Ta có $C = 2x^{2} - 16x + 50 = 2(x - 4)^{2} + 18 \geq 18$.
Dấu "$=$" xảy ra khi $x = 4$. Vậy mỗi ngày cần sản xuất $\mathbf{4}$ chuyến thì chi phí nhỏ nhất, bằng $\mathbf{18}$ triệu đồng.');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 20, 0.25);

  -- Câu 21: Bài 5b (tu_luan, 0.25 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (8, 'Ôn tập cuối kì I', 3, 'Bài 5. b) Tìm số nguyên tố $p$ sao cho các số $p + 2$, $p + 6$, $p + 8$, $p + 14$ cũng đều là số nguyên tố.', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$p = 5$', 'Xét số dư của $p$ khi chia cho $5$. Nếu $p \equiv 1\ (mod\ 5)$ thì $p + 14 \equiv 0$; nếu $p \equiv 2$ thì $p + 8 \equiv 0$; nếu $p \equiv 3$ thì $p + 2 \equiv 0$; nếu $p \equiv 4$ thì $p + 6 \equiv 0\ (mod\ 5)$.
Trong mỗi trường hợp $p ≢ 0\ (mod\ 5)$, một trong các số $p + 2$, $p + 6$, $p + 8$, $p + 14$ chia hết cho $5$ và lớn hơn $5$ nên là hợp số, trái giả thiết. Vậy $p \equiv 0\ (mod\ 5)$, mà $p$ nguyên tố nên $p = 5$.
Thử lại: $5 + 2 = 7$, $5 + 6 = 11$, $5 + 8 = 13$, $5 + 14 = 19$ đều là số nguyên tố. Vậy $\mathbf{p}\mathbf{=}\mathbf{5}$.');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 21, 0.25);

end $de$;

-- ---------------------------------------------------------------------
-- Đề ôn tập cuối kì I – Toán 8 – Đề 05
-- ---------------------------------------------------------------------
do $de$
declare de_id bigint; p_id bigint;
begin
  if exists (select 1 from public.de_thi where ten = 'Đề ôn tập cuối kì I – Toán 8 – Đề 05') then
    raise notice 'Bỏ qua (đã có): %', 'Đề ôn tập cuối kì I – Toán 8 – Đề 05';
    return;
  end if;
  insert into public.de_thi (ten, mo_ta, khoi_lop, thoi_gian_phut, danh_muc)
  values ('Đề ôn tập cuối kì I – Toán 8 – Đề 05', '5 câu trắc nghiệm, đúng/sai, trả lời ngắn + 16 ý tự luận. Điểm mỗi câu theo hướng dẫn chấm.', 8, 90, 'cuoi_ki_1') returning id into de_id;

  -- Câu 1: Câu 1 (trac_nghiem, 0.25 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (8, 'Ôn tập cuối kì I', 1, 'Đa thức $x^{2}y + xy^{2} - x^{2}y$ sau khi thu gọn có bậc là:', 'trac_nghiem', '["$2$", "$4$", "$5$", "$3$"]'::jsonb, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'D', null);
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 1, 0.25);

  -- Câu 2: Câu 2 (trac_nghiem, 0.25 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (8, 'Ôn tập cuối kì I', 1, 'Đẳng thức nào sau đây là hằng đẳng thức?', 'trac_nghiem', '["$(a - b)^{2} = a^{2} - b^{2}$", "$(a - b)(a + b) = a^{2} - b^{2}$", "$(a + b)^{2} = a^{2} + b^{2}$", "$(a - b)(a + b) = a^{2} + b^{2}$"]'::jsonb, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'B', null);
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 2, 0.25);

  -- Câu 3: Câu 3 (trac_nghiem, 0.25 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (8, 'Ôn tập cuối kì I', 1, 'Tứ giác nào sau đây chắc chắn là hình chữ nhật?', 'trac_nghiem', '["Tứ giác có ba góc vuông", "Tứ giác có hai góc vuông", "Tứ giác có hai đường chéo bằng nhau", "Tứ giác có hai cạnh kề bằng nhau"]'::jsonb, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'A', null);
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 3, 0.25);

  -- Câu 4: Câu 4 (trac_nghiem, 0.25 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (8, 'Ôn tập cuối kì I', 1, 'Cho tam giác $ABC$ có $AB = 5\ cm$, $AC = 7\ cm$, $AD$ là phân giác ($D \in BC$), $DB = 2,5\ cm$. Độ dài $DC$ là:', 'trac_nghiem', '["$2,5\\ cm$", "$7\\ cm$", "$3,5\\ cm$", "$1,8\\ cm$"]'::jsonb, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'C', null);
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 4, 0.25);

  -- Câu 5: Câu 5 (dung_sai, 1.0 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (8, 'Ôn tập cuối kì I', 1, 'Cho các khẳng định sau. Hãy cho biết mỗi khẳng định đúng hay sai?', 'dung_sai', '["Đơn thức $- 7x^{3}y$ có hệ số là $- 7$ và bậc là $4$.", "Phân tích đa thức $x^{2} - 2x$ thành nhân tử ta được $x(x - 2)$.", "Tứ giác có bốn cạnh bằng nhau là hình vuông.", "Trong biểu đồ quạt tròn, tổng các tỉ lệ phần trăm bằng $100\\%$."]'::jsonb, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'DDSD', null);
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 5, 1.0);

  -- Câu 6: Bài 1a (tu_luan, 0.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (8, 'Ôn tập cuối kì I', 2, 'Bài 1. Cho biểu thức $A = (x + 2)(x - 1) + (x - 5)^{2} - x(x - 1)$.
a) Chứng minh rằng $A = x^{2} - 8x + 23$.', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Chứng minh $A = x^{2} - 8x + 23$', 'Ta có $A = \left( x^{2} + x - 2 \right) + \left( x^{2} - 10x + 25 \right) - \left( x^{2} - x \right)$
$= x^{2} + x - 2 + x^{2} - 10x + 25 - x^{2} + x = x^{2} - 8x + 23$ (đpcm).');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 6, 0.5);

  -- Câu 7: Bài 1b (tu_luan, 0.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (8, 'Ôn tập cuối kì I', 2, 'Bài 1. Cho biểu thức $A = (x + 2)(x - 1) + (x - 5)^{2} - x(x - 1)$.
b) Tìm giá trị nhỏ nhất của $A$ và giá trị của $x$ tương ứng.', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$A$ nhỏ nhất bằng $7$ khi $x = 4$', '$A = x^{2} - 8x + 23 = (x - 4)^{2} + 7$.
Vì $(x - 4)^{2} \geq 0$ với mọi $x$ nên $A \geq 7$. Vậy giá trị nhỏ nhất của $A$ là $\mathbf{7}$, đạt được khi $x - 4 = 0$ hay $\mathbf{x}\mathbf{=}\mathbf{4}$.');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 7, 0.5);

  -- Câu 8: Bài 1c (tu_luan, 0.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (8, 'Ôn tập cuối kì I', 2, 'Bài 1. Cho biểu thức $A = (x + 2)(x - 1) + (x - 5)^{2} - x(x - 1)$.
c) Tìm $x$ để $A = 16$.', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$x = 7$ hoặc $x = 1$', '$A = 16 \Leftrightarrow x^{2} - 8x + 23 = 16 \Leftrightarrow x^{2} - 8x + 7 = 0 \Leftrightarrow (x - 7)(x - 1) = 0$.
$\Leftrightarrow \mathbf{x}\mathbf{=}\mathbf{7}$ hoặc $\mathbf{x}\mathbf{=}\mathbf{1}$.');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 8, 0.5);

  -- Câu 9: Bài 2a (tu_luan, 0.25 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (8, 'Ôn tập cuối kì I', 2, 'Bài 2. Phân tích các đa thức sau thành nhân tử:
a) $x^{2} - 10x - 4y^{2} + 25$', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$(x-5-2y)(x-5+2y)$', '$x^{2} - 10x - 4y^{2} + 25 = \left( x^{2} - 10x + 25 \right) - 4y^{2} = (x - 5)^{2} - (2y)^{2} = \left( \mathbf{x}\mathbf{-}\mathbf{5}\mathbf{-}\mathbf{2y} \right)\left( \mathbf{x}\mathbf{-}\mathbf{5}\mathbf{+}\mathbf{2y} \right)$.');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 9, 0.25);

  -- Câu 10: Bài 2b (tu_luan, 0.25 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (8, 'Ôn tập cuối kì I', 2, 'Bài 2. Phân tích các đa thức sau thành nhân tử:
b) $2x^{2} + 4xy - 3x - 6y$', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$(2x-3)(x+2y)$', '$2x^{2} + 4xy - 3x - 6y = \left( 2x^{2} + 4xy \right) - (3x + 6y) = 2x(x + 2y) - 3(x + 2y) = \left( \mathbf{2x}\mathbf{-}\mathbf{3} \right)\left( \mathbf{x}\mathbf{+}\mathbf{2y} \right)$.');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 10, 0.25);

  -- Câu 11: Bài 2c (tu_luan, 0.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (8, 'Ôn tập cuối kì I', 2, 'Bài 2. Phân tích các đa thức sau thành nhân tử:
c) $2x^{2} - 5xy + 2y^{2}$', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$(2x-y)(x-2y)$', '$2x^{2} - 5xy + 2y^{2} = 2x^{2} - xy - 4xy + 2y^{2} = x(2x - y) - 2y(2x - y)$
$= \left( \mathbf{2x}\mathbf{-}\mathbf{y} \right)\left( \mathbf{x}\mathbf{-}\mathbf{2y} \right)$.');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 11, 0.5);

  -- Câu 12: Bài 2d (tu_luan, 0.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (8, 'Ôn tập cuối kì I', 2, 'Bài 2. Phân tích các đa thức sau thành nhân tử:
d) $\left( x^{2} + x + 4 \right)^{2} + 8x\left( x^{2} + x + 4 \right) + 15x^{2}$', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$(x+2)^2(x^2+6x+4)$', 'Đặt $t = x^{2} + x + 4$. Biểu thức trở thành $t^{2} + 8xt + 15x^{2} = (t + 3x)(t + 5x)$.
Thay $t = x^{2} + x + 4$: $\left( x^{2} + 4x + 4 \right)\left( x^{2} + 6x + 4 \right) = (x + 2)^{2}\left( x^{2} + 6x + 4 \right)$.');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 12, 0.5);

  -- Câu 13: Bài 3a (tu_luan, 0.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (8, 'Ôn tập cuối kì I', 2, 'Bài 3. Biểu đồ quạt tròn dưới đây biểu diễn tỉ lệ phần trăm diện tích các loại đất nông nghiệp của một hợp tác xã, với tổng diện tích là $50\ ha$.
a) Lập bảng thống kê diện tích (ha) của từng loại đất.', 'tu_luan', null, 'anh hinh-de/cki-8-05-bai3a.png', null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Loại | Lúa | Rau màu | Cây ăn quả | Thủy sản | Khác; Tỉ lệ | 44% | 20% | 18% | 10% | 8%; Diện tích (ha) | 22 | 10 | 9 | 5 | 4', 'Loại | Lúa | Rau màu | Cây ăn quả | Thủy sản | Khác
Tỉ lệ | 44% | 20% | 18% | 10% | 8%
Diện tích (ha) | 22 | 10 | 9 | 5 | 4');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 13, 0.5);

  -- Câu 14: Bài 3b (tu_luan, 0.25 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (8, 'Ôn tập cuối kì I', 2, 'Bài 3. Biểu đồ quạt tròn dưới đây biểu diễn tỉ lệ phần trăm diện tích các loại đất nông nghiệp của một hợp tác xã, với tổng diện tích là $50\ ha$.
b) Loại đất nào có diện tích lớn nhất? Diện tích đó là bao nhiêu ha?', 'tu_luan', null, 'anh hinh-de/cki-8-05-bai3a.png', null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Lúa, $22$ ha', 'Đất trồng lúa có diện tích lớn nhất, chiếm $44\%$, tức $50 \cdot 44\% = 22$ (ha).');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 14, 0.25);

  -- Câu 15: Bài 3c (tu_luan, 0.25 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (8, 'Ôn tập cuối kì I', 2, 'Bài 3. Biểu đồ quạt tròn dưới đây biểu diễn tỉ lệ phần trăm diện tích các loại đất nông nghiệp của một hợp tác xã, với tổng diện tích là $50\ ha$.
c) Diện tích trồng cây ăn quả nhiều hơn diện tích nuôi thủy sản bao nhiêu ha?', 'tu_luan', null, 'anh hinh-de/cki-8-05-bai3a.png', null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$4$ ha', 'Diện tích trồng cây ăn quả nhiều hơn diện tích nuôi thủy sản là $9 - 5 = 4$ (ha).');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 15, 0.25);

  -- Câu 16: Bài 41 (tu_luan, 0.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (8, 'Ôn tập cuối kì I', 2, 'Bài 4. 1) Một mảnh đất hình thang $ABCD$ ($AB \parallel CD$) có $AB = 30\ m$, $CD = 60\ m$. Hai lối đi thẳng $AC$ và $BD$ cắt nhau tại $O$ (hình vẽ). Biết lối đi $AC$ dài $45\ m$. Tính khoảng cách $OA$.', 'tu_luan', null, 'anh hinh-de/cki-8-05-bai41.png', null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$OA = 15$ m', 'Vì $AB \parallel CD$ nên theo hệ quả của định lí Thales: $\frac{OA}{OC} = \frac{AB}{CD} = \frac{30}{60} = \frac{1}{2}$, suy ra $OC = 2OA$.
Vì $O$ nằm giữa $A$ và $C$ nên $AC = OA + OC = 3OA$. Do đó $OA = \frac{45}{3} = \mathbf{15}\ (m)$.');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 16, 0.5);

  -- Câu 17: Bài 42a (tu_luan, 1.0 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (8, 'Ôn tập cuối kì I', 2, 'Bài 4. 2) Cho hình vuông $ABCD$. Lấy điểm $M$ thuộc cạnh $AB$ ($M$ khác $A$, $B$). Qua $M$ kẻ đường thẳng song song với $AC$ cắt $BC$ tại $N$ và đường thẳng song song với $BD$ cắt $AD$ tại $P$. Qua $N$ kẻ đường thẳng song song với $BD$ cắt $CD$ tại $Q$. Kẻ $MT\bot AQ$ tại $T$.
a) Chứng minh tứ giác $MNQP$ là hình chữ nhật.', 'tu_luan', null, 'anh hinh-de/cki-8-05-bai42a.png', null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Chứng minh tứ giác $MNQP$ là hình chữ nhật', 'Vì $MN \parallel AC$, $NQ \parallel BD$ và $AC\bot BD$ nên $MN\bot NQ$, tức $\widehat{MNQ} = 90^{\circ}$. Lại có $MP \parallel BD \parallel NQ$ nên $MP \parallel NQ$.
Theo định lí Thales: $\bigtriangleup ABD$ có $MP \parallel BD$ nên $AP = AM$; $\bigtriangleup ABC$ có $MN \parallel AC$ nên $BN = BM$; $\bigtriangleup CBD$ có $NQ \parallel BD$ nên $CQ = CN$. Vì $AB = BC = CD = DA$ nên $CQ = CN = AM = AP$, suy ra $DP = DQ$ và $PQ \parallel AC$ (định lí Thales đảo), do đó $PQ \parallel MN$.
Tứ giác $MNQP$ có $MN \parallel PQ$, $MP \parallel NQ$ nên là hình bình hành; hình bình hành này có $\widehat{MNQ} = 90^{\circ}$ nên là hình chữ nhật.');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 17, 1.0);

  -- Câu 18: Bài 42b (tu_luan, 1.0 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (8, 'Ôn tập cuối kì I', 2, 'Bài 4. 2) Cho hình vuông $ABCD$. Lấy điểm $M$ thuộc cạnh $AB$ ($M$ khác $A$, $B$). Qua $M$ kẻ đường thẳng song song với $AC$ cắt $BC$ tại $N$ và đường thẳng song song với $BD$ cắt $AD$ tại $P$. Qua $N$ kẻ đường thẳng song song với $BD$ cắt $CD$ tại $Q$. Kẻ $MT\bot AQ$ tại $T$.
b) Chứng minh rằng $\widehat{NTP} = 90^{\circ}$.', 'tu_luan', null, 'anh hinh-de/cki-8-05-bai42a.png', null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Chứng minh $\widehat{NTP} = 90^{\circ}$', 'Gọi $S$ là giao điểm của $MQ$ và $NP$. Hình chữ nhật $MNQP$ có hai đường chéo $MQ$, $NP$ bằng nhau và cắt nhau tại trung điểm $S$ của mỗi đường nên $SM = SQ = SN = SP = \frac{1}{2}MQ = \frac{1}{2}NP$.
Xét $\bigtriangleup MTQ$ có $\widehat{MTQ} = 90^{\circ}$ (vì $MT\bot AQ$, $T \in AQ$) và $TS$ là đường trung tuyến ứng với cạnh huyền $MQ$ nên $TS = \frac{1}{2}MQ$.
Vì $MQ = NP$ nên $TS = \frac{1}{2}NP$. Xét $\bigtriangleup NTP$ có $TS$ là đường trung tuyến ứng với cạnh $NP$ và $TS = \frac{1}{2}NP$.
Theo định lí đảo của tính chất đường trung tuyến ứng với cạnh huyền, tam giác $NTP$ vuông tại $T$, tức $\widehat{NTP} = 90^{\circ}$ (đpcm).');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 18, 1.0);

  -- Câu 19: Bài 42c (tu_luan, 1.0 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (8, 'Ôn tập cuối kì I', 2, 'Bài 4. 2) Cho hình vuông $ABCD$. Lấy điểm $M$ thuộc cạnh $AB$ ($M$ khác $A$, $B$). Qua $M$ kẻ đường thẳng song song với $AC$ cắt $BC$ tại $N$ và đường thẳng song song với $BD$ cắt $AD$ tại $P$. Qua $N$ kẻ đường thẳng song song với $BD$ cắt $CD$ tại $Q$. Kẻ $MT\bot AQ$ tại $T$.
c) Chứng minh rằng $\frac{MN}{AC} + \frac{MP}{BD} = 1$ và chu vi hình chữ nhật $MNQP$ không đổi khi $M$ di chuyển trên $AB$. Tính chu vi đó biết $AC = 8\ cm$.', 'tu_luan', null, 'anh hinh-de/cki-8-05-bai42a.png', null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Chứng minh $\frac{MN}{AC} + \frac{MP}{BD} = 1$; chu vi $MNQP$ bằng $16$ cm', 'Xét $\bigtriangleup ABC$ có $MN \parallel AC$: $\frac{MN}{AC} = \frac{BM}{BA}$. Xét $\bigtriangleup ABD$ có $MP \parallel BD$: $\frac{MP}{BD} = \frac{AM}{AB}$.
Cộng vế với vế: $\frac{MN}{AC} + \frac{MP}{BD} = \frac{BM + AM}{AB} = 1$ (đpcm).
Vì $AC = BD$ nên $MN + MP = AC$. Chu vi hình chữ nhật $MNQP$ là $2(MN + MP) = 2AC$, không đổi vì $AC$ là đường chéo của hình vuông $ABCD$ cố định.
Với $AC = 8\ cm$ thì chu vi hình chữ nhật $MNQP$ bằng $2 \cdot 8 = \mathbf{16}\mathbf{\ }\mathbf{cm}$.');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 19, 1.0);

  -- Câu 20: Bài 5a (tu_luan, 0.25 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (8, 'Ôn tập cuối kì I', 3, 'Bài 5. a) Một hợp tác xã chăn nuôi đang nuôi một đàn gồm $31$ con bò sữa cùng giống, với lợi nhuận trung bình của mỗi con là $2$ triệu đồng một tháng. Để mở rộng quy mô, hợp tác xã dự định nuôi thêm một số bò cùng giống với đàn đang nuôi. Qua khảo sát và phân tích, kết quả cho thấy: cứ nuôi thêm một con thì lợi nhuận trung bình của mỗi con trong cả đàn lại giảm đi $50$ nghìn đồng một tháng. Hỏi hợp tác xã nên nuôi thêm bao nhiêu con bò cùng giống để lợi nhuận trung bình mỗi tháng của cả đàn là lớn nhất?', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Bổ sung $4$ hoặc $5$ con bò (lợi nhuận lớn nhất $63$ triệu đồng)', 'Gọi số con bò cần bổ sung là $x$ (con bò). Điều kiện: $x\mathbb{\in N}$.
Số con bò sau khi bổ sung là $31 + x$ (con bò). Sau khi bổ sung ta có: lợi nhuận trung bình / tháng của một con bò là $2 - 0,05x$ (triệu đồng); lợi nhuận trung bình / tháng của cả đội là $M = (31 + x)(2 - 0,05x)$ (triệu đồng).
Từ đó $M = - \frac{1}{20}(x - 4)(x - 5) + 63$. Với $x\mathbb{\in N}$ thì $(x - 4)(x - 5) \geq 0$ (vì giữa hai số nguyên liên tiếp $4$ và $5$ không có số nguyên nào) nên $M \leq 63$.
Do đó $M$ đạt giá trị lớn nhất là $\mathbf{63}$ triệu đồng, khi $x = 4$ hoặc $x = 5$. Kết luận: hợp tác xã nên bổ sung $\mathbf{4}$ hoặc $\mathbf{5}$ con bò.');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 20, 0.25);

  -- Câu 21: Bài 5b (tu_luan, 0.25 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (8, 'Ôn tập cuối kì I', 3, 'Bài 5. b) Tìm các cặp số nguyên dương $(x;y)$ thoả mãn $xy - 2x - 3y = 11$.', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$(x;y) \in \{(4;19); (20;3)\}$', 'Ta có $xy - 2x - 3y = 11 \Leftrightarrow x(y - 2) - 3(y - 2) = 17 \Leftrightarrow (x - 3)(y - 2) = 17$.
Vì $17$ là số nguyên tố nên $(x - 3;y - 2) \in \{(1;17),(17;1),( - 1; - 17),( - 17; - 1)\}$, suy ra $(x;y) \in \{(4;19),(20;3),(2; - 15),( - 14;1)\}$.
Chỉ hai cặp đầu có cả hai số dương. Vậy $\left( \mathbf{x}\mathbf{;}\mathbf{y} \right)\mathbf{\in \{}\left( \mathbf{4}\mathbf{;}\mathbf{19} \right)\mathbf{,}\left( \mathbf{20}\mathbf{;}\mathbf{3} \right)\mathbf{\}}$.');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 21, 0.25);

end $de$;

-- Xem lại
select d.id, d.ten, d.khoi_lop, d.danh_muc, count(c.*) as so_cau, sum(c.he_so) as tong_diem
from public.de_thi d join public.de_thi_cau c on c.de_thi_id = d.id
where d.danh_muc = 'cuoi_ki_1' group by d.id order by d.khoi_lop, d.ten;
