-- =====================================================================
-- HỌC TOÁN MỖI NGÀY · Lớp 6 · Đề cương ôn tập giữa học kì I (2026-2027)
-- 110 câu: 19 trắc nghiệm, 6 đúng/sai, 85 tự luận · chia theo 11 chủ đề
--
-- File này CÓ ĐÁP ÁN: chỉ dán vào Supabase > SQL Editor > Run.
-- KHÔNG đưa file này lên GitHub.
-- Trước khi chạy: đưa 6 ảnh gk1-6-*.png vào thư mục hinh-de trên GitHub.
-- Chạy lại nhiều lần cũng không bị trùng câu.
--
-- NGÀY ĐĂNG: câu thứ nhất đăng ngày ở dòng "ngay_bat_dau", mỗi câu sau
-- lùi thêm 1 ngày. Muốn đổi thì sửa ngày ở dòng có chữ  <-- SỬA NGÀY
-- =====================================================================

do $$
declare
  ngay_bat_dau date := '2026-12-10';   -- <-- SỬA NGÀY (năm-tháng-ngày)
  p_id bigint;
  so_moi int := 0;
begin

  -- ================= TẬP HỢP =================

  -- Câu 1 (trac_nghiem)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Tập hợp' and de_bai = 'Tập hợp $M$ các số tự nhiên lớn hơn $2$ và không lớn hơn $12$ có thể viết là:') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Tập hợp', 1, 'Tập hợp $M$ các số tự nhiên lớn hơn $2$ và không lớn hơn $12$ có thể viết là:', 'trac_nghiem', '["$M = \\{ 2 < x \\leq 12\\}$", "$M = \\{ x \\in \\mathbb{N} \\mid 2 \\leq x \\leq 12\\}$", "$M = \\{ x \\in \\mathbb{N} \\mid 2 \\leq x < 12\\}$", "$M = \\{ x \\in \\mathbb{N} \\mid 2 < x \\leq 12\\}$"]'::jsonb, null, ngay_bat_dau + 0)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'D', 'Các số tự nhiên lớn hơn $2$ và không lớn hơn $12$ thỏa mãn $2 < x \leq 12$, nên $M = \{ x \in \mathbb{N} \mid 2 < x \leq 12\}$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 2 (trac_nghiem)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Tập hợp' and de_bai = 'Tập hợp $A = \{ x \in \mathbb{N} \mid 4 < x \leq 16\}$ có bao nhiêu phần tử?') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Tập hợp', 1, 'Tập hợp $A = \{ x \in \mathbb{N} \mid 4 < x \leq 16\}$ có bao nhiêu phần tử?', 'trac_nghiem', '["$12$", "$13$", "$14$", "$11$"]'::jsonb, null, ngay_bat_dau + 1)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'A', '$A = \{ 5;6;7;\ldots;16\}$ có $(16 - 5):1 + 1 = 12$ phần tử.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 3 (trac_nghiem)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Tập hợp' and de_bai = 'Cho tập hợp $N = \{ x \in \mathbb{N}:15 \leq x < 21,\ x\, \vdots \, 3\}$. Chọn khẳng định đúng.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Tập hợp', 1, 'Cho tập hợp $N = \{ x \in \mathbb{N}:15 \leq x < 21,\ x\, \vdots \, 3\}$. Chọn khẳng định đúng.', 'trac_nghiem', '["$N = \\{ 15;16;17;18;19;20\\}$", "$N = \\{ 15;18;21\\}$", "$N$ có $6$ phần tử", "$N$ có $2$ phần tử"]'::jsonb, null, ngay_bat_dau + 2)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'D', 'Các số tự nhiên từ $15$ đến $20$ chia hết cho $3$ là $15$ và $18$, nên $N = \{ 15;18\}$ có $2$ phần tử.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 4 (dung_sai)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Tập hợp' and de_bai = 'Cho tập hợp $C = \{ x \mid x\text{ là số tự nhiên, }x + 3 = 10\}$. Xét tính đúng sai của các câu sau:') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Tập hợp', 2, 'Cho tập hợp $C = \{ x \mid x\text{ là số tự nhiên, }x + 3 = 10\}$. Xét tính đúng sai của các câu sau:', 'dung_sai', '["Các phần tử của tập hợp $C$ là các số tự nhiên.", "$3 \\in C$.", "$7 \\in C$.", "Tổng tất cả các phần tử của tập hợp $C$ bằng $10$."]'::jsonb, null, ngay_bat_dau + 3)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'DSDS', '$x + 3 = 10 \Rightarrow x = 7$, nên $C = \{ 7\}$. a) Đúng. b) Sai vì $3 \notin C$. c) Đúng. d) Sai vì tổng các phần tử của $C$ là $7$.');
    so_moi := so_moi + 1;
  end if;

  -- ================= THỨ TỰ THỰC HIỆN PHÉP TÍNH =================

  -- Câu 5 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Thứ tự thực hiện phép tính' and de_bai = 'Thực hiện phép tính: $3 \cdot 5^{2} - 16:2^{2}$') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Thứ tự thực hiện phép tính', 1, 'Thực hiện phép tính: $3 \cdot 5^{2} - 16:2^{2}$', 'tu_luan', null, null, ngay_bat_dau + 4)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$71$', '$3 \cdot 5^{2} - 16:2^{2} = 3 \cdot 25 - 16:4 = 75 - 4 = 71$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 6 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Thứ tự thực hiện phép tính' and de_bai = 'Thực hiện phép tính: $2^{3} \cdot 17 - 2^{3} \cdot 14$') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Thứ tự thực hiện phép tính', 1, 'Thực hiện phép tính: $2^{3} \cdot 17 - 2^{3} \cdot 14$', 'tu_luan', null, null, ngay_bat_dau + 5)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$24$', '$2^{3} \cdot 17 - 2^{3} \cdot 14 = 2^{3} \cdot (17 - 14) = 8 \cdot 3 = 24$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 7 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Thứ tự thực hiện phép tính' and de_bai = 'Thực hiện phép tính: $20 - \left\lbrack 30 - (5 - 1)^{2} \right\rbrack$') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Thứ tự thực hiện phép tính', 1, 'Thực hiện phép tính: $20 - \left\lbrack 30 - (5 - 1)^{2} \right\rbrack$', 'tu_luan', null, null, ngay_bat_dau + 6)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$6$', '$20 - \left\lbrack 30 - (5 - 1)^{2} \right\rbrack = 20 - \left\lbrack 30 - 4^{2} \right\rbrack = 20 - (30 - 16) = 20 - 14 = 6$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 8 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Thứ tự thực hiện phép tính' and de_bai = 'Thực hiện phép tính: $8 \cdot 5^{2} - 189:3^{2}$') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Thứ tự thực hiện phép tính', 1, 'Thực hiện phép tính: $8 \cdot 5^{2} - 189:3^{2}$', 'tu_luan', null, null, ngay_bat_dau + 7)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$179$', '$8 \cdot 5^{2} - 189:3^{2} = 8 \cdot 25 - 189:9 = 200 - 21 = 179$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 9 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Thứ tự thực hiện phép tính' and de_bai = 'Thực hiện phép tính: $\left( 3^{15} \cdot 15 - 3^{15} \cdot 6 \right):3^{16}$') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Thứ tự thực hiện phép tính', 1, 'Thực hiện phép tính: $\left( 3^{15} \cdot 15 - 3^{15} \cdot 6 \right):3^{16}$', 'tu_luan', null, null, ngay_bat_dau + 8)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$3$', '$\left( 3^{15} \cdot 15 - 3^{15} \cdot 6 \right):3^{16} = 3^{15} \cdot (15 - 6):3^{16} = 3^{15} \cdot 3^{2}:3^{16} = 3^{17}:3^{16} = 3$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 10 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Thứ tự thực hiện phép tính' and de_bai = 'Thực hiện phép tính: $200:\left\lbrack 117 - (23 - 2 \cdot 3) \right\rbrack$') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Thứ tự thực hiện phép tính', 2, 'Thực hiện phép tính: $200:\left\lbrack 117 - (23 - 2 \cdot 3) \right\rbrack$', 'tu_luan', null, null, ngay_bat_dau + 9)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$2$', '$200:\left\lbrack 117 - (23 - 2 \cdot 3) \right\rbrack = 200:\left\lbrack 117 - (23 - 6) \right\rbrack = 200:(117 - 17) = 200:100 = 2$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 11 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Thứ tự thực hiện phép tính' and de_bai = 'Thực hiện phép tính: $2020 - \left\lbrack 45 - (6 - 1)^{2} \right\rbrack + 1992^{0}$') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Thứ tự thực hiện phép tính', 2, 'Thực hiện phép tính: $2020 - \left\lbrack 45 - (6 - 1)^{2} \right\rbrack + 1992^{0}$', 'tu_luan', null, null, ngay_bat_dau + 10)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$2001$', '$2020 - \left\lbrack 45 - (6 - 1)^{2} \right\rbrack + 1992^{0} = 2020 - (45 - 25) + 1 = 2020 - 20 + 1 = 2001$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 12 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Thứ tự thực hiện phép tính' and de_bai = 'Thực hiện phép tính: $480:\left\lbrack 75 + \left( 7^{2} - 8 \cdot 3 \right):5 \right\rbrack + 2021^{0}$') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Thứ tự thực hiện phép tính', 2, 'Thực hiện phép tính: $480:\left\lbrack 75 + \left( 7^{2} - 8 \cdot 3 \right):5 \right\rbrack + 2021^{0}$', 'tu_luan', null, null, ngay_bat_dau + 11)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$7$', '$480:\left\lbrack 75 + \left( 7^{2} - 8 \cdot 3 \right):5 \right\rbrack + 2021^{0} = 480:\left\lbrack 75 + (49 - 24):5 \right\rbrack + 1 = 480:(75 + 5) + 1 = 480:80 + 1 = 6 + 1 = 7$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 13 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Thứ tự thực hiện phép tính' and de_bai = 'Thực hiện phép tính: $2^{4} \cdot 5 - \left\lbrack 131 - (13 - 4)^{2} \right\rbrack$') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Thứ tự thực hiện phép tính', 2, 'Thực hiện phép tính: $2^{4} \cdot 5 - \left\lbrack 131 - (13 - 4)^{2} \right\rbrack$', 'tu_luan', null, null, ngay_bat_dau + 12)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$30$', '$2^{4} \cdot 5 - \left\lbrack 131 - (13 - 4)^{2} \right\rbrack = 16 \cdot 5 - \left( 131 - 9^{2} \right) = 80 - (131 - 81) = 80 - 50 = 30$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 14 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Thứ tự thực hiện phép tính' and de_bai = 'Thực hiện phép tính: $1212:\left\lbrack \left( 5^{7}:5^{5} \cdot 6 \right) - (20 - 13)^{2} \right\rbrack$') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Thứ tự thực hiện phép tính', 2, 'Thực hiện phép tính: $1212:\left\lbrack \left( 5^{7}:5^{5} \cdot 6 \right) - (20 - 13)^{2} \right\rbrack$', 'tu_luan', null, null, ngay_bat_dau + 13)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$12$', '$1212:\left\lbrack \left( 5^{7}:5^{5} \cdot 6 \right) - (20 - 13)^{2} \right\rbrack = 1212:\left( 5^{2} \cdot 6 - 7^{2} \right) = 1212:(150 - 49) = 1212:101 = 12$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 15 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Thứ tự thực hiện phép tính' and de_bai = 'Tính hợp lí (nếu có thể): $146 + 121 + 54 + 379$') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Thứ tự thực hiện phép tính', 1, 'Tính hợp lí (nếu có thể): $146 + 121 + 54 + 379$', 'tu_luan', null, null, ngay_bat_dau + 14)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$700$', '$146 + 121 + 54 + 379 = (146 + 54) + (121 + 379) = 200 + 500 = 700$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 16 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Thứ tự thực hiện phép tính' and de_bai = 'Tính hợp lí (nếu có thể): $372 + (182 + 628)$') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Thứ tự thực hiện phép tính', 1, 'Tính hợp lí (nếu có thể): $372 + (182 + 628)$', 'tu_luan', null, null, ngay_bat_dau + 15)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$1182$', '$372 + (182 + 628) = (372 + 628) + 182 = 1000 + 182 = 1182$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 17 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Thứ tự thực hiện phép tính' and de_bai = 'Tính hợp lí (nếu có thể): $20 \cdot 64 + 36 \cdot 20 + 19$') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Thứ tự thực hiện phép tính', 1, 'Tính hợp lí (nếu có thể): $20 \cdot 64 + 36 \cdot 20 + 19$', 'tu_luan', null, null, ngay_bat_dau + 16)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$2019$', '$20 \cdot 64 + 36 \cdot 20 + 19 = 20 \cdot (64 + 36) + 19 = 20 \cdot 100 + 19 = 2019$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 18 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Thứ tự thực hiện phép tính' and de_bai = 'Tính hợp lí (nếu có thể): $49 \cdot 19 + 49 \cdot 115 - 49 \cdot 34$') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Thứ tự thực hiện phép tính', 1, 'Tính hợp lí (nếu có thể): $49 \cdot 19 + 49 \cdot 115 - 49 \cdot 34$', 'tu_luan', null, null, ngay_bat_dau + 17)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$4900$', '$49 \cdot 19 + 49 \cdot 115 - 49 \cdot 34 = 49 \cdot (19 + 115 - 34) = 49 \cdot 100 = 4900$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 19 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Thứ tự thực hiện phép tính' and de_bai = 'Tính hợp lí (nếu có thể): $2020 \cdot 39 + 2020 \cdot 64 - 2020$') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Thứ tự thực hiện phép tính', 1, 'Tính hợp lí (nếu có thể): $2020 \cdot 39 + 2020 \cdot 64 - 2020$', 'tu_luan', null, null, ngay_bat_dau + 18)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$206\, 040$', '$2020 \cdot 39 + 2020 \cdot 64 - 2020 = 2020 \cdot (39 + 64 - 1) = 2020 \cdot 102 = 206\, 040$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 20 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Thứ tự thực hiện phép tính' and de_bai = 'Tính hợp lí (nếu có thể): $80 - \left( 4 \cdot 5^{2} - 3 \cdot 2^{3} \right)$') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Thứ tự thực hiện phép tính', 2, 'Tính hợp lí (nếu có thể): $80 - \left( 4 \cdot 5^{2} - 3 \cdot 2^{3} \right)$', 'tu_luan', null, null, ngay_bat_dau + 19)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$4$', '$80 - \left( 4 \cdot 5^{2} - 3 \cdot 2^{3} \right) = 80 - (4 \cdot 25 - 3 \cdot 8) = 80 - (100 - 24) = 80 - 76 = 4$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 21 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Thứ tự thực hiện phép tính' and de_bai = 'Tính hợp lí (nếu có thể): $15^{2} - 2 \cdot \left\lbrack 81 - (3 + 4)^{2} \right\rbrack$') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Thứ tự thực hiện phép tính', 2, 'Tính hợp lí (nếu có thể): $15^{2} - 2 \cdot \left\lbrack 81 - (3 + 4)^{2} \right\rbrack$', 'tu_luan', null, null, ngay_bat_dau + 20)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$161$', '$15^{2} - 2 \cdot \left\lbrack 81 - (3 + 4)^{2} \right\rbrack = 225 - 2 \cdot (81 - 49) = 225 - 2 \cdot 32 = 225 - 64 = 161$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 22 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Thứ tự thực hiện phép tính' and de_bai = 'Tính hợp lí (nếu có thể): $3^{6}:3^{5} + 2 \cdot 2^{3} + 2021^{0}$') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Thứ tự thực hiện phép tính', 2, 'Tính hợp lí (nếu có thể): $3^{6}:3^{5} + 2 \cdot 2^{3} + 2021^{0}$', 'tu_luan', null, null, ngay_bat_dau + 21)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$20$', '$3^{6}:3^{5} + 2 \cdot 2^{3} + 2021^{0} = 3 + 2^{4} + 1 = 3 + 16 + 1 = 20$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 23 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Thứ tự thực hiện phép tính' and de_bai = 'Tính hợp lí (nếu có thể): $5^{2} \cdot 3 - 100:4 + 2^{3} \cdot 5$') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Thứ tự thực hiện phép tính', 2, 'Tính hợp lí (nếu có thể): $5^{2} \cdot 3 - 100:4 + 2^{3} \cdot 5$', 'tu_luan', null, null, ngay_bat_dau + 22)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$90$', '$5^{2} \cdot 3 - 100:4 + 2^{3} \cdot 5 = 75 - 25 + 40 = 90$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 24 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Thứ tự thực hiện phép tính' and de_bai = 'Tính hợp lí (nếu có thể): $6^{2}:3 + 50 \cdot 2 - 3^{2} \cdot 6$') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Thứ tự thực hiện phép tính', 2, 'Tính hợp lí (nếu có thể): $6^{2}:3 + 50 \cdot 2 - 3^{2} \cdot 6$', 'tu_luan', null, null, ngay_bat_dau + 23)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$58$', '$6^{2}:3 + 50 \cdot 2 - 3^{2} \cdot 6 = 36:3 + 100 - 9 \cdot 6 = 12 + 100 - 54 = 58$.');
    so_moi := so_moi + 1;
  end if;

  -- ================= LŨY THỪA =================

  -- Câu 25 (dung_sai)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Lũy thừa' and de_bai = 'Một con robot được lập trình tăng tốc như sau: giây đầu tiên di chuyển được $2$ mét; mỗi giây tiếp theo, quãng đường gấp đôi giây trước. Xét tính đúng sai của các câu sau:') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Lũy thừa', 2, 'Một con robot được lập trình tăng tốc như sau: giây đầu tiên di chuyển được $2$ mét; mỗi giây tiếp theo, quãng đường gấp đôi giây trước. Xét tính đúng sai của các câu sau:', 'dung_sai', '["Trong giây thứ $2$, robot di chuyển được $4$ mét.", "Trong giây thứ $4$, robot di chuyển được $8$ mét.", "Trong giây thứ $6$, robot di chuyển được $120$ mét.", "Sau $7$ giây, tổng quãng đường robot di chuyển được là $254$ mét."]'::jsonb, null, ngay_bat_dau + 24)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'DSSD', 'Quãng đường robot đi được trong từng giây là: $2;\ 4;\ 8;\ 16;\ 32;\ 64;\ 128$ (mét). a) Đúng. b) Sai, giây thứ $4$ đi được $16$ m. c) Sai, giây thứ $6$ đi được $64$ m. d) Đúng: $2 + 4 + 8 + 16 + 32 + 64 + 128 = 254$ (m).');
    so_moi := so_moi + 1;
  end if;

  -- Câu 26 (dung_sai)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Lũy thừa' and de_bai = 'Một trung tâm dữ liệu có hệ thống lưu trữ hiện đại. Mỗi ổ cứng của hệ thống có thể lưu được $10^{9}$ byte dữ liệu. Trung tâm hiện có $50$ ổ cứng giống nhau. Xét tính đúng sai các mệnh đề sau:') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Lũy thừa', 2, 'Một trung tâm dữ liệu có hệ thống lưu trữ hiện đại. Mỗi ổ cứng của hệ thống có thể lưu được $10^{9}$ byte dữ liệu. Trung tâm hiện có $50$ ổ cứng giống nhau. Xét tính đúng sai các mệnh đề sau:', 'dung_sai', '["Dung lượng lưu trữ của $1$ ổ cứng là $1\\, 000\\, 000\\, 000$ byte.", "Tổng dung lượng của $50$ ổ cứng là $50\\, 000\\, 000\\, 000$ byte.", "Tổng dung lượng của $50$ ổ cứng có thể viết thành $5 \\cdot 10^{9}$ byte.", "Nếu mỗi tập tin chiếm đúng $10^{6}$ byte, thì tổng số tập tin tối đa có thể lưu trong toàn bộ hệ thống là $5 \\cdot 10^{4}$ tập tin."]'::jsonb, null, ngay_bat_dau + 25)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'DDSD', 'a) Đúng: $10^{9} = 1\, 000\, 000\, 000$ byte. b) Đúng: $50 \cdot 10^{9} = 50\, 000\, 000\, 000$ byte. c) Sai: $50 \cdot 10^{9} = 5 \cdot 10 \cdot 10^{9} = 5 \cdot 10^{10}$ byte. d) Đúng: $5 \cdot 10^{10}:10^{6} = 5 \cdot 10^{4}$ tập tin.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 27 (trac_nghiem)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Lũy thừa' and de_bai = 'Tìm số tự nhiên $n$ biết $3^{n} = 81$.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Lũy thừa', 1, 'Tìm số tự nhiên $n$ biết $3^{n} = 81$.', 'trac_nghiem', '["$n = 4$", "$n = 2$", "$n = 8$", "$n = 5$"]'::jsonb, null, ngay_bat_dau + 26)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'A', '$3^{n} = 81 = 3^{4} \Rightarrow n = 4$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 28 (trac_nghiem)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Lũy thừa' and de_bai = 'Cho $A = 3 + 3^{2} + 3^{3} + \ldots + 3^{100}$. Số tự nhiên $n$ thỏa mãn $2 \cdot A + 3 = 3^{n}$ là') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Lũy thừa', 3, 'Cho $A = 3 + 3^{2} + 3^{3} + \ldots + 3^{100}$. Số tự nhiên $n$ thỏa mãn $2 \cdot A + 3 = 3^{n}$ là', 'trac_nghiem', '["$n = 99$", "$n = 100$", "$n = 101$", "$n = 102$"]'::jsonb, null, ngay_bat_dau + 27)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'C', '$3A = 3^{2} + 3^{3} + \ldots + 3^{101}$. $3A - A = 3^{101} - 3 \Rightarrow 2A + 3 = 3^{101}$. Vậy $n = 101$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 29 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Lũy thừa' and de_bai = 'Cho $A = 2 + 2^{2} + 2^{3} + \cdots + 2^{60}$. Thu gọn $A$.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Lũy thừa', 3, 'Cho $A = 2 + 2^{2} + 2^{3} + \cdots + 2^{60}$. Thu gọn $A$.', 'tu_luan', null, null, ngay_bat_dau + 28)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$A = 2^{61} - 2$', '$A = 2 + 2^{2} + 2^{3} + \cdots + 2^{60}$.
$2A = 2^{2} + 2^{3} + \cdots + 2^{60} + 2^{61}$.
$2A - A = 2^{61} - 2 \Rightarrow A = 2^{61} - 2$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 30 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Lũy thừa' and de_bai = 'Cho $A = 2 + 2^{2} + 2^{3} + \cdots + 2^{60}$. Chứng minh rằng $A$ chia hết cho $3$, $5$, $7$.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Lũy thừa', 3, 'Cho $A = 2 + 2^{2} + 2^{3} + \cdots + 2^{60}$. Chứng minh rằng $A$ chia hết cho $3$, $5$, $7$.', 'tu_luan', null, null, ngay_bat_dau + 29)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Chứng minh $A$ chia hết cho $3$, $5$, $7$', 'Chứng minh $A\, \vdots \, 3$: $A$ có $60$ số hạng, nhóm $2$ số hạng liên tiếp thành $30$ nhóm:
$A = \left( 2 + 2^{2} \right) + \left( 2^{3} + 2^{4} \right) + \cdots + \left( 2^{59} + 2^{60} \right) = 2(1 + 2) + 2^{3}(1 + 2) + \cdots + 2^{59}(1 + 2)$
$= 3 \cdot \left( 2 + 2^{3} + \cdots + 2^{59} \right)\, \vdots \, 3$.
Chứng minh $A\, \vdots \, 7$: nhóm $3$ số hạng liên tiếp thành $20$ nhóm:
$A = \left( 2 + 2^{2} + 2^{3} \right) + \cdots + \left( 2^{58} + 2^{59} + 2^{60} \right) = 2(1 + 2 + 4) + \cdots + 2^{58}(1 + 2 + 4)$
$= 7 \cdot \left( 2 + 2^{4} + \cdots + 2^{58} \right)\, \vdots \, 7$.
Chứng minh $A\, \vdots \, 5$: nhóm $4$ số hạng liên tiếp thành $15$ nhóm:
$A = \left( 2 + 2^{2} + 2^{3} + 2^{4} \right) + \cdots + \left( 2^{57} + 2^{58} + 2^{59} + 2^{60} \right) = 2(1 + 2 + 4 + 8) + \cdots + 2^{57}(1 + 2 + 4 + 8)$
$= 15 \cdot \left( 2 + 2^{5} + \cdots + 2^{57} \right)\, \vdots \, 5$ (vì $15\, \vdots \, 5$).');
    so_moi := so_moi + 1;
  end if;

  -- ================= TÌM SỐ TỰ NHIÊN X =================

  -- Câu 31 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Tìm số tự nhiên x' and de_bai = 'Tìm số tự nhiên $x$, biết: $70 - 5 \cdot (x - 3) = 45$') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Tìm số tự nhiên x', 1, 'Tìm số tự nhiên $x$, biết: $70 - 5 \cdot (x - 3) = 45$', 'tu_luan', null, null, ngay_bat_dau + 30)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$x = 8$', '$70 - 5 \cdot (x - 3) = 45 \Rightarrow 5 \cdot (x - 3) = 25 \Rightarrow x - 3 = 5 \Rightarrow x = 8$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 32 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Tìm số tự nhiên x' and de_bai = 'Tìm số tự nhiên $x$, biết: $10 + 2x = 4^{5}:4^{3}$') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Tìm số tự nhiên x', 1, 'Tìm số tự nhiên $x$, biết: $10 + 2x = 4^{5}:4^{3}$', 'tu_luan', null, null, ngay_bat_dau + 31)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$x = 3$', '$10 + 2x = 4^{5}:4^{3} = 4^{2} = 16 \Rightarrow 2x = 6 \Rightarrow x = 3$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 33 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Tìm số tự nhiên x' and de_bai = 'Tìm số tự nhiên $x$, biết: $2020 - (33 + x) = 1986$') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Tìm số tự nhiên x', 1, 'Tìm số tự nhiên $x$, biết: $2020 - (33 + x) = 1986$', 'tu_luan', null, null, ngay_bat_dau + 32)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$x = 1$', '$2020 - (33 + x) = 1986 \Rightarrow 33 + x = 34 \Rightarrow x = 1$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 34 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Tìm số tự nhiên x' and de_bai = 'Tìm số tự nhiên $x$, biết: $10 - 18:x = 2020^{0}$') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Tìm số tự nhiên x', 1, 'Tìm số tự nhiên $x$, biết: $10 - 18:x = 2020^{0}$', 'tu_luan', null, null, ngay_bat_dau + 33)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$x = 2$', '$10 - 18:x = 2020^{0} = 1 \Rightarrow 18:x = 9 \Rightarrow x = 2$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 35 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Tìm số tự nhiên x' and de_bai = 'Tìm số tự nhiên $x$, biết: $100 - (4x + 8) = 4^{3}$') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Tìm số tự nhiên x', 1, 'Tìm số tự nhiên $x$, biết: $100 - (4x + 8) = 4^{3}$', 'tu_luan', null, null, ngay_bat_dau + 34)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$x = 7$', '$100 - (4x + 8) = 4^{3} = 64 \Rightarrow 4x + 8 = 36 \Rightarrow 4x = 28 \Rightarrow x = 7$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 36 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Tìm số tự nhiên x' and de_bai = 'Tìm số tự nhiên $x$, biết: $3^{x + 1} = 27$') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Tìm số tự nhiên x', 1, 'Tìm số tự nhiên $x$, biết: $3^{x + 1} = 27$', 'tu_luan', null, null, ngay_bat_dau + 35)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$x = 2$', '$3^{x + 1} = 27 = 3^{3} \Rightarrow x + 1 = 3 \Rightarrow x = 2$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 37 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Tìm số tự nhiên x' and de_bai = 'Tìm số tự nhiên $x$, biết: $(x - 3)^{3} = 64$') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Tìm số tự nhiên x', 2, 'Tìm số tự nhiên $x$, biết: $(x - 3)^{3} = 64$', 'tu_luan', null, null, ngay_bat_dau + 36)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$x = 7$', '$(x - 3)^{3} = 64 = 4^{3} \Rightarrow x - 3 = 4 \Rightarrow x = 7$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 38 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Tìm số tự nhiên x' and de_bai = 'Tìm số tự nhiên $x$, biết: $3(2x + 1)^{2} = 147$') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Tìm số tự nhiên x', 2, 'Tìm số tự nhiên $x$, biết: $3(2x + 1)^{2} = 147$', 'tu_luan', null, null, ngay_bat_dau + 37)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$x = 3$', '$3(2x + 1)^{2} = 147 \Rightarrow (2x + 1)^{2} = 49 = 7^{2} \Rightarrow 2x + 1 = 7 \Rightarrow x = 3$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 39 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Tìm số tự nhiên x' and de_bai = 'Tìm số tự nhiên $x$, biết: $(x - 5)(2x - 3)^{2} = 0$') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Tìm số tự nhiên x', 2, 'Tìm số tự nhiên $x$, biết: $(x - 5)(2x - 3)^{2} = 0$', 'tu_luan', null, null, ngay_bat_dau + 38)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$x = 5$', '$(x - 5)(2x - 3)^{2} = 0 \Rightarrow x - 5 = 0$ hoặc $2x - 3 = 0$.
- $x - 5 = 0 \Rightarrow x = 5$.
- $2x - 3 = 0 \Rightarrow 2x = 3$, không có số tự nhiên $x$ thỏa mãn.
Vậy $x = 5$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 40 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Tìm số tự nhiên x' and de_bai = 'Tìm số tự nhiên $x$, biết: $2(3x - 15)(5 - x) = 0$') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Tìm số tự nhiên x', 2, 'Tìm số tự nhiên $x$, biết: $2(3x - 15)(5 - x) = 0$', 'tu_luan', null, null, ngay_bat_dau + 39)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$x = 5$', '$2(3x - 15)(5 - x) = 0 \Rightarrow 3x - 15 = 0$ hoặc $5 - x = 0 \Rightarrow x = 5$. Vậy $x = 5$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 41 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Tìm số tự nhiên x' and de_bai = 'Tìm số tự nhiên $x$, biết: $9^{x - 1} = 9$') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Tìm số tự nhiên x', 2, 'Tìm số tự nhiên $x$, biết: $9^{x - 1} = 9$', 'tu_luan', null, null, ngay_bat_dau + 40)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$x = 2$', '$9^{x - 1} = 9 = 9^{1} \Rightarrow x - 1 = 1 \Rightarrow x = 2$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 42 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Tìm số tự nhiên x' and de_bai = 'Tìm số tự nhiên $x$, biết: $(7 - x)^{3} = 64$') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Tìm số tự nhiên x', 2, 'Tìm số tự nhiên $x$, biết: $(7 - x)^{3} = 64$', 'tu_luan', null, null, ngay_bat_dau + 41)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$x = 3$', '$(7 - x)^{3} = 64 = 4^{3} \Rightarrow 7 - x = 4 \Rightarrow x = 3$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 43 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Tìm số tự nhiên x' and de_bai = 'Tìm số tự nhiên $x$, biết: $20 - 2(x - 1)^{2} = 2$') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Tìm số tự nhiên x', 2, 'Tìm số tự nhiên $x$, biết: $20 - 2(x - 1)^{2} = 2$', 'tu_luan', null, null, ngay_bat_dau + 42)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$x = 4$', '$20 - 2(x - 1)^{2} = 2 \Rightarrow 2(x - 1)^{2} = 18 \Rightarrow (x - 1)^{2} = 9 = 3^{2} \Rightarrow x - 1 = 3 \Rightarrow x = 4$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 44 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Tìm số tự nhiên x' and de_bai = 'Tìm số tự nhiên $x$, biết: $15 + (x + 2)^{2}:3 = 18$') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Tìm số tự nhiên x', 2, 'Tìm số tự nhiên $x$, biết: $15 + (x + 2)^{2}:3 = 18$', 'tu_luan', null, null, ngay_bat_dau + 43)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$x = 1$', '$15 + (x + 2)^{2}:3 = 18 \Rightarrow (x + 2)^{2}:3 = 3 \Rightarrow (x + 2)^{2} = 9 = 3^{2} \Rightarrow x + 2 = 3 \Rightarrow x = 1$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 45 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Tìm số tự nhiên x' and de_bai = 'Tìm số tự nhiên $x$, biết: $3 \cdot 5^{2} + 7 \cdot x^{5} = 299$') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Tìm số tự nhiên x', 2, 'Tìm số tự nhiên $x$, biết: $3 \cdot 5^{2} + 7 \cdot x^{5} = 299$', 'tu_luan', null, null, ngay_bat_dau + 44)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$x = 2$', '$3 \cdot 5^{2} + 7 \cdot x^{5} = 299 \Rightarrow 75 + 7 \cdot x^{5} = 299 \Rightarrow 7 \cdot x^{5} = 224 \Rightarrow x^{5} = 32 = 2^{5} \Rightarrow x = 2$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 46 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Tìm số tự nhiên x' and de_bai = 'Tìm số tự nhiên $x$, biết: $5^{x} + 5^{x + 1} + 5^{x + 2} = 31$') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Tìm số tự nhiên x', 2, 'Tìm số tự nhiên $x$, biết: $5^{x} + 5^{x + 1} + 5^{x + 2} = 31$', 'tu_luan', null, null, ngay_bat_dau + 45)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$x = 0$', '$5^{x} + 5^{x + 1} + 5^{x + 2} = 31 \Rightarrow 5^{x} \cdot (1 + 5 + 25) = 31 \Rightarrow 5^{x} \cdot 31 = 31 \Rightarrow 5^{x} = 1 = 5^{0} \Rightarrow x = 0$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 47 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Tìm số tự nhiên x' and de_bai = 'Tìm số tự nhiên $x$, biết: $3^{2x - 1} = 27$') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Tìm số tự nhiên x', 2, 'Tìm số tự nhiên $x$, biết: $3^{2x - 1} = 27$', 'tu_luan', null, null, ngay_bat_dau + 46)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$x = 2$', '$3^{2x - 1} = 27 = 3^{3} \Rightarrow 2x - 1 = 3 \Rightarrow 2x = 4 \Rightarrow x = 2$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 48 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Tìm số tự nhiên x' and de_bai = 'Tìm số tự nhiên $x$, biết: $(2x - 3)^{2} = 25$') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Tìm số tự nhiên x', 2, 'Tìm số tự nhiên $x$, biết: $(2x - 3)^{2} = 25$', 'tu_luan', null, null, ngay_bat_dau + 47)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$x = 4$', '$(2x - 3)^{2} = 25 = 5^{2} \Rightarrow 2x - 3 = 5 \Rightarrow 2x = 8 \Rightarrow x = 4$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 49 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Tìm số tự nhiên x' and de_bai = 'Tìm số tự nhiên $x$, biết: $35 - (x - 2)^{2}:3 = 32$') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Tìm số tự nhiên x', 2, 'Tìm số tự nhiên $x$, biết: $35 - (x - 2)^{2}:3 = 32$', 'tu_luan', null, null, ngay_bat_dau + 48)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$x = 5$', '$35 - (x - 2)^{2}:3 = 32 \Rightarrow (x - 2)^{2}:3 = 3 \Rightarrow (x - 2)^{2} = 9 = 3^{2} \Rightarrow x - 2 = 3 \Rightarrow x = 5$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 50 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Tìm số tự nhiên x' and de_bai = 'Tìm số tự nhiên $x$, biết: $37 - 5x^{2} = 17 \cdot 2025^{0}$') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Tìm số tự nhiên x', 2, 'Tìm số tự nhiên $x$, biết: $37 - 5x^{2} = 17 \cdot 2025^{0}$', 'tu_luan', null, null, ngay_bat_dau + 49)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$x = 2$', '$37 - 5x^{2} = 17 \cdot 2025^{0} = 17 \Rightarrow 5x^{2} = 20 \Rightarrow x^{2} = 4 = 2^{2} \Rightarrow x = 2$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 51 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Tìm số tự nhiên x' and de_bai = 'Tìm số tự nhiên $x$, biết: $(x + 4)\left( x^{3} - 27 \right) = 0$') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Tìm số tự nhiên x', 2, 'Tìm số tự nhiên $x$, biết: $(x + 4)\left( x^{3} - 27 \right) = 0$', 'tu_luan', null, null, ngay_bat_dau + 50)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$x = 3$', '$(x + 4)\left( x^{3} - 27 \right) = 0$. Vì $x + 4 \geq 4 > 0$ nên $x^{3} - 27 = 0 \Rightarrow x^{3} = 27 = 3^{3} \Rightarrow x = 3$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 52 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Tìm số tự nhiên x' and de_bai = 'Tìm số tự nhiên $x$, biết: $\left( 3x - 2^{4} \right) \cdot 7^{3} = 2 \cdot 7^{4}$') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Tìm số tự nhiên x', 2, 'Tìm số tự nhiên $x$, biết: $\left( 3x - 2^{4} \right) \cdot 7^{3} = 2 \cdot 7^{4}$', 'tu_luan', null, null, ngay_bat_dau + 51)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$x = 10$', '$\left( 3x - 2^{4} \right) \cdot 7^{3} = 2 \cdot 7^{4} \Rightarrow 3x - 16 = 2 \cdot 7 = 14 \Rightarrow 3x = 30 \Rightarrow x = 10$.');
    so_moi := so_moi + 1;
  end if;

  -- ================= TOÁN THỰC TẾ =================

  -- Câu 53 (trac_nghiem)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Toán thực tế' and de_bai = 'Một tàu hỏa cần chở $1200$ khách. Biết rằng mỗi toa có $12$ khoang, mỗi khoang có $8$ chỗ ngồi. Hỏi tàu hỏa cần ít nhất bao nhiêu toa để chở hết số khách tham quan?') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Toán thực tế', 2, 'Một tàu hỏa cần chở $1200$ khách. Biết rằng mỗi toa có $12$ khoang, mỗi khoang có $8$ chỗ ngồi. Hỏi tàu hỏa cần ít nhất bao nhiêu toa để chở hết số khách tham quan?', 'trac_nghiem', '["$13$", "$15$", "$12$", "$14$"]'::jsonb, null, ngay_bat_dau + 52)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'A', 'Mỗi toa chở được $12 \cdot 8 = 96$ khách. Ta có $1200 = 96 \cdot 12 + 48$, nên $12$ toa chưa đủ, cần thêm $1$ toa cho $48$ khách còn lại. Vậy cần ít nhất $13$ toa.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 54 (dung_sai)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Toán thực tế' and de_bai = 'Một chuyến GrabBike ở thành phố A tính như sau:
- Phí mở ứng dụng: $12\, 000$ đ (đã bao gồm $2$ km đầu tiên).
- Mỗi km từ km thứ $3$ trở đi là $4\, 000$ đ/km.
- Chiết khấu bác xe ôm trả cho Grab: $20\%$.
Xét tính đúng sai các câu sau:') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Toán thực tế', 2, 'Một chuyến GrabBike ở thành phố A tính như sau:
- Phí mở ứng dụng: $12\, 000$ đ (đã bao gồm $2$ km đầu tiên).
- Mỗi km từ km thứ $3$ trở đi là $4\, 000$ đ/km.
- Chiết khấu bác xe ôm trả cho Grab: $20\%$.
Xét tính đúng sai các câu sau:', 'dung_sai', '["Nếu em đặt chuyến xe đi $3$ km thì em phải trả $12\\, 000$ đ.", "Nếu em đặt chuyến xe đi $7$ km thì em phải trả: $12\\, 000 + (7 - 2) \\cdot 4\\, 000 = 32\\, 000$ (đồng).", "Khi nhận được $32\\, 000$ đồng từ khách thì thu nhập của bác tài chạy chuyến đó là: $32\\, 000 - 32\\, 000 \\cdot 20\\% = 25\\, 600$ đ.", "Nếu em đặt chuyến xe $10$ km thì em cần phải trả $40\\, 000$ đ."]'::jsonb, null, ngay_bat_dau + 53)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'SDDS', 'a) Sai: đi $3$ km phải trả $12\, 000 + (3 - 2) \cdot 4\, 000 = 16\, 000$ (đ). b) Đúng. c) Đúng: bác tài trả cho Grab $32\, 000 \cdot 20\% = 6\, 400$ đ, thu nhập là $32\, 000 - 6\, 400 = 25\, 600$ (đ). d) Sai: đi $10$ km phải trả $12\, 000 + (10 - 2) \cdot 4\, 000 = 44\, 000$ (đ).');
    so_moi := so_moi + 1;
  end if;

  -- Câu 55 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Toán thực tế' and de_bai = 'Lớp 6A tổ chức tham quan trải nghiệm ngoại khóa, toàn bộ chi phí được chia đều cho $40$ học sinh. Đến ngày lên đường, có $5$ bạn bị ốm không tham gia nên mỗi bạn còn lại đóng thêm $50\, 000$ đồng so với dự kiến ban đầu. Hỏi tổng chi phí cho chuyến đi là bao nhiêu?') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Toán thực tế', 2, 'Lớp 6A tổ chức tham quan trải nghiệm ngoại khóa, toàn bộ chi phí được chia đều cho $40$ học sinh. Đến ngày lên đường, có $5$ bạn bị ốm không tham gia nên mỗi bạn còn lại đóng thêm $50\, 000$ đồng so với dự kiến ban đầu. Hỏi tổng chi phí cho chuyến đi là bao nhiêu?', 'tu_luan', null, null, ngay_bat_dau + 54)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$14\, 000\, 000$ đồng', 'Số học sinh tham gia chuyến đi là $40 - 5 = 35$ (học sinh).
Số tiền $35$ bạn đóng thêm chính bằng số tiền $5$ bạn bị ốm lẽ ra phải đóng: $35 \cdot 50\, 000 = 1\, 750\, 000$ (đồng).
Số tiền mỗi bạn phải đóng theo dự kiến ban đầu: $1\, 750\, 000:5 = 350\, 000$ (đồng).
Tổng chi phí cho chuyến đi: $40 \cdot 350\, 000 = 14\, 000\, 000$ (đồng).');
    so_moi := so_moi + 1;
  end if;

  -- Câu 56 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Toán thực tế' and de_bai = 'Con bão Yagi đã gây thiệt hại nặng nề cho đất nước ta cả về người và của. Với tinh thần tương thân tương ái, một doanh nghiệp nhỏ ở Hà Nội đã tổ chức gói bánh chưng để hỗ trợ người dân đang bị ngập lụt. Họ đã chi $6\, 146\, 000$ đồng mua $60$ kg gạo nếp, $25$ kg thịt lợn, $12$ kg đậu xanh và $2$ kg muối. Biết rằng giá tiền $1$ kg thịt lợn là $150\, 000$ đồng, $1$ kg đậu xanh là $45\, 000$ đồng, $1$ kg muối là $28\, 000$ đồng. Tính giá tiền $1$ kg gạo nếp họ đã mua.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Toán thực tế', 2, 'Con bão Yagi đã gây thiệt hại nặng nề cho đất nước ta cả về người và của. Với tinh thần tương thân tương ái, một doanh nghiệp nhỏ ở Hà Nội đã tổ chức gói bánh chưng để hỗ trợ người dân đang bị ngập lụt. Họ đã chi $6\, 146\, 000$ đồng mua $60$ kg gạo nếp, $25$ kg thịt lợn, $12$ kg đậu xanh và $2$ kg muối. Biết rằng giá tiền $1$ kg thịt lợn là $150\, 000$ đồng, $1$ kg đậu xanh là $45\, 000$ đồng, $1$ kg muối là $28\, 000$ đồng. Tính giá tiền $1$ kg gạo nếp họ đã mua.', 'tu_luan', null, null, ngay_bat_dau + 55)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$30\, 000$ đồng', 'Số tiền mua thịt lợn: $25 \cdot 150\, 000 = 3\, 750\, 000$ (đồng).
Số tiền mua đậu xanh: $12 \cdot 45\, 000 = 540\, 000$ (đồng).
Số tiền mua muối: $2 \cdot 28\, 000 = 56\, 000$ (đồng).
Số tiền mua gạo nếp: $6\, 146\, 000 - (3\, 750\, 000 + 540\, 000 + 56\, 000) = 6\, 146\, 000 - 4\, 346\, 000 = 1\, 800\, 000$ (đồng).
Giá tiền $1$ kg gạo nếp: $1\, 800\, 000:60 = 30\, 000$ (đồng).');
    so_moi := so_moi + 1;
  end if;

  -- ================= DẤU HIỆU CHIA HẾT =================

  -- Câu 57 (dung_sai)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Dấu hiệu chia hết' and de_bai = 'Biết $A = 5 \cdot 13 + 2$. Xét tính đúng sai các câu sau:') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Dấu hiệu chia hết', 1, 'Biết $A = 5 \cdot 13 + 2$. Xét tính đúng sai các câu sau:', 'dung_sai', '["$A$ chia hết cho $5$.", "$A$ không chia hết cho $5$.", "$A$ chia cho $5$ được số dư là $2$.", "$A$ chia cho $13$ được số dư là $2$."]'::jsonb, null, ngay_bat_dau + 56)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'SDDD', '$A = 5 \cdot 13 + 2 = 67$. a) Sai: $67$ có chữ số tận cùng là $7$ nên không chia hết cho $5$. b) Đúng. c) Đúng: $67 = 5 \cdot 13 + 2$. d) Đúng: $67 = 13 \cdot 5 + 2$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 58 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Dấu hiệu chia hết' and de_bai = 'Tìm các chữ số $x$ và $y$ biết: $\overline{17x2y}$ chia hết cho $2$, $5$, $3$') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Dấu hiệu chia hết', 2, 'Tìm các chữ số $x$ và $y$ biết: $\overline{17x2y}$ chia hết cho $2$, $5$, $3$', 'tu_luan', null, null, ngay_bat_dau + 57)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$17\, 220; 17\, 520; 17\, 820$', '$\overline{17x2y}$ chia hết cho $2$ và $5$ nên $y = 0$.
$\overline{17x20}\, \vdots \, 3 \Rightarrow (1 + 7 + x + 2 + 0)\, \vdots \, 3 \Rightarrow (10 + x)\, \vdots \, 3 \Rightarrow x \in \{ 2;5;8\}$.
Các số cần tìm: $17\, 220$; $17\, 520$; $17\, 820$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 59 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Dấu hiệu chia hết' and de_bai = 'Tìm các chữ số $x$ và $y$ biết: $\overline{234xy}$ chia hết cho $2$, $5$, $9$') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Dấu hiệu chia hết', 2, 'Tìm các chữ số $x$ và $y$ biết: $\overline{234xy}$ chia hết cho $2$, $5$, $9$', 'tu_luan', null, null, ngay_bat_dau + 58)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$23\, 400; 23\, 490$', '$\overline{234xy}$ chia hết cho $2$ và $5$ nên $y = 0$.
$\overline{234x0}\, \vdots \, 9 \Rightarrow (2 + 3 + 4 + x + 0)\, \vdots \, 9 \Rightarrow (9 + x)\, \vdots \, 9 \Rightarrow x \in \{ 0;9\}$.
Các số cần tìm: $23\, 400$; $23\, 490$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 60 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Dấu hiệu chia hết' and de_bai = 'Tìm các chữ số $x$ và $y$ biết: $\overline{4x6y}$ chia hết cho $2$, $5$ và chia cho $3$ dư $1$') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Dấu hiệu chia hết', 2, 'Tìm các chữ số $x$ và $y$ biết: $\overline{4x6y}$ chia hết cho $2$, $5$ và chia cho $3$ dư $1$', 'tu_luan', null, null, ngay_bat_dau + 59)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$4060; 4360; 4660; 4960$', '$\overline{4x6y}$ chia hết cho $2$ và $5$ nên $y = 0$.
$\overline{4x60}$ chia cho $3$ dư $1$ nên $(4 + x + 6 + 0) = (10 + x)$ chia cho $3$ dư $1$. Mà $10$ chia cho $3$ dư $1$ nên $x\, \vdots \, 3 \Rightarrow x \in \{ 0;3;6;9\}$.
Các số cần tìm: $4060$; $4360$; $4660$; $4960$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 61 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Dấu hiệu chia hết' and de_bai = 'Tìm các chữ số $x$ và $y$ biết: $\overline{57x2y}$ chia hết cho $5$ và $9$ nhưng không chia hết cho $2$') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Dấu hiệu chia hết', 2, 'Tìm các chữ số $x$ và $y$ biết: $\overline{57x2y}$ chia hết cho $5$ và $9$ nhưng không chia hết cho $2$', 'tu_luan', null, null, ngay_bat_dau + 60)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$57\, 825$', '$\overline{57x2y}$ chia hết cho $5$ nhưng không chia hết cho $2$ nên $y = 5$.
$\overline{57x25}\, \vdots \, 9 \Rightarrow (5 + 7 + x + 2 + 5)\, \vdots \, 9 \Rightarrow (19 + x)\, \vdots \, 9 \Rightarrow x = 8$.
Số cần tìm: $57\, 825$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 62 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Dấu hiệu chia hết' and de_bai = 'Tổng $10^{15} + 8$ có chia hết cho $9$ và $2$ không?') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Dấu hiệu chia hết', 2, 'Tổng $10^{15} + 8$ có chia hết cho $9$ và $2$ không?', 'tu_luan', null, null, ngay_bat_dau + 61)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Có, chia hết cho cả $9$ và $2$', '$10^{15} + 8 = 1\underset{14\text{ chữ số }0}{\underbrace{00\ldots 0}}8$ có tổng các chữ số là $1 + 8 = 9$ nên chia hết cho $9$; chữ số tận cùng là $8$ nên chia hết cho $2$.
Vậy $10^{15} + 8$ chia hết cho cả $9$ và $2$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 63 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Dấu hiệu chia hết' and de_bai = 'Tổng $10^{2010} + 8$ có chia hết cho $9$ không?') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Dấu hiệu chia hết', 2, 'Tổng $10^{2010} + 8$ có chia hết cho $9$ không?', 'tu_luan', null, null, ngay_bat_dau + 62)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Có, chia hết cho $9$', '$10^{2010} + 8 = 1\underset{2009\text{ chữ số }0}{\underbrace{00\ldots 0}}8$ có tổng các chữ số là $9$ nên chia hết cho $9$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 64 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Dấu hiệu chia hết' and de_bai = 'Tổng $10^{2010} + 14$ có chia hết cho $3$ và $2$ không?') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Dấu hiệu chia hết', 2, 'Tổng $10^{2010} + 14$ có chia hết cho $3$ và $2$ không?', 'tu_luan', null, null, ngay_bat_dau + 63)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Có, chia hết cho cả $3$ và $2$', '$10^{2010} + 14 = 1\underset{2008\text{ chữ số }0}{\underbrace{00\ldots 0}}14$ có tổng các chữ số là $1 + 1 + 4 = 6$ nên chia hết cho $3$; chữ số tận cùng là $4$ nên chia hết cho $2$.
Vậy $10^{2010} + 14$ chia hết cho cả $3$ và $2$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 65 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Dấu hiệu chia hết' and de_bai = 'Hiệu $10^{2010} - 4$ có chia hết cho $3$ không?') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Dấu hiệu chia hết', 2, 'Hiệu $10^{2010} - 4$ có chia hết cho $3$ không?', 'tu_luan', null, null, ngay_bat_dau + 64)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Có, chia hết cho $3$', '$10^{2010} - 4 = \underset{2009\text{ chữ số }9}{\underbrace{99\ldots 9}}6$ có tổng các chữ số là $9 \cdot 2009 + 6$, chia hết cho $3$.
Vậy $10^{2010} - 4$ chia hết cho $3$.');
    so_moi := so_moi + 1;
  end if;

  -- ================= TÍNH CHẤT CHIA HẾT =================

  -- Câu 66 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Tính chất chia hết' and de_bai = 'Với hai số tự nhiên $a$ và $b$. Chứng minh rằng: $ab(a + b)\, \vdots \, 2$') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Tính chất chia hết', 3, 'Với hai số tự nhiên $a$ và $b$. Chứng minh rằng: $ab(a + b)\, \vdots \, 2$', 'tu_luan', null, null, ngay_bat_dau + 65)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Chứng minh $ab(a + b)\, \vdots \, 2$', '- Nếu $a$ hoặc $b$ là số chẵn thì $ab\, \vdots \, 2 \Rightarrow ab(a + b)\, \vdots \, 2$.
- Nếu $a$ và $b$ đều lẻ thì $a + b$ chẵn $\Rightarrow ab(a + b)\, \vdots \, 2$.
Vậy $ab(a + b)\, \vdots \, 2$ với mọi số tự nhiên $a$, $b$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 67 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Tính chất chia hết' and de_bai = 'Với hai số tự nhiên $a$ và $b$. Chứng minh rằng: $\overline{ab} + \overline{ba}\, \vdots \, 11$') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Tính chất chia hết', 3, 'Với hai số tự nhiên $a$ và $b$. Chứng minh rằng: $\overline{ab} + \overline{ba}\, \vdots \, 11$', 'tu_luan', null, null, ngay_bat_dau + 66)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Chứng minh $\overline{ab} + \overline{ba}\, \vdots \, 11$', '$\overline{ab} + \overline{ba} = (10a + b) + (10b + a) = 11a + 11b = 11(a + b)\, \vdots \, 11$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 68 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Tính chất chia hết' and de_bai = 'Với hai số tự nhiên $a$ và $b$. Chứng minh rằng: $\overline{aaa}\, \vdots \, 37$') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Tính chất chia hết', 3, 'Với hai số tự nhiên $a$ và $b$. Chứng minh rằng: $\overline{aaa}\, \vdots \, 37$', 'tu_luan', null, null, ngay_bat_dau + 67)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Chứng minh $\overline{aaa}\, \vdots \, 37$', '$\overline{aaa} = 100a + 10a + a = 111a = 3 \cdot 37 \cdot a\, \vdots \, 37$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 69 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Tính chất chia hết' and de_bai = 'Với hai số tự nhiên $a$ và $b$. Chứng minh rằng: $\overline{aaabbb}\, \vdots \, 37$') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Tính chất chia hết', 3, 'Với hai số tự nhiên $a$ và $b$. Chứng minh rằng: $\overline{aaabbb}\, \vdots \, 37$', 'tu_luan', null, null, ngay_bat_dau + 68)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Chứng minh $\overline{aaabbb}\, \vdots \, 37$', '$\overline{aaabbb} = \overline{aaa} \cdot 1000 + \overline{bbb} = 111a \cdot 1000 + 111b = 111 \cdot (1000a + b) = 3 \cdot 37 \cdot (1000a + b)\, \vdots \, 37$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 70 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Tính chất chia hết' and de_bai = 'Chứng minh rằng nếu $2x + 3y$ chia hết cho $17$ thì $9x + 5y$ chia hết cho $17$.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Tính chất chia hết', 3, 'Chứng minh rằng nếu $2x + 3y$ chia hết cho $17$ thì $9x + 5y$ chia hết cho $17$.', 'tu_luan', null, null, ngay_bat_dau + 69)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Chứng minh rằng nếu $2x + 3y$ chia hết cho $17$ thì $9x + 5y$ chia hết cho $17$', 'Ta có $4(2x + 3y) + (9x + 5y) = 8x + 12y + 9x + 5y = 17x + 17y = 17(x + y)\, \vdots \, 17$.
Mà $2x + 3y\, \vdots \, 17$ nên $4(2x + 3y)\, \vdots \, 17$. Do đó $9x + 5y\, \vdots \, 17$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 71 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Tính chất chia hết' and de_bai = 'Cho các số tự nhiên $a$ và $b$ thỏa mãn $a + 4b\, \vdots \, 13$. Chứng minh rằng $10a + b\, \vdots \, 13$.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Tính chất chia hết', 3, 'Cho các số tự nhiên $a$ và $b$ thỏa mãn $a + 4b\, \vdots \, 13$. Chứng minh rằng $10a + b\, \vdots \, 13$.', 'tu_luan', null, null, ngay_bat_dau + 70)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Cho các số tự nhiên $a$ và $b$ thỏa mãn $a + 4b\, \vdots \, 13$. Chứng minh rằng $10a + b\, \vdots \, 13$', 'Ta có $10(a + 4b) - (10a + b) = 10a + 40b - 10a - b = 39b = 13 \cdot 3b\, \vdots \, 13$.
Mà $a + 4b\, \vdots \, 13$ nên $10(a + 4b)\, \vdots \, 13$. Do đó $10a + b\, \vdots \, 13$.');
    so_moi := so_moi + 1;
  end if;

  -- ================= ƯỚC VÀ BỘI =================

  -- Câu 72 (trac_nghiem)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Ước và bội' and de_bai = 'Số $9$ có bao nhiêu ước?') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Ước và bội', 1, 'Số $9$ có bao nhiêu ước?', 'trac_nghiem', '["$9$", "$1$", "$3$", "$4$"]'::jsonb, null, ngay_bat_dau + 71)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'C', '$\text{Ư}(9) = \{ 1;3;9\}$, có $3$ ước.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 73 (trac_nghiem)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Ước và bội' and de_bai = 'Số nào là bội của tất cả các số tự nhiên khác $0$?') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Ước và bội', 1, 'Số nào là bội của tất cả các số tự nhiên khác $0$?', 'trac_nghiem', '["$5$", "$7$", "$1$", "$0$"]'::jsonb, null, ngay_bat_dau + 72)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'D', 'Số $0$ chia hết cho mọi số tự nhiên khác $0$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 74 (trac_nghiem)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Ước và bội' and de_bai = 'Bội lớn nhất có hai chữ số của $5$ là:') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Ước và bội', 1, 'Bội lớn nhất có hai chữ số của $5$ là:', 'trac_nghiem', '["$95$", "$90$", "$85$", "$99$"]'::jsonb, null, ngay_bat_dau + 73)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'A', 'Bội lớn nhất có hai chữ số của $5$ là $95$ (vì $95 = 5 \cdot 19$ và $100$ có ba chữ số).');
    so_moi := so_moi + 1;
  end if;

  -- Câu 75 (trac_nghiem)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Ước và bội' and de_bai = 'Tổng tất cả các ước của $21$ là:') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Ước và bội', 1, 'Tổng tất cả các ước của $21$ là:', 'trac_nghiem', '["$11$", "$10$", "$22$", "$32$"]'::jsonb, null, ngay_bat_dau + 74)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'D', '$\text{Ư}(21) = \{ 1;3;7;21\}$. Tổng: $1 + 3 + 7 + 21 = 32$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 76 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Ước và bội' and de_bai = 'Tìm số tự nhiên $x$, biết: $x \in \text{Ư}(18)$ và $x \in \text{B}(3)$') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Ước và bội', 2, 'Tìm số tự nhiên $x$, biết: $x \in \text{Ư}(18)$ và $x \in \text{B}(3)$', 'tu_luan', null, null, ngay_bat_dau + 75)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$3; 6; 9; 18$', '$\text{Ư}(18) = \{ 1;2;3;6;9;18\}$. Các ước của $18$ chia hết cho $3$ là: $x \in \{ 3;6;9;18\}$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 77 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Ước và bội' and de_bai = 'Tìm số tự nhiên $x$, biết: $x \in \text{B}(12)$ và $30 \leq x \leq 100$') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Ước và bội', 2, 'Tìm số tự nhiên $x$, biết: $x \in \text{B}(12)$ và $30 \leq x \leq 100$', 'tu_luan', null, null, ngay_bat_dau + 76)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$36; 48; 60; 72; 84; 96$', '$\text{B}(12) = \{ 0;12;24;36;48;60;72;84;96;108;\ldots\}$. Vì $30 \leq x \leq 100$ nên $x \in \{ 36;48;60;72;84;96\}$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 78 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Ước và bội' and de_bai = 'Tìm số tự nhiên $x$, biết: $70\, \vdots \, x$, $168\, \vdots \, x$ và $x > 10$') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Ước và bội', 2, 'Tìm số tự nhiên $x$, biết: $70\, \vdots \, x$, $168\, \vdots \, x$ và $x > 10$', 'tu_luan', null, null, ngay_bat_dau + 77)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$x = 14$', '$70\, \vdots \, x$ và $168\, \vdots \, x$ nên $x \in \text{ƯC}(70;168)$.
$70 = 2 \cdot 5 \cdot 7$; $168 = 2^{3} \cdot 3 \cdot 7 \Rightarrow \text{ƯCLN}(70;168) = 2 \cdot 7 = 14$.
$\text{ƯC}(70;168) = \text{Ư}(14) = \{ 1;2;7;14\}$. Vì $x > 10$ nên $x = 14$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 79 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Ước và bội' and de_bai = 'Tìm số tự nhiên $x$, biết: $x \in \text{Ư}(20)$ và $x \in \text{B}(2)$') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Ước và bội', 2, 'Tìm số tự nhiên $x$, biết: $x \in \text{Ư}(20)$ và $x \in \text{B}(2)$', 'tu_luan', null, null, ngay_bat_dau + 78)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$2; 4; 10; 20$', '$\text{Ư}(20) = \{ 1;2;4;5;10;20\}$. Các số chia hết cho $2$ là: $x \in \{ 2;4;10;20\}$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 80 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Ước và bội' and de_bai = 'Tìm số tự nhiên $x$, biết: $x \in \text{Ư}(150)$ và $x \leq 50$') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Ước và bội', 2, 'Tìm số tự nhiên $x$, biết: $x \in \text{Ư}(150)$ và $x \leq 50$', 'tu_luan', null, null, ngay_bat_dau + 79)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$1; 2; 3; 5; 6; 10; 15; 25; 30; 50$', '$\text{Ư}(150) = \{ 1;2;3;5;6;10;15;25;30;50;75;150\}$. Vì $x \leq 50$ nên $x \in \{ 1;2;3;5;6;10;15;25;30;50\}$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 81 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Ước và bội' and de_bai = 'Tìm số tự nhiên $x$, biết: $1995 + 2005 + x$ chia hết cho $5$ và $23 < x \leq 35$') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Ước và bội', 2, 'Tìm số tự nhiên $x$, biết: $1995 + 2005 + x$ chia hết cho $5$ và $23 < x \leq 35$', 'tu_luan', null, null, ngay_bat_dau + 80)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$25; 30; 35$', '$1995 + 2005 = 4000\, \vdots \, 5$ nên để $1995 + 2005 + x\, \vdots \, 5$ thì $x\, \vdots \, 5$.
Vì $23 < x \leq 35$ nên $x \in \{ 25;30;35\}$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 82 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Ước và bội' and de_bai = 'Tìm tất cả các số tự nhiên $n$ sao cho: $n + 6\, \vdots \, n\ \ (n \neq 0)$') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Ước và bội', 3, 'Tìm tất cả các số tự nhiên $n$ sao cho: $n + 6\, \vdots \, n\ \ (n \neq 0)$', 'tu_luan', null, null, ngay_bat_dau + 81)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$1; 2; 3; 6$', 'Vì $n\, \vdots \, n$ nên $(n + 6)\, \vdots \, n \Rightarrow 6\, \vdots \, n \Rightarrow n \in \text{Ư}(6) = \{ 1;2;3;6\}$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 83 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Ước và bội' and de_bai = 'Tìm tất cả các số tự nhiên $n$ sao cho: $n + 6\, \vdots \,(n + 1)$') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Ước và bội', 3, 'Tìm tất cả các số tự nhiên $n$ sao cho: $n + 6\, \vdots \,(n + 1)$', 'tu_luan', null, null, ngay_bat_dau + 82)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$0; 4$', 'Vì $(n + 1)\, \vdots \,(n + 1)$ và $n + 6 = (n + 1) + 5$ nên $5\, \vdots \,(n + 1)$.
$\Rightarrow n + 1 \in \text{Ư}(5) = \{ 1;5\} \Rightarrow n \in \{ 0;4\}$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 84 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Ước và bội' and de_bai = 'Tìm tất cả các số tự nhiên $n$ sao cho: $n + 9\, \vdots \,(n + 2)$') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Ước và bội', 3, 'Tìm tất cả các số tự nhiên $n$ sao cho: $n + 9\, \vdots \,(n + 2)$', 'tu_luan', null, null, ngay_bat_dau + 83)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$n = 5$', '$n + 9 = (n + 2) + 7$ nên $7\, \vdots \,(n + 2) \Rightarrow n + 2 \in \text{Ư}(7) = \{ 1;7\}$.
Vì $n + 2 \geq 2$ nên $n + 2 = 7 \Rightarrow n = 5$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 85 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Ước và bội' and de_bai = 'Tìm tất cả các số tự nhiên $n$ sao cho: $3n + 13\, \vdots \,(n - 1)$') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Ước và bội', 3, 'Tìm tất cả các số tự nhiên $n$ sao cho: $3n + 13\, \vdots \,(n - 1)$', 'tu_luan', null, null, ngay_bat_dau + 84)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$2; 3; 5; 9; 17$', 'Điều kiện $n \geq 2$. Ta có $3n + 13 = 3(n - 1) + 16$ nên $16\, \vdots \,(n - 1)$.
$\Rightarrow n - 1 \in \text{Ư}(16) = \{ 1;2;4;8;16\} \Rightarrow n \in \{ 2;3;5;9;17\}$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 86 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Ước và bội' and de_bai = 'Tìm tất cả các số tự nhiên $n$ sao cho: $4n + 9\, \vdots \,(2n + 1)$') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Ước và bội', 3, 'Tìm tất cả các số tự nhiên $n$ sao cho: $4n + 9\, \vdots \,(2n + 1)$', 'tu_luan', null, null, ngay_bat_dau + 85)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$0; 3$', '$4n + 9 = 2(2n + 1) + 7$ nên $7\, \vdots \,(2n + 1) \Rightarrow 2n + 1 \in \text{Ư}(7) = \{ 1;7\} \Rightarrow n \in \{ 0;3\}$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 87 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Ước và bội' and de_bai = 'Tìm tất cả các số tự nhiên $n$ sao cho: $2n + 15\, \vdots \,(n + 2)$') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Ước và bội', 3, 'Tìm tất cả các số tự nhiên $n$ sao cho: $2n + 15\, \vdots \,(n + 2)$', 'tu_luan', null, null, ngay_bat_dau + 86)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$n = 9$', '$2n + 15 = 2(n + 2) + 11$ nên $11\, \vdots \,(n + 2) \Rightarrow n + 2 \in \text{Ư}(11) = \{ 1;11\}$.
Vì $n + 2 \geq 2$ nên $n + 2 = 11 \Rightarrow n = 9$.');
    so_moi := so_moi + 1;
  end if;

  -- ================= ƯC VÀ ƯCLN =================

  -- Câu 88 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'ƯC và ƯCLN' and de_bai = 'Một lớp 6 có $24$ học sinh nữ và $20$ học sinh nam được chia thành các tổ sao cho số học sinh nam, nữ đều nhau. Hỏi chia được nhiều nhất thành bao nhiêu tổ? Tính số học sinh nam, nữ mỗi tổ khi đó.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'ƯC và ƯCLN', 2, 'Một lớp 6 có $24$ học sinh nữ và $20$ học sinh nam được chia thành các tổ sao cho số học sinh nam, nữ đều nhau. Hỏi chia được nhiều nhất thành bao nhiêu tổ? Tính số học sinh nam, nữ mỗi tổ khi đó.', 'tu_luan', null, null, ngay_bat_dau + 87)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$4$ tổ; mỗi tổ $6$ nữ, $5$ nam', 'Gọi số tổ chia được nhiều nhất là $a$ (tổ). Khi đó $24\, \vdots \, a$, $20\, \vdots \, a$ và $a$ lớn nhất nên $a = \text{ƯCLN}(24;20)$.
$24 = 2^{3} \cdot 3$; $20 = 2^{2} \cdot 5 \Rightarrow \text{ƯCLN}(24;20) = 2^{2} = 4$.
Vậy chia được nhiều nhất $4$ tổ. Mỗi tổ có $24:4 = 6$ học sinh nữ và $20:4 = 5$ học sinh nam.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 89 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'ƯC và ƯCLN' and de_bai = 'Một đội y tế gồm có $36$ bác sĩ và $120$ y tá. Có thể chia đội y tế đó thành nhiều nhất bao nhiêu tổ để các bác sĩ và các y tá được chia đều vào mỗi tổ? Tính số bác sĩ và y tá trong mỗi tổ.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'ƯC và ƯCLN', 2, 'Một đội y tế gồm có $36$ bác sĩ và $120$ y tá. Có thể chia đội y tế đó thành nhiều nhất bao nhiêu tổ để các bác sĩ và các y tá được chia đều vào mỗi tổ? Tính số bác sĩ và y tá trong mỗi tổ.', 'tu_luan', null, null, ngay_bat_dau + 88)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$12$ tổ; mỗi tổ $3$ bác sĩ, $10$ y tá', 'Gọi số tổ chia được nhiều nhất là $a$ (tổ). Khi đó $a = \text{ƯCLN}(36;120)$.
$36 = 2^{2} \cdot 3^{2}$; $120 = 2^{3} \cdot 3 \cdot 5 \Rightarrow \text{ƯCLN}(36;120) = 2^{2} \cdot 3 = 12$.
Vậy chia được nhiều nhất $12$ tổ. Mỗi tổ có $36:12 = 3$ bác sĩ và $120:12 = 10$ y tá.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 90 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'ƯC và ƯCLN' and de_bai = 'Một chuyến hàng ủng hộ miền Trung có $280$ thùng mì tôm, $210$ thùng nước ngọt và $420$ lốc sữa. Các cô chú muốn chia thành các phần quà đều nhau về số lượng mì, nước và sữa. Em hãy giúp các cô chú chia sao cho số lượng các phần quà là nhiều nhất.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'ƯC và ƯCLN', 2, 'Một chuyến hàng ủng hộ miền Trung có $280$ thùng mì tôm, $210$ thùng nước ngọt và $420$ lốc sữa. Các cô chú muốn chia thành các phần quà đều nhau về số lượng mì, nước và sữa. Em hãy giúp các cô chú chia sao cho số lượng các phần quà là nhiều nhất.', 'tu_luan', null, null, ngay_bat_dau + 89)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$70$ phần quà; mỗi phần $4$ thùng mì, $3$ thùng nước, $6$ lốc sữa', 'Gọi số phần quà nhiều nhất là $a$ (phần). Khi đó $a = \text{ƯCLN}(280;210;420)$.
$280 = 2^{3} \cdot 5 \cdot 7$; $210 = 2 \cdot 3 \cdot 5 \cdot 7$; $420 = 2^{2} \cdot 3 \cdot 5 \cdot 7$.
$\Rightarrow \text{ƯCLN}(280;210;420) = 2 \cdot 5 \cdot 7 = 70$.
Vậy chia được nhiều nhất $70$ phần quà. Mỗi phần quà gồm $280:70 = 4$ thùng mì tôm, $210:70 = 3$ thùng nước ngọt và $420:70 = 6$ lốc sữa.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 91 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'ƯC và ƯCLN' and de_bai = 'Với số tự nhiên $n$, chứng minh rằng $2n + 3$ và $3n + 5$ là hai số nguyên tố cùng nhau.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'ƯC và ƯCLN', 3, 'Với số tự nhiên $n$, chứng minh rằng $2n + 3$ và $3n + 5$ là hai số nguyên tố cùng nhau.', 'tu_luan', null, null, ngay_bat_dau + 90)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Chứng minh $2n + 3$ và $3n + 5$ là hai số nguyên tố cùng nhau', 'Gọi $d = \text{ƯCLN}$ của hai số ($d \in \mathbb{N}^{*}$).
$(2n + 3)\, \vdots \, d$ và $(3n + 5)\, \vdots \, d \Rightarrow 3(2n + 3)\, \vdots \, d$ và $2(3n + 5)\, \vdots \, d$.
$\Rightarrow (6n + 10) - (6n + 9)\, \vdots \, d \Rightarrow 1\, \vdots \, d \Rightarrow d = 1$.
Vậy $2n + 3$ và $3n + 5$ nguyên tố cùng nhau.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 92 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'ƯC và ƯCLN' and de_bai = 'Với số tự nhiên $n$, chứng minh rằng $3n + 4$ và $4n + 5$ là hai số nguyên tố cùng nhau.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'ƯC và ƯCLN', 3, 'Với số tự nhiên $n$, chứng minh rằng $3n + 4$ và $4n + 5$ là hai số nguyên tố cùng nhau.', 'tu_luan', null, null, ngay_bat_dau + 91)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Chứng minh $3n + 4$ và $4n + 5$ là hai số nguyên tố cùng nhau', 'Gọi $d = \text{ƯCLN}$ của hai số ($d \in \mathbb{N}^{*}$).
$(3n + 4)\, \vdots \, d$ và $(4n + 5)\, \vdots \, d \Rightarrow 4(3n + 4)\, \vdots \, d$ và $3(4n + 5)\, \vdots \, d$.
$\Rightarrow (12n + 16) - (12n + 15)\, \vdots \, d \Rightarrow 1\, \vdots \, d \Rightarrow d = 1$.
Vậy $3n + 4$ và $4n + 5$ nguyên tố cùng nhau.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 93 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'ƯC và ƯCLN' and de_bai = 'Với số tự nhiên $n$, chứng minh rằng $5n + 3$ và $7n + 4$ là hai số nguyên tố cùng nhau.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'ƯC và ƯCLN', 3, 'Với số tự nhiên $n$, chứng minh rằng $5n + 3$ và $7n + 4$ là hai số nguyên tố cùng nhau.', 'tu_luan', null, null, ngay_bat_dau + 92)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Chứng minh $5n + 3$ và $7n + 4$ là hai số nguyên tố cùng nhau', 'Gọi $d = \text{ƯCLN}$ của hai số ($d \in \mathbb{N}^{*}$).
$(5n + 3)\, \vdots \, d$ và $(7n + 4)\, \vdots \, d \Rightarrow 7(5n + 3)\, \vdots \, d$ và $5(7n + 4)\, \vdots \, d$.
$\Rightarrow (35n + 21) - (35n + 20)\, \vdots \, d \Rightarrow 1\, \vdots \, d \Rightarrow d = 1$.
Vậy $5n + 3$ và $7n + 4$ nguyên tố cùng nhau.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 94 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'ƯC và ƯCLN' and de_bai = 'Với số tự nhiên $n$, chứng minh rằng $4n + 1$ và $6n + 2$ là hai số nguyên tố cùng nhau.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'ƯC và ƯCLN', 3, 'Với số tự nhiên $n$, chứng minh rằng $4n + 1$ và $6n + 2$ là hai số nguyên tố cùng nhau.', 'tu_luan', null, null, ngay_bat_dau + 93)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Chứng minh $4n + 1$ và $6n + 2$ là hai số nguyên tố cùng nhau', 'Gọi $d = \text{ƯCLN}$ của hai số ($d \in \mathbb{N}^{*}$).
$(4n + 1)\, \vdots \, d$ và $(6n + 2)\, \vdots \, d \Rightarrow 3(4n + 1)\, \vdots \, d$ và $2(6n + 2)\, \vdots \, d$.
$\Rightarrow (12n + 4) - (12n + 3)\, \vdots \, d \Rightarrow 1\, \vdots \, d \Rightarrow d = 1$.
Vậy $4n + 1$ và $6n + 2$ nguyên tố cùng nhau.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 95 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'ƯC và ƯCLN' and de_bai = 'Tìm các số nguyên tố $p$ để $4p + 11$ là số nguyên tố nhỏ hơn $30$.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'ƯC và ƯCLN', 3, 'Tìm các số nguyên tố $p$ để $4p + 11$ là số nguyên tố nhỏ hơn $30$.', 'tu_luan', null, null, ngay_bat_dau + 94)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$2; 3$', '$4p + 11 < 30 \Rightarrow 4p < 19 \Rightarrow p \leq 4$. Mà $p$ là số nguyên tố nên $p \in \{ 2;3\}$.
- $p = 2$: $4 \cdot 2 + 11 = 19$ là số nguyên tố, nhỏ hơn $30$ (thỏa mãn).
- $p = 3$: $4 \cdot 3 + 11 = 23$ là số nguyên tố, nhỏ hơn $30$ (thỏa mãn).
Vậy $p \in \{ 2;3\}$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 96 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'ƯC và ƯCLN' and de_bai = 'Chứng minh $3n + 11$ và $3n + 2$ là hai số nguyên tố cùng nhau với mọi số tự nhiên $n$.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'ƯC và ƯCLN', 3, 'Chứng minh $3n + 11$ và $3n + 2$ là hai số nguyên tố cùng nhau với mọi số tự nhiên $n$.', 'tu_luan', null, null, ngay_bat_dau + 95)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Chứng minh $3n + 11$ và $3n + 2$ là hai số nguyên tố cùng nhau với mọi số tự nhiên $n$', 'Gọi $d = \text{ƯCLN}(3n + 11;\, 3n + 2)$. Ta có $(3n + 11) - (3n + 2) = 9\, \vdots \, d \Rightarrow d \in \{ 1;3;9\}$.
Mà $3n + 2$ chia cho $3$ dư $2$, không chia hết cho $3$, nên $d \neq 3$ và $d \neq 9$. Do đó $d = 1$.
Vậy $3n + 11$ và $3n + 2$ là hai số nguyên tố cùng nhau.');
    so_moi := so_moi + 1;
  end if;

  -- ================= HÌNH PHẲNG TRONG THỰC TIỄN =================

  -- Câu 97 (trac_nghiem)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Hình phẳng trong thực tiễn' and de_bai = 'Trong một tam giác đều, ba góc bằng nhau và có số đo bằng bao nhiêu độ?') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Hình phẳng trong thực tiễn', 1, 'Trong một tam giác đều, ba góc bằng nhau và có số đo bằng bao nhiêu độ?', 'trac_nghiem', '["$60^{\\circ}$", "$90^{\\circ}$", "$45^{\\circ}$", "$120^{\\circ}$"]'::jsonb, null, ngay_bat_dau + 96)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'A', 'Mỗi góc của tam giác đều bằng $60^{\circ}$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 98 (trac_nghiem)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Hình phẳng trong thực tiễn' and de_bai = 'Hình lục giác đều có bao nhiêu cạnh?') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Hình phẳng trong thực tiễn', 1, 'Hình lục giác đều có bao nhiêu cạnh?', 'trac_nghiem', '["$6$ cạnh không bằng nhau", "$4$ cạnh bằng nhau", "$4$ cạnh không bằng nhau", "$6$ cạnh bằng nhau"]'::jsonb, null, ngay_bat_dau + 97)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'D', 'Hình lục giác đều có $6$ cạnh bằng nhau.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 99 (trac_nghiem)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Hình phẳng trong thực tiễn' and de_bai = 'Hình lục giác đều có bao nhiêu góc, mỗi góc bằng bao nhiêu độ?') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Hình phẳng trong thực tiễn', 1, 'Hình lục giác đều có bao nhiêu góc, mỗi góc bằng bao nhiêu độ?', 'trac_nghiem', '["$6$ góc bằng nhau, mỗi góc bằng $90^{\\circ}$", "$6$ góc bằng nhau, mỗi góc bằng $120^{\\circ}$", "$4$ góc bằng nhau, mỗi góc bằng $90^{\\circ}$", "$4$ góc bằng nhau, mỗi góc bằng $120^{\\circ}$"]'::jsonb, null, ngay_bat_dau + 98)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'B', 'Hình lục giác đều có $6$ góc bằng nhau, mỗi góc bằng $120^{\circ}$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 100 (trac_nghiem)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Hình phẳng trong thực tiễn' and de_bai = 'Chiếc đồng hồ gỗ trong hình có hình dạng giống hình:') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Hình phẳng trong thực tiễn', 1, 'Chiếc đồng hồ gỗ trong hình có hình dạng giống hình:', 'trac_nghiem', '["Tam giác", "Hình vuông", "Hình chữ nhật", "Lục giác đều"]'::jsonb, 'anh hinh-de/gk1-6-cau19.png', ngay_bat_dau + 99)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'D', 'Chiếc đồng hồ có $6$ cạnh bằng nhau, giống hình lục giác đều.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 101 (trac_nghiem)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Hình phẳng trong thực tiễn' and de_bai = 'Hình vẽ sau gồm bao nhiêu hình vuông, bao nhiêu hình tam giác đều, bao nhiêu hình lục giác đều?') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Hình phẳng trong thực tiễn', 2, 'Hình vẽ sau gồm bao nhiêu hình vuông, bao nhiêu hình tam giác đều, bao nhiêu hình lục giác đều?', 'trac_nghiem', '["$8;\\, 4;\\, 4$", "$8;\\, 4;\\, 5$", "$7;\\, 4;\\, 4$", "$6;\\, 4;\\, 4$"]'::jsonb, 'anh hinh-de/gk1-6-cau20.png', ngay_bat_dau + 100)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'A', 'Đếm trên hình: $8$ hình vuông (hàng trên $2$, hàng giữa $4$, hàng dưới $2$), $4$ tam giác đều và $4$ lục giác đều.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 102 (trac_nghiem)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Hình phẳng trong thực tiễn' and de_bai = 'Trong các hình sau đây, hình nào là hình thoi?') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Hình phẳng trong thực tiễn', 1, 'Trong các hình sau đây, hình nào là hình thoi?', 'trac_nghiem', '["Hình 1", "Hình 3", "Hình 4", "Hình 2"]'::jsonb, 'anh hinh-de/gk1-6-cau21.png', ngay_bat_dau + 101)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'C', 'Hình 4 có bốn cạnh bằng nhau nên là hình thoi.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 103 (trac_nghiem)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Hình phẳng trong thực tiễn' and de_bai = 'Hình chữ nhật $GHIK$ có $GH = 9\,\text{cm}$, $HI = 7\,\text{cm}$. Khẳng định nào sau đây là đúng?') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Hình phẳng trong thực tiễn', 1, 'Hình chữ nhật $GHIK$ có $GH = 9\,\text{cm}$, $HI = 7\,\text{cm}$. Khẳng định nào sau đây là đúng?', 'trac_nghiem', '["$GK = 7\\,\\text{cm}$", "$GI = 9\\,\\text{cm}$", "$IK = 7\\,\\text{cm}$", "$HK = 9\\,\\text{cm}$"]'::jsonb, null, ngay_bat_dau + 102)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'A', 'Trong hình chữ nhật $GHIK$, các cạnh đối bằng nhau: $IK = GH = 9\,\text{cm}$, $GK = HI = 7\,\text{cm}$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 104 (trac_nghiem)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Hình phẳng trong thực tiễn' and de_bai = 'Cho hình thoi $ABCD$ có $AB = BC = 4\,\text{cm}$; $AC = 6\,\text{cm}$. Độ dài cạnh $AD$ bằng:') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Hình phẳng trong thực tiễn', 1, 'Cho hình thoi $ABCD$ có $AB = BC = 4\,\text{cm}$; $AC = 6\,\text{cm}$. Độ dài cạnh $AD$ bằng:', 'trac_nghiem', '["$AD = 10\\,\\text{cm}$", "$AD = 2\\,\\text{cm}$", "$AD = 6\\,\\text{cm}$", "$AD = 4\\,\\text{cm}$"]'::jsonb, null, ngay_bat_dau + 103)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'D', 'Hình thoi có bốn cạnh bằng nhau nên $AD = AB = 4\,\text{cm}$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 105 (trac_nghiem)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Hình phẳng trong thực tiễn' and de_bai = 'Người ta xếp $6$ tam giác đều có chu vi $9\,\text{cm}$ thành một hình lục giác đều (như hình). Chu vi của lục giác đều mới là:') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Hình phẳng trong thực tiễn', 2, 'Người ta xếp $6$ tam giác đều có chu vi $9\,\text{cm}$ thành một hình lục giác đều (như hình). Chu vi của lục giác đều mới là:', 'trac_nghiem', '["$18\\,\\text{cm}$", "$27\\,\\text{cm}$", "$36\\,\\text{cm}$", "$54\\,\\text{cm}$"]'::jsonb, 'anh hinh-de/gk1-6-cau24.png', ngay_bat_dau + 104)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'A', 'Cạnh mỗi tam giác đều là $9:3 = 3\,(\text{cm})$. Cạnh của lục giác đều bằng cạnh tam giác đều, nên chu vi lục giác đều là $6 \cdot 3 = 18\,(\text{cm})$.');
    so_moi := so_moi + 1;
  end if;

  -- ================= CHU VI VÀ DIỆN TÍCH =================

  -- Câu 106 (dung_sai)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Chu vi và diện tích' and de_bai = 'Một cửa hàng lát gạch một nền nhà hình chữ nhật dài $12\,\text{m}$, rộng $6\,\text{m}$ bằng gạch vuông cạnh $\text{0,6}\,\text{m}$. Xét tính đúng sai các câu sau:') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Chu vi và diện tích', 2, 'Một cửa hàng lát gạch một nền nhà hình chữ nhật dài $12\,\text{m}$, rộng $6\,\text{m}$ bằng gạch vuông cạnh $\text{0,6}\,\text{m}$. Xét tính đúng sai các câu sau:', 'dung_sai', '["Diện tích nền nhà là $72\\,\\text{m}^{2}$.", "Diện tích mỗi viên gạch là $\\text{0,36}\\,\\text{m}^{2}$.", "Số viên gạch cần ít nhất là $200$ viên.", "Nếu mua đúng $200$ viên thì có dư $8$ viên sau khi lát."]'::jsonb, null, ngay_bat_dau + 105)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'DDDS', 'a) Đúng: $12 \cdot 6 = 72\,(\text{m}^{2})$. b) Đúng: $\text{0,6} \cdot \text{0,6} = \text{0,36}\,(\text{m}^{2})$. c) Đúng: chiều dài lát được $12:\text{0,6} = 20$ viên, chiều rộng $6:\text{0,6} = 10$ viên, cần $20 \cdot 10 = 200$ viên. d) Sai: lát vừa đủ $200$ viên nên không dư viên nào.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 107 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Chu vi và diện tích' and de_bai = 'Tính diện tích mảnh đất hình vuông có chu vi $24\,\text{m}$.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Chu vi và diện tích', 1, 'Tính diện tích mảnh đất hình vuông có chu vi $24\,\text{m}$.', 'tu_luan', null, null, ngay_bat_dau + 106)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$36\,\text{m}^{2}$', 'Độ dài cạnh mảnh đất hình vuông: $24:4 = 6\,\left( \text{m} \right)$.
Diện tích mảnh đất: $6 \cdot 6 = 36\,\left( \text{m}^{2} \right)$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 108 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Chu vi và diện tích' and de_bai = 'Một nền nhà hình chữ nhật có chiều dài là $10\,\text{m}$, chiều rộng $3\,\text{m}$. Loại gạch lát nền được sử dụng là gạch hình vuông có độ dài cạnh $50\,\text{cm}$. Cần sử dụng bao nhiêu viên gạch để lát hết nền nhà đó (coi mạch vữa không đáng kể)?') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Chu vi và diện tích', 2, 'Một nền nhà hình chữ nhật có chiều dài là $10\,\text{m}$, chiều rộng $3\,\text{m}$. Loại gạch lát nền được sử dụng là gạch hình vuông có độ dài cạnh $50\,\text{cm}$. Cần sử dụng bao nhiêu viên gạch để lát hết nền nhà đó (coi mạch vữa không đáng kể)?', 'tu_luan', null, null, ngay_bat_dau + 107)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$120$ viên', 'Diện tích nền nhà: $10 \cdot 3 = 30\,\left( \text{m}^{2} \right) = 300\, 000\,\left( \text{cm}^{2} \right)$.
Diện tích một viên gạch: $50 \cdot 50 = 2500\,\left( \text{cm}^{2} \right)$.
Số viên gạch cần dùng: $300\, 000:2500 = 120$ (viên).');
    so_moi := so_moi + 1;
  end if;

  -- Câu 109 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Chu vi và diện tích' and de_bai = 'Một khu đất hình vuông có độ dài cạnh bằng $150\,\text{m}$, ở chính giữa khu đất người ta trồng một vườn hoa cũng có hình vuông, rồi làm hàng rào chắn xung quanh vườn hoa chỉ để lại một đoạn $2\,\text{m}$ ở góc vườn để làm cửa ra vào (như hình vẽ). Biết cạnh của khu đất cách rào chắn một khoảng bằng $2\,\text{m}$.
a) Tính chu vi và diện tích của khu đất;
b) Tính độ dài hàng rào chắn xung quanh vườn hoa và diện tích vườn hoa;
c) Phần không trồng hoa, người ta làm lối đi cho người dân. Tính diện tích lối đi đó.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Chu vi và diện tích', 2, 'Một khu đất hình vuông có độ dài cạnh bằng $150\,\text{m}$, ở chính giữa khu đất người ta trồng một vườn hoa cũng có hình vuông, rồi làm hàng rào chắn xung quanh vườn hoa chỉ để lại một đoạn $2\,\text{m}$ ở góc vườn để làm cửa ra vào (như hình vẽ). Biết cạnh của khu đất cách rào chắn một khoảng bằng $2\,\text{m}$.
a) Tính chu vi và diện tích của khu đất;
b) Tính độ dài hàng rào chắn xung quanh vườn hoa và diện tích vườn hoa;
c) Phần không trồng hoa, người ta làm lối đi cho người dân. Tính diện tích lối đi đó.', 'tu_luan', null, 'anh hinh-de/gk1-6-bai21.png', ngay_bat_dau + 108)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'a) $600\,\text{m}$; $22\, 500\,\text{m}^{2}$. b) $582\,\text{m}$; $21\, 316\,\text{m}^{2}$. c) $1184\,\text{m}^{2}$', 'a) Chu vi khu đất: $4 \cdot 150 = 600\,\left( \text{m} \right)$.
Diện tích khu đất: $150 \cdot 150 = 22\, 500\,\left( \text{m}^{2} \right)$.
b) Cạnh vườn hoa hình vuông: $150 - 2 \cdot 2 = 146\,\left( \text{m} \right)$.
Chu vi vườn hoa: $4 \cdot 146 = 584\,\left( \text{m} \right)$.
Độ dài hàng rào (trừ đi $2\,\text{m}$ làm cửa): $584 - 2 = 582\,\left( \text{m} \right)$.
Diện tích vườn hoa: $146 \cdot 146 = 21\, 316\,\left( \text{m}^{2} \right)$.
c) Diện tích lối đi: $22\, 500 - 21\, 316 = 1184\,\left( \text{m}^{2} \right)$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 110 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Chu vi và diện tích' and de_bai = 'Cho hình vẽ bên.
a) Tứ giác $MNPQ$, $GHIK$ là hình gì?
b) Biết độ dài $MN = 6\,\text{m}$, $NP = 4\,\text{m}$. Tính chu vi và diện tích tứ giác $MNPQ$.
c) Tính diện tích tứ giác $GHIK$.
d) Trên mảnh đất $MNPQ$, người ta phân chia khu vực để trồng hoa, trồng cỏ. Hoa sẽ trồng ở khu vực tứ giác $GHIK$, cỏ sẽ trồng ở phần đất còn lại. Tiền công để trả cho mỗi mét vuông trồng hoa là $55\, 000$ đồng, trồng cỏ là $45\, 000$ đồng. Tính số tiền công cần để trồng hoa và cỏ.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Chu vi và diện tích', 2, 'Cho hình vẽ bên.
a) Tứ giác $MNPQ$, $GHIK$ là hình gì?
b) Biết độ dài $MN = 6\,\text{m}$, $NP = 4\,\text{m}$. Tính chu vi và diện tích tứ giác $MNPQ$.
c) Tính diện tích tứ giác $GHIK$.
d) Trên mảnh đất $MNPQ$, người ta phân chia khu vực để trồng hoa, trồng cỏ. Hoa sẽ trồng ở khu vực tứ giác $GHIK$, cỏ sẽ trồng ở phần đất còn lại. Tiền công để trả cho mỗi mét vuông trồng hoa là $55\, 000$ đồng, trồng cỏ là $45\, 000$ đồng. Tính số tiền công cần để trồng hoa và cỏ.', 'tu_luan', null, 'anh hinh-de/gk1-6-bai22.png', ngay_bat_dau + 109)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'a) $MNPQ$ là hình chữ nhật, $GHIK$ là hình thoi. b) $20\,\text{m}$; $24\,\text{m}^{2}$. c) $12\,\text{m}^{2}$. d) $1\, 200\, 000$ đồng', 'a) Tứ giác $MNPQ$ có bốn góc vuông nên là hình chữ nhật.
Tứ giác $GHIK$ có bốn cạnh bằng nhau ($GH = HI = IK = KG$) nên là hình thoi.
b) Chu vi hình chữ nhật $MNPQ$: $2 \cdot (6 + 4) = 20\,\left( \text{m} \right)$.
Diện tích hình chữ nhật $MNPQ$: $6 \cdot 4 = 24\,\left( \text{m}^{2} \right)$.
c) Hình thoi $GHIK$ có hai đường chéo $GI = MN = 6\,\text{m}$ và $HK = NP = 4\,\text{m}$.
Diện tích hình thoi $GHIK$: $\frac{6 \cdot 4}{2} = 12\,\left( \text{m}^{2} \right)$.
d) Diện tích trồng cỏ: $24 - 12 = 12\,\left( \text{m}^{2} \right)$.
Tiền công trồng hoa: $12 \cdot 55\, 000 = 660\, 000$ (đồng).
Tiền công trồng cỏ: $12 \cdot 45\, 000 = 540\, 000$ (đồng).
Tổng số tiền công: $660\, 000 + 540\, 000 = 1\, 200\, 000$ (đồng).');
    so_moi := so_moi + 1;
  end if;

  raise notice 'Đã thêm % câu mới (câu đã có thì bỏ qua).', so_moi;
end $$;

-- Kiểm tra: số câu lớp 6 theo từng chủ đề
select chu_de as "Chủ đề", count(*) as "Số câu", min(ngay_dang) as "Từ ngày", max(ngay_dang) as "Đến ngày"
from public.problems where khoi_lop = 6 and ngay_dang is not null
group by chu_de order by min(ngay_dang);
