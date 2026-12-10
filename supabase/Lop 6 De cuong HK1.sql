-- =====================================================================
-- HỌC TOÁN MỖI NGÀY · Lớp 6 · Đề cương ôn tập học kì I (2026-2027)
-- 114 câu: 21 trắc nghiệm, 8 đúng/sai, 9 trả lời ngắn, 76 tự luận · 14 chủ đề
--
-- File này CÓ ĐÁP ÁN: chỉ dán vào Supabase > SQL Editor > Run.
-- KHÔNG đưa file này lên GitHub.
-- Trước khi chạy: đưa 7 ảnh ck1-6-*.png vào thư mục hinh-de trên GitHub.
-- Chạy lại nhiều lần cũng không bị trùng câu.
--
-- NGÀY ĐĂNG: câu thứ nhất đăng ngày ở dòng "ngay_bat_dau", mỗi câu sau
-- lùi thêm 1 ngày. Muốn đổi thì sửa ngày ở dòng có chữ  <-- SỬA NGÀY
-- =====================================================================

do $$
declare
  ngay_bat_dau date := '2027-03-30';   -- <-- SỬA NGÀY (năm-tháng-ngày)
  p_id bigint;
  so_moi int := 0;
begin

  -- ================= TẬP HỢP =================

  -- Câu 1 (dung_sai)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Tập hợp' and de_bai = 'Cho tập hợp $M$ các số tự nhiên $x$ sao cho $x\, \vdots \, 10$ và $x \leq 60$; tập hợp $N$ các số tự nhiên $y$ sao cho $y\, \vdots \, 5$ và $10 < y \leq 25$.
 Xét tính đúng sai của các câu sau:') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Tập hợp', 2, 'Cho tập hợp $M$ các số tự nhiên $x$ sao cho $x\, \vdots \, 10$ và $x \leq 60$; tập hợp $N$ các số tự nhiên $y$ sao cho $y\, \vdots \, 5$ và $10 < y \leq 25$.
 Xét tính đúng sai của các câu sau:', 'dung_sai', '["Các số $x$ đều là bội của số $10$.", "$M = \\{ 0;10;20;30;40;50;60\\}$.", "$N = \\{ 0;5;10;15;20;25\\}$.", "Số phần tử của tập $M$ bằng số phần tử của tập $N$."]'::jsonb, null, ngay_bat_dau + 0)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'DDSS', '$M = \{ 0;10;20;30;40;50;60\}$ có $7$ phần tử; $N = \{ 15;20;25\}$ có $3$ phần tử.
a) Đúng.   b) Đúng.   c) Sai vì $N = \{ 15;20;25\}$.   d) Sai vì $7 \neq 3$.');
    so_moi := so_moi + 1;
  end if;

  -- ================= THỨ TỰ THỰC HIỆN PHÉP TÍNH =================

  -- Câu 2 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Thứ tự thực hiện phép tính' and de_bai = 'Thực hiện phép tính:
$29 + 132 + 237 + 868 + 763$') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Thứ tự thực hiện phép tính', 1, 'Thực hiện phép tính:
$29 + 132 + 237 + 868 + 763$', 'tu_luan', null, null, ngay_bat_dau + 1)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$2029$', '$29 + 132 + 237 + 868 + 763 = 29 + (132 + 868) + (237 + 763) = 29 + 1000 + 1000 = 2029$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 3 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Thứ tự thực hiện phép tính' and de_bai = 'Thực hiện phép tính:
$35 - \{ 12 - \left\lbrack - 14 + ( - 2) \right\rbrack\}$') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Thứ tự thực hiện phép tính', 1, 'Thực hiện phép tính:
$35 - \{ 12 - \left\lbrack - 14 + ( - 2) \right\rbrack\}$', 'tu_luan', null, null, ngay_bat_dau + 2)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$7$', '$35 - \{ 12 - \left\lbrack - 14 + ( - 2) \right\rbrack\} = 35 - \left\lbrack 12 - ( - 16) \right\rbrack = 35 - 28 = 7$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 4 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Thứ tự thực hiện phép tính' and de_bai = 'Thực hiện phép tính:
$4 \cdot 5^{5} - 32:2^{4}$') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Thứ tự thực hiện phép tính', 1, 'Thực hiện phép tính:
$4 \cdot 5^{5} - 32:2^{4}$', 'tu_luan', null, null, ngay_bat_dau + 3)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$12\,498$', '$4 \cdot 5^{5} - 32:2^{4} = 4 \cdot 3125 - 32:16 = 12\, 500 - 2 = 12\, 498$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 5 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Thứ tự thực hiện phép tính' and de_bai = 'Thực hiện phép tính:
$- 452 - ( - 67 + 75 - 452)$') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Thứ tự thực hiện phép tính', 2, 'Thực hiện phép tính:
$- 452 - ( - 67 + 75 - 452)$', 'tu_luan', null, null, ngay_bat_dau + 4)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$-8$', '$- 452 - ( - 67 + 75 - 452) = - 452 + 67 - 75 + 452 = ( - 452 + 452) + (67 - 75) = - 8$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 6 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Thứ tự thực hiện phép tính' and de_bai = 'Thực hiện phép tính:
$1997 - \left\lbrack 10 \cdot \left( 4^{3} - 56 \right):2^{3} + 2^{3} \right\rbrack \cdot 2023^{0}$') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Thứ tự thực hiện phép tính', 2, 'Thực hiện phép tính:
$1997 - \left\lbrack 10 \cdot \left( 4^{3} - 56 \right):2^{3} + 2^{3} \right\rbrack \cdot 2023^{0}$', 'tu_luan', null, null, ngay_bat_dau + 5)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$1979$', '$1997 - \left\lbrack 10 \cdot \left( 4^{3} - 56 \right):2^{3} + 2^{3} \right\rbrack \cdot 2023^{0} = 1997 - \left\lbrack 10 \cdot (64 - 56):8 + 8 \right\rbrack \cdot 1 = 1997 - (10 \cdot 8:8 + 8) = 1997 - 18 = 1979$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 7 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Thứ tự thực hiện phép tính' and de_bai = 'Thực hiện phép tính:
$5002^{0} \cdot 18 + 99 \cdot 18 - \left( 3^{3} \cdot 3^{2} + 2^{4} \cdot 2 \right)$') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Thứ tự thực hiện phép tính', 2, 'Thực hiện phép tính:
$5002^{0} \cdot 18 + 99 \cdot 18 - \left( 3^{3} \cdot 3^{2} + 2^{4} \cdot 2 \right)$', 'tu_luan', null, null, ngay_bat_dau + 6)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$1525$', '$5002^{0} \cdot 18 + 99 \cdot 18 - \left( 3^{3} \cdot 3^{2} + 2^{4} \cdot 2 \right) = 18 \cdot (1 + 99) - \left( 3^{5} + 2^{5} \right) = 1800 - (243 + 32) = 1800 - 275 = 1525$.');
    so_moi := so_moi + 1;
  end if;

  -- ================= LŨY THỪA =================

  -- Câu 8 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Lũy thừa' and de_bai = 'Tìm số tự nhiên $x$, $y$ biết: $2^{x} + 3^{y} = 82$.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Lũy thừa', 3, 'Tìm số tự nhiên $x$, $y$ biết: $2^{x} + 3^{y} = 82$.', 'tu_luan', null, null, ngay_bat_dau + 7)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$x = 0$; $y = 4$', 'Nếu $x \geq 1$ thì $2^{x}$ chẵn, $3^{y}$ lẻ nên $2^{x} + 3^{y}$ lẻ, khác $82$ (loại).
Do đó $x = 0$: $1 + 3^{y} = 82 \Rightarrow 3^{y} = 81 = 3^{4} \Rightarrow y = 4$. Vậy $x = 0$, $y = 4$.');
    so_moi := so_moi + 1;
  end if;

  -- ================= TÌM SỐ TỰ NHIÊN X =================

  -- Câu 9 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Tìm số tự nhiên x' and de_bai = 'Tìm số tự nhiên $x$, biết:
$121 - (118 - x) = 217$') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Tìm số tự nhiên x', 1, 'Tìm số tự nhiên $x$, biết:
$121 - (118 - x) = 217$', 'tu_luan', null, null, ngay_bat_dau + 8)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$x = 214$', '$121 - (118 - x) = 217 \Rightarrow 118 - x = 121 - 217 = - 96 \Rightarrow x = 118 + 96 = 214$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 10 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Tìm số tự nhiên x' and de_bai = 'Tìm số tự nhiên $x$, biết:
$7x - x = 5^{21}:5^{19} + 3 \cdot 2^{2} - 7$') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Tìm số tự nhiên x', 1, 'Tìm số tự nhiên $x$, biết:
$7x - x = 5^{21}:5^{19} + 3 \cdot 2^{2} - 7$', 'tu_luan', null, null, ngay_bat_dau + 9)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$x = 5$', '$6x = 5^{2} + 12 - 7 = 25 + 12 - 7 = 30 \Rightarrow x = 5$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 11 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Tìm số tự nhiên x' and de_bai = 'Tìm số tự nhiên $x$, biết:
$11x - 7x + x = 325$') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Tìm số tự nhiên x', 1, 'Tìm số tự nhiên $x$, biết:
$11x - 7x + x = 325$', 'tu_luan', null, null, ngay_bat_dau + 10)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$x = 65$', '$(11 - 7 + 1) \cdot x = 325 \Rightarrow 5x = 325 \Rightarrow x = 65$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 12 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Tìm số tự nhiên x' and de_bai = 'Tìm số tự nhiên $x$, biết:
$\left\lbrack (6x - 39):7 \right\rbrack \cdot 4 = 12$') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Tìm số tự nhiên x', 2, 'Tìm số tự nhiên $x$, biết:
$\left\lbrack (6x - 39):7 \right\rbrack \cdot 4 = 12$', 'tu_luan', null, null, ngay_bat_dau + 11)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$x = 10$', '$(6x - 39):7 = 12:4 = 3 \Rightarrow 6x - 39 = 21 \Rightarrow 6x = 60 \Rightarrow x = 10$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 13 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Tìm số tự nhiên x' and de_bai = 'Tìm số tự nhiên $x$, biết:
$(2x - 4) \cdot (3 - x) = 0$') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Tìm số tự nhiên x', 2, 'Tìm số tự nhiên $x$, biết:
$(2x - 4) \cdot (3 - x) = 0$', 'tu_luan', null, null, ngay_bat_dau + 12)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$x = 2$; $x = 3$', '$(2x - 4) \cdot (3 - x) = 0 \Rightarrow 2x - 4 = 0$ hoặc $3 - x = 0 \Rightarrow x = 2$ hoặc $x = 3$. Vậy $x \in \{ 2;3\}$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 14 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Tìm số tự nhiên x' and de_bai = 'Tìm số tự nhiên $x$, biết:
$\left( 3x - 2^{4} \right) \cdot 7^{3} = 2 \cdot 7^{4}$') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Tìm số tự nhiên x', 2, 'Tìm số tự nhiên $x$, biết:
$\left( 3x - 2^{4} \right) \cdot 7^{3} = 2 \cdot 7^{4}$', 'tu_luan', null, null, ngay_bat_dau + 13)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$x = 10$', '$3x - 2^{4} = 2 \cdot 7^{4}:7^{3} = 14 \Rightarrow 3x - 16 = 14 \Rightarrow 3x = 30 \Rightarrow x = 10$.');
    so_moi := so_moi + 1;
  end if;

  -- ================= DẤU HIỆU CHIA HẾT =================

  -- Câu 15 (trac_nghiem)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Dấu hiệu chia hết' and de_bai = 'Cho $\overline{630*}$ chia hết cho $5$ và $9$ thì $*$ là:') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Dấu hiệu chia hết', 1, 'Cho $\overline{630*}$ chia hết cho $5$ và $9$ thì $*$ là:', 'trac_nghiem', '["$9$", "$0$", "$5$", "$3$"]'::jsonb, null, ngay_bat_dau + 14)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'B', '$\overline{630*}\, \vdots \, 5 \Rightarrow * \in \{ 0;5\}$. $\overline{630*}\, \vdots \, 9 \Rightarrow (6 + 3 + 0 + *)\, \vdots \, 9 \Rightarrow (9 + *)\, \vdots \, 9 \Rightarrow * \in \{ 0;9\}$. Vậy $* = 0$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 16 (trac_nghiem)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Dấu hiệu chia hết' and de_bai = 'Khẳng định nào SAI trong các khẳng định sau đây?') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Dấu hiệu chia hết', 2, 'Khẳng định nào SAI trong các khẳng định sau đây?', 'trac_nghiem', '["$10^{7} - 1$ chia hết cho cả $3$ và $9$.", "$10^{7} + 5$ chia hết cho $3$ nhưng không chia hết cho $9$.", "$10^{8} + 2$ chia hết cho $9$.", "$10^{6} + 8$ chia hết cho cả $3$ và $9$."]'::jsonb, null, ngay_bat_dau + 15)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'C', '$10^{8} + 2 = 100\ldots 02$ có tổng các chữ số là $1 + 2 = 3$, không chia hết cho $9$. Các khẳng định còn lại đều đúng ($10^{7} - 1 = 9\, 999\, 999$; $10^{7} + 5$ có tổng các chữ số $6$; $10^{6} + 8$ có tổng các chữ số $9$).');
    so_moi := so_moi + 1;
  end if;

  -- ================= TÍNH CHẤT CHIA HẾT =================

  -- Câu 17 (dung_sai)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Tính chất chia hết' and de_bai = 'Xét tính đúng sai của các câu sau:') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Tính chất chia hết', 2, 'Xét tính đúng sai của các câu sau:', 'dung_sai', '["Tích của $2$ số tự nhiên liên tiếp luôn chia hết cho $2$.", "Tích của $3$ số tự nhiên liên tiếp thì chia hết cho $6$.", "Tích của $4$ số tự nhiên liên tiếp thì chia hết cho $5$.", "Tích của $4$ số tự nhiên liên tiếp thì chia hết cho $24$."]'::jsonb, null, ngay_bat_dau + 16)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'DDSD', 'a) Đúng: trong $2$ số tự nhiên liên tiếp luôn có một số chẵn.
b) Đúng: trong $3$ số tự nhiên liên tiếp có một số chia hết cho $2$ và một số chia hết cho $3$, mà $\text{ƯCLN}(2;3) = 1$ nên tích chia hết cho $6$.
c) Sai: chẳng hạn $1 \cdot 2 \cdot 3 \cdot 4 = 24$ không chia hết cho $5$.
d) Đúng: trong $4$ số tự nhiên liên tiếp có hai số chẵn liên tiếp (một số chia hết cho $4$) và có một số chia hết cho $3$, nên tích chia hết cho $2 \cdot 4 \cdot 3 = 24$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 18 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Tính chất chia hết' and de_bai = 'Cho $A = 7 + 7^{2} + 7^{3} + \cdots + 7^{35} + 7^{36}$.
$A$ là số chẵn hay số lẻ? Vì sao?') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Tính chất chia hết', 3, 'Cho $A = 7 + 7^{2} + 7^{3} + \cdots + 7^{35} + 7^{36}$.
$A$ là số chẵn hay số lẻ? Vì sao?', 'tu_luan', null, null, ngay_bat_dau + 17)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$A$ là số chẵn', '$A = 7 + 7^{2} + 7^{3} + \cdots + 7^{36}$ có $36$ số hạng.
Mỗi số hạng là số lẻ, $A$ là tổng của $36$ (số chẵn) số lẻ nên $A$ là số chẵn.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 19 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Tính chất chia hết' and de_bai = 'Cho $A = 7 + 7^{2} + 7^{3} + \cdots + 7^{35} + 7^{36}$.
$A$ là số nguyên tố hay hợp số? Vì sao?') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Tính chất chia hết', 3, 'Cho $A = 7 + 7^{2} + 7^{3} + \cdots + 7^{35} + 7^{36}$.
$A$ là số nguyên tố hay hợp số? Vì sao?', 'tu_luan', null, null, ngay_bat_dau + 18)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$A$ là hợp số', '$A = 7 + 7^{2} + 7^{3} + \cdots + 7^{36}$ có $36$ số hạng.
$A$ là số chẵn và $A > 2$ nên $A$ là hợp số.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 20 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Tính chất chia hết' and de_bai = 'Cho $A = 7 + 7^{2} + 7^{3} + \cdots + 7^{35} + 7^{36}$.
Tìm chữ số tận cùng của $A$.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Tính chất chia hết', 3, 'Cho $A = 7 + 7^{2} + 7^{3} + \cdots + 7^{35} + 7^{36}$.
Tìm chữ số tận cùng của $A$.', 'tu_luan', null, null, ngay_bat_dau + 19)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Chữ số tận cùng của $A$ là $0$', '$A = 7 + 7^{2} + 7^{3} + \cdots + 7^{36}$ có $36$ số hạng.
Nhóm $4$ số hạng liên tiếp (được $9$ nhóm):
$A = \left( 7 + 7^{2} + 7^{3} + 7^{4} \right) + 7^{4} \cdot \left( 7 + 7^{2} + 7^{3} + 7^{4} \right) + \cdots + 7^{32} \cdot \left( 7 + 7^{2} + 7^{3} + 7^{4} \right)$
$= 2800 \cdot \left( 1 + 7^{4} + \cdots + 7^{32} \right)$ (vì $7 + 49 + 343 + 2401 = 2800$).
Vậy $A$ có chữ số tận cùng là $0$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 21 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Tính chất chia hết' and de_bai = 'Cho $A = 7 + 7^{2} + 7^{3} + \cdots + 7^{35} + 7^{36}$.
Chứng minh $A\, \vdots \, 3$; $A\, \vdots \, 8$ và $A\, \vdots \, 19$.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Tính chất chia hết', 3, 'Cho $A = 7 + 7^{2} + 7^{3} + \cdots + 7^{35} + 7^{36}$.
Chứng minh $A\, \vdots \, 3$; $A\, \vdots \, 8$ và $A\, \vdots \, 19$.', 'tu_luan', null, null, ngay_bat_dau + 20)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Chứng minh $A$ chia hết cho $3$, $8$ và $19$', '$A = 7 + 7^{2} + 7^{3} + \cdots + 7^{36}$ có $36$ số hạng.
Chứng minh $A\, \vdots \, 3$ và $A\, \vdots \, 19$: nhóm $3$ số hạng liên tiếp (được $12$ nhóm):
$A = \left( 7 + 7^{2} + 7^{3} \right) + 7^{3} \cdot \left( 7 + 7^{2} + 7^{3} \right) + \cdots + 7^{33} \cdot \left( 7 + 7^{2} + 7^{3} \right) = 399 \cdot \left( 1 + 7^{3} + \cdots + 7^{33} \right)$.
Mà $399 = 3 \cdot 7 \cdot 19$ nên $A\, \vdots \, 3$ và $A\, \vdots \, 19$.
Chứng minh $A\, \vdots \, 8$: nhóm $2$ số hạng liên tiếp (được $18$ nhóm):
$A = \left( 7 + 7^{2} \right) + 7^{2} \cdot \left( 7 + 7^{2} \right) + \cdots + 7^{34} \cdot \left( 7 + 7^{2} \right) = 56 \cdot \left( 1 + 7^{2} + \cdots + 7^{34} \right)\, \vdots \, 8$ (vì $56 = 8 \cdot 7$).');
    so_moi := so_moi + 1;
  end if;

  -- Câu 22 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Tính chất chia hết' and de_bai = 'Cho $A = 3 + 3^{2} + 3^{3} + \cdots + 3^{30}$.
Chứng minh rằng $A\, \vdots \, 13$ và $A\, \vdots \, 52$.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Tính chất chia hết', 3, 'Cho $A = 3 + 3^{2} + 3^{3} + \cdots + 3^{30}$.
Chứng minh rằng $A\, \vdots \, 13$ và $A\, \vdots \, 52$.', 'tu_luan', null, null, ngay_bat_dau + 21)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Chứng minh $A$ chia hết cho $13$ và $52$', '$A = 3 + 3^{2} + 3^{3} + \cdots + 3^{30}$ có $30$ số hạng.
Chứng minh $A\, \vdots \, 13$: nhóm $3$ số hạng liên tiếp (được $10$ nhóm):
$A = \left( 3 + 3^{2} + 3^{3} \right) + \cdots + 3^{27} \cdot \left( 3 + 3^{2} + 3^{3} \right) = 39 \cdot \left( 1 + 3^{3} + \cdots + 3^{27} \right)\, \vdots \, 13$ (vì $39 = 3 \cdot 13$).
Chứng minh $A\, \vdots \, 52$: nhóm $6$ số hạng liên tiếp (được $5$ nhóm):
$A = \left( 3 + 3^{2} + \cdots + 3^{6} \right) + \cdots + 3^{24} \cdot \left( 3 + 3^{2} + \cdots + 3^{6} \right) = 1092 \cdot \left( 1 + 3^{6} + \cdots + 3^{24} \right)$.
Mà $1092 = 52 \cdot 21$ nên $A\, \vdots \, 52$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 23 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Tính chất chia hết' and de_bai = 'Cho $A = 3 + 3^{2} + 3^{3} + \cdots + 3^{30}$.
$A$ có phải là số chính phương không? Tại sao?') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Tính chất chia hết', 3, 'Cho $A = 3 + 3^{2} + 3^{3} + \cdots + 3^{30}$.
$A$ có phải là số chính phương không? Tại sao?', 'tu_luan', null, null, ngay_bat_dau + 22)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$A$ không phải là số chính phương', '$A = 3 + 3^{2} + 3^{3} + \cdots + 3^{30}$ có $30$ số hạng.
Ta có $3^{2} + 3^{3} + \cdots + 3^{30}\, \vdots \, 9$ nên $A = 3 + \left( 3^{2} + \cdots + 3^{30} \right)$ chia cho $9$ dư $3$.
Như vậy $A\, \vdots \, 3$ nhưng $A$ không chia hết cho $9$. Số chính phương chia hết cho số nguyên tố $3$ thì phải chia hết cho $3^{2} = 9$, nên $A$ không phải là số chính phương.');
    so_moi := so_moi + 1;
  end if;

  -- ================= SỐ NGUYÊN TỐ =================

  -- Câu 24 (trac_nghiem)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Số nguyên tố' and de_bai = 'Các ước nguyên tố $a$ của $18$ là:') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Số nguyên tố', 1, 'Các ước nguyên tố $a$ của $18$ là:', 'trac_nghiem', '["$a \\in \\{ 1;2;3;6;9;18\\}$", "$a \\in \\{ 1;3;9\\}$", "$a \\in \\{ 1;2;3\\}$", "$a \\in \\{ 2;3\\}$"]'::jsonb, null, ngay_bat_dau + 23)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'D', '$18 = 2 \cdot 3^{2}$ nên các ước nguyên tố của $18$ là $2$ và $3$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 25 (trac_nghiem)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Số nguyên tố' and de_bai = 'Tổng của hai số nguyên tố bằng $9$. Tích của hai số đó là:') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Số nguyên tố', 2, 'Tổng của hai số nguyên tố bằng $9$. Tích của hai số đó là:', 'trac_nghiem', '["$8$", "$14$", "$18$", "$20$"]'::jsonb, null, ngay_bat_dau + 24)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'B', 'Tổng hai số nguyên tố là số lẻ $9$ nên một trong hai số là $2$, số còn lại là $7$. Tích: $2 \cdot 7 = 14$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 26 (dung_sai)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Số nguyên tố' and de_bai = 'Cho các số: $M = 10^{100} + 5$; $A = \overline{11\ldots 1}$ (gồm $2010$ chữ số $1$); $B = \overline{33\ldots 3}$ (gồm $2009$ chữ số $3$); $C = 5 + 5^{2} + 5^{3} + \ldots + 5^{100}$.
 Xét tính đúng sai của các câu sau:') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Số nguyên tố', 3, 'Cho các số: $M = 10^{100} + 5$; $A = \overline{11\ldots 1}$ (gồm $2010$ chữ số $1$); $B = \overline{33\ldots 3}$ (gồm $2009$ chữ số $3$); $C = 5 + 5^{2} + 5^{3} + \ldots + 5^{100}$.
 Xét tính đúng sai của các câu sau:', 'dung_sai', '["Số $M = 10^{100} + 5$ là số nguyên tố.", "Số $C = 5 + 5^{2} + 5^{3} + \\ldots + 5^{100}$ là hợp số.", "Số $A = \\overline{11\\ldots 1}$ (gồm $2010$ chữ số $1$) là số nguyên tố.", "Số $B = \\overline{33\\ldots 3}$ (gồm $2009$ chữ số $3$) là hợp số."]'::jsonb, null, ngay_bat_dau + 25)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'SDSD', 'a) Sai: $M = 10^{100} + 5$ có tận cùng là $5$ nên chia hết cho $5$, mà $M > 5$ nên $M$ là hợp số.
b) Đúng: $C\, \vdots \, 5$ (mọi số hạng đều chia hết cho $5$) và $C > 5$ nên $C$ là hợp số.
c) Sai: $A$ có tổng các chữ số là $2010\, \vdots \, 3$ nên $A\, \vdots \, 3$, mà $A > 3$ nên $A$ là hợp số.
d) Đúng: $B = 3 \cdot \overline{11\ldots 1}$ ($2009$ chữ số $1$) nên $B\, \vdots \, 3$, mà $B > 3$ nên $B$ là hợp số.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 27 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Số nguyên tố' and de_bai = 'Tìm số nguyên tố $p$, $q$ sao cho:
$p + 2$ và $p + 10$ là số nguyên tố.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Số nguyên tố', 3, 'Tìm số nguyên tố $p$, $q$ sao cho:
$p + 2$ và $p + 10$ là số nguyên tố.', 'tu_luan', null, null, ngay_bat_dau + 26)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$p = 3$', '- $p = 2$: $p + 2 = 4$ là hợp số (loại).
- $p = 3$: $p + 2 = 5$ và $p + 10 = 13$ đều là số nguyên tố (thỏa mãn).
- $p > 3$: $p$ không chia hết cho $3$ nên $p = 3k + 1$ hoặc $p = 3k + 2$ ($k \in \mathbb{N}^{*}$).
Nếu $p = 3k + 1$ thì $p + 2 = 3k + 3 = 3(k + 1)\, \vdots \, 3$ và lớn hơn $3$, là hợp số (loại).
Nếu $p = 3k + 2$ thì $p + 10 = 3k + 12 = 3(k + 4)\, \vdots \, 3$ và lớn hơn $3$, là hợp số (loại).
Vậy $p = 3$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 28 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Số nguyên tố' and de_bai = 'Tìm số nguyên tố $p$, $q$ sao cho:
$q + 2$ và $q + 4$ là số nguyên tố.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Số nguyên tố', 3, 'Tìm số nguyên tố $p$, $q$ sao cho:
$q + 2$ và $q + 4$ là số nguyên tố.', 'tu_luan', null, null, ngay_bat_dau + 27)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$q = 3$', '- $q = 2$: $q + 2 = 4$ là hợp số (loại).
- $q = 3$: $q + 2 = 5$ và $q + 4 = 7$ đều là số nguyên tố (thỏa mãn).
- $q > 3$: nếu $q = 3k + 1$ thì $q + 2 = 3(k + 1)$ là hợp số; nếu $q = 3k + 2$ thì $q + 4 = 3(k + 2)$ là hợp số (loại).
Vậy $q = 3$.');
    so_moi := so_moi + 1;
  end if;

  -- ================= ƯỚC VÀ BỘI =================

  -- Câu 29 (trac_nghiem)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Ước và bội' and de_bai = 'Số $0$:') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Ước và bội', 1, 'Số $0$:', 'trac_nghiem', '["Là ước của bất kì số tự nhiên nào", "Là hợp số", "Là bội của mọi số tự nhiên khác $0$", "Là số nguyên tố"]'::jsonb, null, ngay_bat_dau + 28)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'C', 'Số $0$ chia hết cho mọi số tự nhiên khác $0$, nên $0$ là bội của mọi số tự nhiên khác $0$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 30 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Ước và bội' and de_bai = 'Tìm số nguyên $x$ sao cho: $x\, \vdots \, 25$ và $0 < x < 100$') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Ước và bội', 1, 'Tìm số nguyên $x$ sao cho: $x\, \vdots \, 25$ và $0 < x < 100$', 'tu_luan', null, null, ngay_bat_dau + 29)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$x \in \{25;50;75\}$', '$x \in \text{B}(25)$ và $0 < x < 100 \Rightarrow x \in \{ 25;50;75\}$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 31 (dung_sai)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Ước và bội' and de_bai = 'Cho số tự nhiên $n$.
 Xét tính đúng sai của các câu sau:') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Ước và bội', 2, 'Cho số tự nhiên $n$.
 Xét tính đúng sai của các câu sau:', 'dung_sai', '["$5\\, \\vdots \\,(n + 1)$ khi $n \\in \\{ 0;4\\}$.", "$5\\, \\vdots \\,(n + 1)$ khi $n \\in \\{ 1;5\\}$.", "$(5n + 14)\\, \\vdots \\,(n + 2)$ khi $n \\in \\{ 0;2\\}$.", "$(5n + 14)\\, \\vdots \\,(n + 2)$ khi $n \\in \\{ 1;2;4\\}$."]'::jsonb, null, ngay_bat_dau + 30)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'DSDS', 'a) Đúng: $5\, \vdots \,(n + 1) \Rightarrow n + 1 \in \{ 1;5\} \Rightarrow n \in \{ 0;4\}$.   b) Sai.
c) Đúng: $5n + 14 = 5(n + 2) + 4$ nên $4\, \vdots \,(n + 2)$. Vì $n + 2 \geq 2$ nên $n + 2 \in \{ 2;4\} \Rightarrow n \in \{ 0;2\}$.   d) Sai.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 32 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Ước và bội' and de_bai = 'Tìm số nguyên $x$ sao cho: $\left\lbrack 3(x + 1) + 25 \right\rbrack\, \vdots \, 5$ và $9 \leq x \leq 15$') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Ước và bội', 2, 'Tìm số nguyên $x$ sao cho: $\left\lbrack 3(x + 1) + 25 \right\rbrack\, \vdots \, 5$ và $9 \leq x \leq 15$', 'tu_luan', null, null, ngay_bat_dau + 31)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$x = 9$; $x = 14$', 'Vì $\left\lbrack 3(x + 1) + 25 \right\rbrack\, \vdots \, 5$ và $25\, \vdots \, 5$ nên $3(x + 1)\, \vdots \, 5 \Rightarrow (x + 1)\, \vdots \, 5$ (vì $\text{ƯCLN}(3;5) = 1$).
Vì $9 \leq x \leq 15$ nên $10 \leq x + 1 \leq 16 \Rightarrow x + 1 \in \{ 10;15\} \Rightarrow x \in \{ 9;14\}$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 33 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Ước và bội' and de_bai = 'Tìm số nguyên $x$ sao cho: $70\, \vdots \, x$; $84\, \vdots \, x$; $120\, \vdots \, x$') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Ước và bội', 2, 'Tìm số nguyên $x$ sao cho: $70\, \vdots \, x$; $84\, \vdots \, x$; $120\, \vdots \, x$', 'tu_luan', null, null, ngay_bat_dau + 32)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$x \in \{-2;-1;1;2\}$', '$x \in \text{ƯC}(70;84;120)$. $70 = 2 \cdot 5 \cdot 7$; $84 = 2^{2} \cdot 3 \cdot 7$; $120 = 2^{3} \cdot 3 \cdot 5 \Rightarrow \text{ƯCLN} = 2$.
Vậy $x \in \text{Ư}(2) = \{ - 2; - 1;1;2\}$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 34 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Ước và bội' and de_bai = 'Tìm số nguyên $x$ sao cho: $(2x + 3)\, \vdots \,(3x + 2)$') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Ước và bội', 3, 'Tìm số nguyên $x$ sao cho: $(2x + 3)\, \vdots \,(3x + 2)$', 'tu_luan', null, null, ngay_bat_dau + 33)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$x = -1$; $x = 1$', '$(2x + 3)\, \vdots \,(3x + 2) \Rightarrow 3(2x + 3)\, \vdots \,(3x + 2)$. Mà $3(2x + 3) = 6x + 9 = 2(3x + 2) + 5$ nên $5\, \vdots \,(3x + 2)$.
$\Rightarrow 3x + 2 \in \{ - 5; - 1;1;5\}$.
- $3x + 2 = - 5 \Rightarrow 3x = - 7$ (loại);   - $3x + 2 = - 1 \Rightarrow x = - 1$;
- $3x + 2 = 1 \Rightarrow 3x = - 1$ (loại);   - $3x + 2 = 5 \Rightarrow x = 1$.
Thử lại: $x = - 1$: $2x + 3 = 1$, $3x + 2 = - 1$, $1\, \vdots \,( - 1)$ (đúng); $x = 1$: $5\, \vdots \, 5$ (đúng). Vậy $x \in \{ - 1;1\}$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 35 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Ước và bội' and de_bai = 'Tìm số tự nhiên $n$ sao cho: $(2n + 15)\, \vdots \,(n - 1)$') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Ước và bội', 3, 'Tìm số tự nhiên $n$ sao cho: $(2n + 15)\, \vdots \,(n - 1)$', 'tu_luan', null, null, ngay_bat_dau + 34)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$n = 2$; $n = 18$', 'Điều kiện $n \geq 2$. $2n + 15 = 2(n - 1) + 17$ nên $17\, \vdots \,(n - 1) \Rightarrow n - 1 \in \{ 1;17\} \Rightarrow n \in \{ 2;18\}$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 36 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Ước và bội' and de_bai = 'Tìm số tự nhiên $n$ sao cho: $5n\, \vdots \,(n - 2)$') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Ước và bội', 3, 'Tìm số tự nhiên $n$ sao cho: $5n\, \vdots \,(n - 2)$', 'tu_luan', null, null, ngay_bat_dau + 35)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$n = 3$; $n = 4$; $n = 7$; $n = 12$', 'Điều kiện $n \geq 3$. $5n = 5(n - 2) + 10$ nên $10\, \vdots \,(n - 2) \Rightarrow n - 2 \in \{ 1;2;5;10\} \Rightarrow n \in \{ 3;4;7;12\}$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 37 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Ước và bội' and de_bai = 'Tìm số tự nhiên $n$ sao cho: $(n + 2)\, \vdots \,(2n - 1)$') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Ước và bội', 3, 'Tìm số tự nhiên $n$ sao cho: $(n + 2)\, \vdots \,(2n - 1)$', 'tu_luan', null, null, ngay_bat_dau + 36)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$n = 1$; $n = 3$', 'Điều kiện $n \geq 1$. $(n + 2)\, \vdots \,(2n - 1) \Rightarrow 2(n + 2)\, \vdots \,(2n - 1)$. Mà $2(n + 2) = (2n - 1) + 5$ nên $5\, \vdots \,(2n - 1)$.
$\Rightarrow 2n - 1 \in \{ 1;5\} \Rightarrow n \in \{ 1;3\}$. Thử lại: $n = 1$: $3\, \vdots \, 1$ (đúng); $n = 3$: $5\, \vdots \, 5$ (đúng). Vậy $n \in \{ 1;3\}$.');
    so_moi := so_moi + 1;
  end if;

  -- ================= ƯC VÀ ƯCLN =================

  -- Câu 38 (tra_loi_ngan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'ƯC và ƯCLN' and de_bai = 'Tìm số tự nhiên $x$, biết rằng: $126\, \vdots \, x$, $210\, \vdots \, x$ và $15 < x < 30$.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'ƯC và ƯCLN', 2, 'Tìm số tự nhiên $x$, biết rằng: $126\, \vdots \, x$, $210\, \vdots \, x$ và $15 < x < 30$.', 'tra_loi_ngan', null, null, ngay_bat_dau + 37)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '21', '$x \in \text{ƯC}(126;210)$. $126 = 2 \cdot 3^{2} \cdot 7$; $210 = 2 \cdot 3 \cdot 5 \cdot 7 \Rightarrow \text{ƯCLN}(126;210) = 2 \cdot 3 \cdot 7 = 42$.
$\text{ƯC}(126;210) = \text{Ư}(42) = \{ 1;2;3;6;7;14;21;42\}$. Vì $15 < x < 30$ nên $x = 21$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 39 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'ƯC và ƯCLN' and de_bai = 'Tìm số nguyên $x$ sao cho: $24\, \vdots \, x$; $36\, \vdots \, x$; $160\, \vdots \, x$ và $x$ lớn nhất') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'ƯC và ƯCLN', 2, 'Tìm số nguyên $x$ sao cho: $24\, \vdots \, x$; $36\, \vdots \, x$; $160\, \vdots \, x$ và $x$ lớn nhất', 'tu_luan', null, null, ngay_bat_dau + 38)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$x = 4$', '$x = \text{ƯCLN}(24;36;160)$. $24 = 2^{3} \cdot 3$; $36 = 2^{2} \cdot 3^{2}$; $160 = 2^{5} \cdot 5 \Rightarrow \text{ƯCLN} = 2^{2} = 4$. Vậy $x = 4$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 40 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'ƯC và ƯCLN' and de_bai = 'Một đám đất hình chữ nhật có chiều dài $52\,\text{m}$, chiều rộng $36\,\text{m}$. Người ta muốn chia đám đất đó ra thành những khoảnh hình vuông bằng nhau để trồng các loại rau. Tính độ dài lớn nhất của cạnh hình vuông.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'ƯC và ƯCLN', 2, 'Một đám đất hình chữ nhật có chiều dài $52\,\text{m}$, chiều rộng $36\,\text{m}$. Người ta muốn chia đám đất đó ra thành những khoảnh hình vuông bằng nhau để trồng các loại rau. Tính độ dài lớn nhất của cạnh hình vuông.', 'tu_luan', null, null, ngay_bat_dau + 39)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$4\,\text{m}$', 'Độ dài lớn nhất của cạnh hình vuông là $\text{ƯCLN}(52;36)$.
$52 = 2^{2} \cdot 13$; $36 = 2^{2} \cdot 3^{2} \Rightarrow \text{ƯCLN}(52;36) = 4$. Vậy cạnh hình vuông lớn nhất là $4\,\text{m}$.');
    so_moi := so_moi + 1;
  end if;

  -- ================= BC VÀ BCNN =================

  -- Câu 41 (tra_loi_ngan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'BC và BCNN' and de_bai = 'Có bao nhiêu số tự nhiên có ba chữ số là bội chung của $11$ và $12$?') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'BC và BCNN', 2, 'Có bao nhiêu số tự nhiên có ba chữ số là bội chung của $11$ và $12$?', 'tra_loi_ngan', null, null, ngay_bat_dau + 40)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '7', '$\text{BCNN}(11;12) = 132$ nên $\text{BC}(11;12) = \text{B}(132) = \{ 0;132;264;\ldots\}$.
Các số có ba chữ số: $132 \cdot k$ với $k = 1;2;\ldots;7$ (vì $132 \cdot 7 = 924$, $132 \cdot 8 = 1056$). Có $7$ số.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 42 (tra_loi_ngan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'BC và BCNN' and de_bai = 'Cho số tự nhiên $x$ biết $500 < x < 700$ và $(x + 10)\, \vdots \, 5$; $(x - 18)\, \vdots \, 6$; $(21 + x)\, \vdots \, 7$. Tìm $x$.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'BC và BCNN', 2, 'Cho số tự nhiên $x$ biết $500 < x < 700$ và $(x + 10)\, \vdots \, 5$; $(x - 18)\, \vdots \, 6$; $(21 + x)\, \vdots \, 7$. Tìm $x$.', 'tra_loi_ngan', null, null, ngay_bat_dau + 41)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '630', '$(x + 10)\, \vdots \, 5 \Rightarrow x\, \vdots \, 5$; $(x - 18)\, \vdots \, 6 \Rightarrow x\, \vdots \, 6$; $(21 + x)\, \vdots \, 7 \Rightarrow x\, \vdots \, 7$.
$\Rightarrow x \in \text{BC}(5;6;7) = \text{B}(210) = \{ 0;210;420;630;840;\ldots\}$. Vì $500 < x < 700$ nên $x = 630$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 43 (tra_loi_ngan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'BC và BCNN' and de_bai = 'Trong một đợt trồng cây, học sinh của lớp 6B đã trồng được một số cây. Số đó là số tự nhiên nhỏ nhất thỏa mãn chia $3$ dư $2$, chia $4$ dư $3$, chia $5$ dư $4$, chia $10$ dư $9$. Học sinh lớp 6B đã trồng được bao nhiêu cây?') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'BC và BCNN', 2, 'Trong một đợt trồng cây, học sinh của lớp 6B đã trồng được một số cây. Số đó là số tự nhiên nhỏ nhất thỏa mãn chia $3$ dư $2$, chia $4$ dư $3$, chia $5$ dư $4$, chia $10$ dư $9$. Học sinh lớp 6B đã trồng được bao nhiêu cây?', 'tra_loi_ngan', null, null, ngay_bat_dau + 42)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '59', 'Gọi số cây là $a$. Khi đó $a + 1$ chia hết cho $3$; $4$; $5$; $10$ nên $a + 1 \in \text{BC}(3;4;5;10)$.
$\text{BCNN}(3;4;5;10) = 60$. $a$ nhỏ nhất nên $a + 1 = 60 \Rightarrow a = 59$. Lớp 6B trồng được $59$ cây.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 44 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'BC và BCNN' and de_bai = 'Tìm số nguyên $x$ sao cho: $x\, \vdots \, 4$; $x\, \vdots \, 7$; $x\, \vdots \, 8$ và $x$ nhỏ nhất, $x > 0$') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'BC và BCNN', 2, 'Tìm số nguyên $x$ sao cho: $x\, \vdots \, 4$; $x\, \vdots \, 7$; $x\, \vdots \, 8$ và $x$ nhỏ nhất, $x > 0$', 'tu_luan', null, null, ngay_bat_dau + 43)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$x = 56$', '$x = \text{BCNN}(4;7;8)$. $4 = 2^{2}$; $7$; $8 = 2^{3} \Rightarrow \text{BCNN} = 2^{3} \cdot 7 = 56$. Vậy $x = 56$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 45 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'BC và BCNN' and de_bai = 'Một trường tổ chức cho khoảng từ $700$ đến $800$ học sinh đi tham quan bằng ô tô. Biết rằng số học sinh đi tham quan đó nếu xếp mỗi xe $30$ học sinh, $40$ học sinh hay $45$ học sinh đều vừa đủ, không thừa học sinh nào. Tính số học sinh của trường đi tham quan.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'BC và BCNN', 2, 'Một trường tổ chức cho khoảng từ $700$ đến $800$ học sinh đi tham quan bằng ô tô. Biết rằng số học sinh đi tham quan đó nếu xếp mỗi xe $30$ học sinh, $40$ học sinh hay $45$ học sinh đều vừa đủ, không thừa học sinh nào. Tính số học sinh của trường đi tham quan.', 'tu_luan', null, null, ngay_bat_dau + 44)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$720$ học sinh', 'Gọi số học sinh là $a$ ($700 \leq a \leq 800$). Khi đó $a \in \text{BC}(30;40;45)$.
$30 = 2 \cdot 3 \cdot 5$; $40 = 2^{3} \cdot 5$; $45 = 3^{2} \cdot 5 \Rightarrow \text{BCNN} = 2^{3} \cdot 3^{2} \cdot 5 = 360$.
$\text{BC}(30;40;45) = \{ 0;360;720;1080;\ldots\}$. Vì $700 \leq a \leq 800$ nên $a = 720$. Có $720$ học sinh đi tham quan.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 46 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'BC và BCNN' and de_bai = 'Có hai đội công nhân I và II. Mỗi công nhân đội I làm $24$ sản phẩm, mỗi công nhân đội II làm $20$ sản phẩm. Số sản phẩm hai đội làm bằng nhau. Tính số sản phẩm mỗi đội, biết số sản phẩm đó trong khoảng từ $100$ đến $210$.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'BC và BCNN', 2, 'Có hai đội công nhân I và II. Mỗi công nhân đội I làm $24$ sản phẩm, mỗi công nhân đội II làm $20$ sản phẩm. Số sản phẩm hai đội làm bằng nhau. Tính số sản phẩm mỗi đội, biết số sản phẩm đó trong khoảng từ $100$ đến $210$.', 'tu_luan', null, null, ngay_bat_dau + 45)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$120$ sản phẩm', 'Gọi số sản phẩm mỗi đội là $a$ ($100 \leq a \leq 210$). Khi đó $a \in \text{BC}(24;20)$.
$24 = 2^{3} \cdot 3$; $20 = 2^{2} \cdot 5 \Rightarrow \text{BCNN}(24;20) = 2^{3} \cdot 3 \cdot 5 = 120$.
$\text{BC}(24;20) = \{ 0;120;240;\ldots\}$. Vì $100 \leq a \leq 210$ nên $a = 120$. Mỗi đội làm $120$ sản phẩm.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 47 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'BC và BCNN' and de_bai = 'Hai bạn Tùng và Hải đều đến thư viện để đọc sách. Tùng cứ $8$ ngày đến thư viện một lần, Hải cứ $10$ ngày đến thư viện một lần. Lần đầu hai bạn vào thư viện cùng một ngày. Hỏi sau ít nhất bao nhiêu ngày thì hai bạn lại cùng đến thư viện?') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'BC và BCNN', 2, 'Hai bạn Tùng và Hải đều đến thư viện để đọc sách. Tùng cứ $8$ ngày đến thư viện một lần, Hải cứ $10$ ngày đến thư viện một lần. Lần đầu hai bạn vào thư viện cùng một ngày. Hỏi sau ít nhất bao nhiêu ngày thì hai bạn lại cùng đến thư viện?', 'tu_luan', null, null, ngay_bat_dau + 46)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$40$ ngày', 'Số ngày ít nhất để hai bạn lại cùng đến thư viện là $\text{BCNN}(8;10)$.
$8 = 2^{3}$; $10 = 2 \cdot 5 \Rightarrow \text{BCNN}(8;10) = 2^{3} \cdot 5 = 40$. Sau ít nhất $40$ ngày.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 48 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'BC và BCNN' and de_bai = 'Trường THCS A tổ chức cho học sinh khối 6 đi dã ngoại. Biết rằng nếu xếp mỗi xe $28$; $20$ hay $12$ học sinh đều thừa $3$ học sinh và số học sinh toàn khối 6 nằm trong khoảng từ $800$ đến $900$ em. Hỏi trường có tất cả bao nhiêu học sinh khối 6?') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'BC và BCNN', 3, 'Trường THCS A tổ chức cho học sinh khối 6 đi dã ngoại. Biết rằng nếu xếp mỗi xe $28$; $20$ hay $12$ học sinh đều thừa $3$ học sinh và số học sinh toàn khối 6 nằm trong khoảng từ $800$ đến $900$ em. Hỏi trường có tất cả bao nhiêu học sinh khối 6?', 'tu_luan', null, null, ngay_bat_dau + 47)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$843$ học sinh', 'Gọi số học sinh khối 6 là $a$ ($800 \leq a \leq 900$). Khi đó $a - 3 \in \text{BC}(28;20;12)$.
$28 = 2^{2} \cdot 7$; $20 = 2^{2} \cdot 5$; $12 = 2^{2} \cdot 3 \Rightarrow \text{BCNN} = 2^{2} \cdot 3 \cdot 5 \cdot 7 = 420$.
$a - 3 \in \{ 0;420;840;1260;\ldots\}$. Vì $797 \leq a - 3 \leq 897$ nên $a - 3 = 840 \Rightarrow a = 843$. Khối 6 có $843$ học sinh.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 49 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'BC và BCNN' and de_bai = 'Một trường THCS cho tất cả các em học sinh xếp hàng dưới sân trường để tập diễu hành. Nếu xếp mỗi hàng $40$; $45$ hay $60$ học sinh thì đều thừa $9$ học sinh. Nhưng nếu xếp mỗi hàng $27$ học sinh thì vừa đủ. Hỏi trường THCS đó có bao nhiêu học sinh, biết trường đó có không quá $1000$ học sinh.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'BC và BCNN', 3, 'Một trường THCS cho tất cả các em học sinh xếp hàng dưới sân trường để tập diễu hành. Nếu xếp mỗi hàng $40$; $45$ hay $60$ học sinh thì đều thừa $9$ học sinh. Nhưng nếu xếp mỗi hàng $27$ học sinh thì vừa đủ. Hỏi trường THCS đó có bao nhiêu học sinh, biết trường đó có không quá $1000$ học sinh.', 'tu_luan', null, null, ngay_bat_dau + 48)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$729$ học sinh', 'Gọi số học sinh là $a$ ($a \leq 1000$). Khi đó $a - 9 \in \text{BC}(40;45;60)$ và $a\, \vdots \, 27$.
$40 = 2^{3} \cdot 5$; $45 = 3^{2} \cdot 5$; $60 = 2^{2} \cdot 3 \cdot 5 \Rightarrow \text{BCNN} = 2^{3} \cdot 3^{2} \cdot 5 = 360$.
$a - 9 \in \{ 0;360;720\}$ (vì $a \leq 1000$) $\Rightarrow a \in \{ 9;369;729\}$.
Trong các số trên chỉ có $729 = 27 \cdot 27$ chia hết cho $27$. Vậy trường có $729$ học sinh.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 50 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'BC và BCNN' and de_bai = 'Số học sinh của một trường tham gia đồng diễn thể dục là một số có $3$ chữ số. Nếu xếp mỗi hàng $15$ em, $20$ em hay $25$ em đều thiếu $4$ em, nhưng khi xếp $32$ em thành một hàng thì vừa đủ. Hỏi có bao nhiêu học sinh tham gia đồng diễn thể dục?') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'BC và BCNN', 3, 'Số học sinh của một trường tham gia đồng diễn thể dục là một số có $3$ chữ số. Nếu xếp mỗi hàng $15$ em, $20$ em hay $25$ em đều thiếu $4$ em, nhưng khi xếp $32$ em thành một hàng thì vừa đủ. Hỏi có bao nhiêu học sinh tham gia đồng diễn thể dục?', 'tu_luan', null, null, ngay_bat_dau + 49)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$896$ học sinh', 'Gọi số học sinh là $a$ ($100 \leq a \leq 999$). Khi đó $a + 4 \in \text{BC}(15;20;25)$ và $a\, \vdots \, 32$.
$15 = 3 \cdot 5$; $20 = 2^{2} \cdot 5$; $25 = 5^{2} \Rightarrow \text{BCNN} = 2^{2} \cdot 3 \cdot 5^{2} = 300$.
$a + 4 \in \{ 300;600;900\} \Rightarrow a \in \{ 296;596;896\}$. Trong các số trên chỉ có $896 = 32 \cdot 28$ chia hết cho $32$.
Vậy có $896$ học sinh tham gia đồng diễn.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 51 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'BC và BCNN' and de_bai = 'Một cửa hàng muốn xếp một số cuốn sách vào các thùng. Nếu mỗi thùng xếp $10$ cuốn thì vừa hết, nếu mỗi thùng $15$ cuốn thì thừa $5$ cuốn, còn nếu xếp mỗi thùng $26$ cuốn thì thừa $16$ cuốn. Biết số sách là số lớn nhất nhưng không vượt quá $2000$ cuốn. Hỏi cửa hàng muốn xếp bao nhiêu cuốn sách?') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'BC và BCNN', 3, 'Một cửa hàng muốn xếp một số cuốn sách vào các thùng. Nếu mỗi thùng xếp $10$ cuốn thì vừa hết, nếu mỗi thùng $15$ cuốn thì thừa $5$ cuốn, còn nếu xếp mỗi thùng $26$ cuốn thì thừa $16$ cuốn. Biết số sách là số lớn nhất nhưng không vượt quá $2000$ cuốn. Hỏi cửa hàng muốn xếp bao nhiêu cuốn sách?', 'tu_luan', null, null, ngay_bat_dau + 50)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$1940$ cuốn sách', 'Gọi số sách là $a$ ($a \leq 2000$). Theo đề bài: $a\, \vdots \, 10$; $a$ chia $15$ dư $5$; $a$ chia $26$ dư $16$.
Suy ra $(a + 10)\, \vdots \, 10$; $(a + 10)\, \vdots \, 15$; $(a + 10)\, \vdots \, 26$, tức là $a + 10 \in \text{BC}(10;15;26)$.
$10 = 2 \cdot 5$; $15 = 3 \cdot 5$; $26 = 2 \cdot 13 \Rightarrow \text{BCNN} = 2 \cdot 3 \cdot 5 \cdot 13 = 390$.
$a + 10 \in \{ 390;780;1170;1560;1950;2340;\ldots\}$. Vì $a \leq 2000$ và $a$ lớn nhất nên $a + 10 = 1950 \Rightarrow a = 1940$.
Vậy cửa hàng muốn xếp $1940$ cuốn sách.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 52 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'BC và BCNN' and de_bai = 'Tìm số tự nhiên $a$ nhỏ nhất biết khi chia $a$ cho $5$; $7$; $9$ được số dư lần lượt là $3$; $4$; $5$.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'BC và BCNN', 3, 'Tìm số tự nhiên $a$ nhỏ nhất biết khi chia $a$ cho $5$; $7$; $9$ được số dư lần lượt là $3$; $4$; $5$.', 'tu_luan', null, null, ngay_bat_dau + 51)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$a = 158$', '$a$ chia $5$ dư $3$, chia $7$ dư $4$, chia $9$ dư $5$ nên $2a$ chia $5$ dư $6$ tức dư $1$; $2a$ chia $7$ dư $8$ tức dư $1$; $2a$ chia $9$ dư $10$ tức dư $1$.
$\Rightarrow 2a - 1 \in \text{BC}(5;7;9) = \text{B}(315) = \{ 315;945;\ldots\}$ ($2a - 1$ là số lẻ).
$a$ nhỏ nhất nên $2a - 1 = 315 \Rightarrow a = 158$.
Thử lại: $158 = 5 \cdot 31 + 3 = 7 \cdot 22 + 4 = 9 \cdot 17 + 5$ (đúng). Vậy $a = 158$.');
    so_moi := so_moi + 1;
  end if;

  -- ================= SỐ NGUYÊN =================

  -- Câu 53 (trac_nghiem)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Số nguyên' and de_bai = 'Kết quả phép tính $237 \cdot ( - 28) + 28 \cdot 137$ là:') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Số nguyên', 1, 'Kết quả phép tính $237 \cdot ( - 28) + 28 \cdot 137$ là:', 'trac_nghiem', '["$- 2800$", "$2800$", "$- 10472$", "Đáp án khác"]'::jsonb, null, ngay_bat_dau + 52)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'A', '$237 \cdot ( - 28) + 28 \cdot 137 = 28 \cdot (137 - 237) = 28 \cdot ( - 100) = - 2800$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 54 (trac_nghiem)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Số nguyên' and de_bai = 'Trong tập các số nguyên sau, tập hợp nào được sắp xếp theo thứ tự giảm dần?') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Số nguyên', 1, 'Trong tập các số nguyên sau, tập hợp nào được sắp xếp theo thứ tự giảm dần?', 'trac_nghiem', '["$\\{ 5;2;1;0; - 2; - 17\\}$", "$\\{ - 2; - 17;0;1;2;5\\}$", "$\\{ - 17; - 2;0;1;2;5\\}$", "$\\{ 0;1;2;5; - 17\\}$"]'::jsonb, null, ngay_bat_dau + 53)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'A', 'Thứ tự giảm dần: $5 > 2 > 1 > 0 > - 2 > - 17$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 55 (trac_nghiem)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Số nguyên' and de_bai = 'Tìm các số nguyên $x$ sao cho $- 3 < x \leq 2$.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Số nguyên', 1, 'Tìm các số nguyên $x$ sao cho $- 3 < x \leq 2$.', 'trac_nghiem', '["$x \\in \\{ - 2; - 1;1;2\\}$", "$x \\in \\{ - 3; - 2; - 1;0;1\\}$", "$x \\in \\{ - 3; - 2; - 1;0;1;2\\}$", "$x \\in \\{ - 2; - 1;0;1;2\\}$"]'::jsonb, null, ngay_bat_dau + 54)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'D', 'Các số nguyên $x$ thỏa mãn $- 3 < x \leq 2$ là $- 2; - 1;0;1;2$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 56 (trac_nghiem)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Số nguyên' and de_bai = 'Khi bỏ dấu ngoặc trong biểu thức số $2003 - (5 - 9 + 2002)$, ta được:') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Số nguyên', 1, 'Khi bỏ dấu ngoặc trong biểu thức số $2003 - (5 - 9 + 2002)$, ta được:', 'trac_nghiem', '["$2003 + 5 - 9 - 2002$", "$2003 + 5 + 9 + 2002$", "$2003 - 5 + 9 - 2002$", "$2003 - 5 + 9 + 2002$"]'::jsonb, null, ngay_bat_dau + 55)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'C', '$2003 - (5 - 9 + 2002) = 2003 - 5 + 9 - 2002$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 57 (trac_nghiem)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Số nguyên' and de_bai = 'Khẳng định nào sau đây là SAI?') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Số nguyên', 1, 'Khẳng định nào sau đây là SAI?', 'trac_nghiem', '["Tổng của hai số nguyên âm là một số nguyên âm.", "Mọi số nguyên âm đều bé hơn số $0$.", "Hai số nguyên đối nhau có tổng bằng $0$.", "Tổng hai số nguyên cùng dấu là một số nguyên dương."]'::jsonb, null, ngay_bat_dau + 56)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'D', 'Tổng hai số nguyên âm (cùng dấu) là số nguyên âm, nên khẳng định D sai.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 58 (trac_nghiem)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Số nguyên' and de_bai = 'Cho tập hợp $A = \{ - 3;2;0; - 1;5;7\}$. Viết tập hợp $B$ gồm các phần tử là số đối của các phần tử trong tập hợp $A$.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Số nguyên', 1, 'Cho tập hợp $A = \{ - 3;2;0; - 1;5;7\}$. Viết tập hợp $B$ gồm các phần tử là số đối của các phần tử trong tập hợp $A$.', 'trac_nghiem', '["$B = \\{ 3; - 2;0;1; - 5;7\\}$", "$B = \\{ 3; - 2;0; - 5; - 7\\}$", "$B = \\{ 3; - 2;0;1; - 5; - 7\\}$", "$B = \\{ - 3;2;0;1; - 5; - 7\\}$"]'::jsonb, null, ngay_bat_dau + 57)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'C', 'Số đối của $- 3;2;0; - 1;5;7$ lần lượt là $3; - 2;0;1; - 5; - 7$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 59 (dung_sai)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Số nguyên' and de_bai = 'Trong một ngày, nhiệt độ ở Mát-xcơ-va lúc $5$ giờ là $- 6^{\circ}\text{C}$, đến $10$ giờ tăng thêm $7^{\circ}\text{C}$, và lúc $12$ giờ tăng thêm tiếp $3^{\circ}\text{C}$.
 Xét tính đúng sai của các câu sau:') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Số nguyên', 1, 'Trong một ngày, nhiệt độ ở Mát-xcơ-va lúc $5$ giờ là $- 6^{\circ}\text{C}$, đến $10$ giờ tăng thêm $7^{\circ}\text{C}$, và lúc $12$ giờ tăng thêm tiếp $3^{\circ}\text{C}$.
 Xét tính đúng sai của các câu sau:', 'dung_sai', '["Nhiệt độ ở Mát-xcơ-va lúc $10$ giờ là $1^{\\circ}\\text{C}$.", "Nhiệt độ ở Mát-xcơ-va từ lúc $5$ giờ đến lúc $12$ giờ đã tăng thêm $10^{\\circ}\\text{C}$.", "Nhiệt độ ở Mát-xcơ-va lúc $12$ giờ là $4^{\\circ}\\text{C}$.", "Tại thời điểm $22$ giờ đêm, nhiệt độ ở Mát-xcơ-va giảm $15^{\\circ}\\text{C}$ so với thời điểm lúc $12$ giờ, nhiệt độ lúc đó là $- 12^{\\circ}\\text{C}$."]'::jsonb, null, ngay_bat_dau + 58)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'DDDS', 'Lúc $10$ giờ: $- 6 + 7 = 1\,\left(^{\circ}\text{C} \right)$. Lúc $12$ giờ: $1 + 3 = 4\,\left(^{\circ}\text{C} \right)$. Từ $5$ giờ đến $12$ giờ tăng $7 + 3 = 10\,\left(^{\circ}\text{C} \right)$. Lúc $22$ giờ: $4 - 15 = - 11\,\left(^{\circ}\text{C} \right)$.
a) Đúng.   b) Đúng.   c) Đúng.   d) Sai vì nhiệt độ lúc $22$ giờ là $- 11^{\circ}\text{C}$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 60 (tra_loi_ngan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Số nguyên' and de_bai = 'Tìm số nguyên $x$ biết $x + 3$ là số nguyên âm nhỏ nhất có hai chữ số.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Số nguyên', 1, 'Tìm số nguyên $x$ biết $x + 3$ là số nguyên âm nhỏ nhất có hai chữ số.', 'tra_loi_ngan', null, null, ngay_bat_dau + 59)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '-102', 'Số nguyên âm nhỏ nhất có hai chữ số là $- 99$. $x + 3 = - 99 \Rightarrow x = - 102$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 61 (tra_loi_ngan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Số nguyên' and de_bai = 'Một người nông dân mua một con bò giá $13$ triệu đồng, rồi bán đi với giá $15$ triệu đồng, sau đó mua lại giá $17$ triệu đồng rồi lại bán đi với giá $19$ triệu đồng. Người đó lãi bao nhiêu? (Đơn vị: triệu đồng)') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Số nguyên', 1, 'Một người nông dân mua một con bò giá $13$ triệu đồng, rồi bán đi với giá $15$ triệu đồng, sau đó mua lại giá $17$ triệu đồng rồi lại bán đi với giá $19$ triệu đồng. Người đó lãi bao nhiêu? (Đơn vị: triệu đồng)', 'tra_loi_ngan', null, null, ngay_bat_dau + 60)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '4', 'Lần thứ nhất lãi $15 - 13 = 2$ (triệu đồng); lần thứ hai lãi $19 - 17 = 2$ (triệu đồng). Tổng cộng lãi $4$ triệu đồng.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 62 (trac_nghiem)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Số nguyên' and de_bai = 'Một công nhân được trả lương theo sản phẩm, mỗi sản phẩm đúng tiêu chuẩn được trả $4\, 000$ đồng nhưng nếu sản phẩm chưa đạt sẽ bị trừ $2\, 000$ đồng. Sau một tháng công nhân đó làm được $1\, 900$ sản phẩm đúng tiêu chuẩn và $42$ sản phẩm chưa đạt. Tiền lương tháng này của công nhân đó là:') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Số nguyên', 2, 'Một công nhân được trả lương theo sản phẩm, mỗi sản phẩm đúng tiêu chuẩn được trả $4\, 000$ đồng nhưng nếu sản phẩm chưa đạt sẽ bị trừ $2\, 000$ đồng. Sau một tháng công nhân đó làm được $1\, 900$ sản phẩm đúng tiêu chuẩn và $42$ sản phẩm chưa đạt. Tiền lương tháng này của công nhân đó là:', 'trac_nghiem', '["$7\\, 600\\, 000$ đồng", "$7\\, 568\\, 000$ đồng", "$7\\, 516\\, 000$ đồng", "$7\\, 700\\, 000$ đồng"]'::jsonb, null, ngay_bat_dau + 61)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'C', 'Tiền lương: $1900 \cdot 4000 - 42 \cdot 2000 = 7\, 600\, 000 - 84\, 000 = 7\, 516\, 000$ (đồng).');
    so_moi := so_moi + 1;
  end if;

  -- Câu 63 (dung_sai)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Số nguyên' and de_bai = 'Ba bạn An, Bình, Cường chơi ném tiêu với các mức điểm có thể nhận được sau mỗi lần ném là $10$; $7$; $3$; $- 1$; $- 3$ điểm. Kết quả sau $5$ lần ném của mỗi bạn được ghi lại trong bảng sau:
An: $1$ lần $10$ điểm, $2$ lần $7$ điểm, $0$ lần $3$ điểm, $1$ lần $-1$ điểm, $1$ lần $-3$ điểm.
Bình: $2$ lần $10$ điểm, $0$ lần $7$ điểm, $1$ lần $3$ điểm, $0$ lần $-1$ điểm, $2$ lần $-3$ điểm.
Cường: $0$ lần $10$ điểm, $3$ lần $7$ điểm, $1$ lần $3$ điểm, $1$ lần $-1$ điểm, $0$ lần $-3$ điểm.
Xét tính đúng sai của các câu sau:') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Số nguyên', 2, 'Ba bạn An, Bình, Cường chơi ném tiêu với các mức điểm có thể nhận được sau mỗi lần ném là $10$; $7$; $3$; $- 1$; $- 3$ điểm. Kết quả sau $5$ lần ném của mỗi bạn được ghi lại trong bảng sau:
An: $1$ lần $10$ điểm, $2$ lần $7$ điểm, $0$ lần $3$ điểm, $1$ lần $-1$ điểm, $1$ lần $-3$ điểm.
Bình: $2$ lần $10$ điểm, $0$ lần $7$ điểm, $1$ lần $3$ điểm, $0$ lần $-1$ điểm, $2$ lần $-3$ điểm.
Cường: $0$ lần $10$ điểm, $3$ lần $7$ điểm, $1$ lần $3$ điểm, $1$ lần $-1$ điểm, $0$ lần $-3$ điểm.
Xét tính đúng sai của các câu sau:', 'dung_sai', '["An đạt $26$ điểm.", "An đạt nhiều hơn Bình $8$ điểm.", "Cường đạt điểm cao nhất.", "Tổng số điểm của ba bạn là một số chia hết cho $20$."]'::jsonb, null, ngay_bat_dau + 62)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'SSDD', 'Điểm của An: $1 \cdot 10 + 2 \cdot 7 + 0 \cdot 3 + 1 \cdot ( - 1) + 1 \cdot ( - 3) = 10 + 14 - 1 - 3 = 20$.
Điểm của Bình: $2 \cdot 10 + 1 \cdot 3 + 2 \cdot ( - 3) = 20 + 3 - 6 = 17$.
Điểm của Cường: $3 \cdot 7 + 1 \cdot 3 + 1 \cdot ( - 1) = 21 + 3 - 1 = 23$.
a) Sai.   b) Sai vì An hơn Bình $20 - 17 = 3$ điểm.   c) Đúng.   d) Đúng vì $20 + 17 + 23 = 60\, \vdots \, 20$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 64 (tra_loi_ngan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Số nguyên' and de_bai = 'Cho tập hợp $A = \{ 36;40; - 42\}$ và $B = \{ - 12;15\}$. Lập các tổng dạng $a + b$ với $a \in A$; $b \in B$. Số các tổng chia hết cho $3$ là bao nhiêu?') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Số nguyên', 2, 'Cho tập hợp $A = \{ 36;40; - 42\}$ và $B = \{ - 12;15\}$. Lập các tổng dạng $a + b$ với $a \in A$; $b \in B$. Số các tổng chia hết cho $3$ là bao nhiêu?', 'tra_loi_ngan', null, null, ngay_bat_dau + 63)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '4', 'Các tổng: $36 + ( - 12) = 24$; $36 + 15 = 51$; $40 + ( - 12) = 28$; $40 + 15 = 55$; $- 42 + ( - 12) = - 54$; $- 42 + 15 = - 27$.
Các tổng chia hết cho $3$ là $24$; $51$; $- 54$; $- 27$. Có $4$ tổng.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 65 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Số nguyên' and de_bai = 'Tính bằng cách hợp lí:
$24 \cdot (16 - 5) - 16 \cdot (24 - 5)$') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Số nguyên', 2, 'Tính bằng cách hợp lí:
$24 \cdot (16 - 5) - 16 \cdot (24 - 5)$', 'tu_luan', null, null, ngay_bat_dau + 64)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$-40$', '$24 \cdot (16 - 5) - 16 \cdot (24 - 5) = 24 \cdot 16 - 24 \cdot 5 - 16 \cdot 24 + 16 \cdot 5 = - 120 + 80 = - 40$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 66 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Số nguyên' and de_bai = 'Tính bằng cách hợp lí:
$29 \cdot (19 - 13) - 19 \cdot (29 - 13)$') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Số nguyên', 2, 'Tính bằng cách hợp lí:
$29 \cdot (19 - 13) - 19 \cdot (29 - 13)$', 'tu_luan', null, null, ngay_bat_dau + 65)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$-130$', '$29 \cdot (19 - 13) - 19 \cdot (29 - 13) = 29 \cdot 19 - 29 \cdot 13 - 19 \cdot 29 + 19 \cdot 13 = 13 \cdot (19 - 29) = - 130$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 67 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Số nguyên' and de_bai = 'Tính bằng cách hợp lí:
$31 \cdot ( - 18) + 31 \cdot ( - 81) - 31$') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Số nguyên', 2, 'Tính bằng cách hợp lí:
$31 \cdot ( - 18) + 31 \cdot ( - 81) - 31$', 'tu_luan', null, null, ngay_bat_dau + 66)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$-3100$', '$31 \cdot ( - 18) + 31 \cdot ( - 81) - 31 = 31 \cdot ( - 18 - 81 - 1) = 31 \cdot ( - 100) = - 3100$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 68 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Số nguyên' and de_bai = 'Tính bằng cách hợp lí:
$( - 12) \cdot 47 + ( - 12) \cdot 52 + ( - 12)$') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Số nguyên', 2, 'Tính bằng cách hợp lí:
$( - 12) \cdot 47 + ( - 12) \cdot 52 + ( - 12)$', 'tu_luan', null, null, ngay_bat_dau + 67)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$-1200$', '$( - 12) \cdot 47 + ( - 12) \cdot 52 + ( - 12) = ( - 12) \cdot (47 + 52 + 1) = ( - 12) \cdot 100 = - 1200$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 69 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Số nguyên' and de_bai = 'Tính bằng cách hợp lí:
$13 \cdot (23 + 22) - 3 \cdot (17 + 28)$') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Số nguyên', 2, 'Tính bằng cách hợp lí:
$13 \cdot (23 + 22) - 3 \cdot (17 + 28)$', 'tu_luan', null, null, ngay_bat_dau + 68)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$450$', '$13 \cdot (23 + 22) - 3 \cdot (17 + 28) = 13 \cdot 45 - 3 \cdot 45 = 45 \cdot (13 - 3) = 450$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 70 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Số nguyên' and de_bai = 'Tính bằng cách hợp lí:
$- 48 + 48 \cdot ( - 78) + 48 \cdot ( - 21)$') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Số nguyên', 2, 'Tính bằng cách hợp lí:
$- 48 + 48 \cdot ( - 78) + 48 \cdot ( - 21)$', 'tu_luan', null, null, ngay_bat_dau + 69)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$-4800$', '$- 48 + 48 \cdot ( - 78) + 48 \cdot ( - 21) = 48 \cdot ( - 1 - 78 - 21) = 48 \cdot ( - 100) = - 4800$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 71 (trac_nghiem)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Số nguyên' and de_bai = 'Giá trị của tổng $S = 1 + 2 - 3 - 4 + 5 + 6 - 7 - 8 + 9 + 10 - \ldots + 2018 - 2019 - 2020 + 2021$ là:') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Số nguyên', 3, 'Giá trị của tổng $S = 1 + 2 - 3 - 4 + 5 + 6 - 7 - 8 + 9 + 10 - \ldots + 2018 - 2019 - 2020 + 2021$ là:', 'trac_nghiem', '["$2020$", "$2021$", "$1$", "$- 1$"]'::jsonb, null, ngay_bat_dau + 70)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'C', 'Nhóm $4$ số hạng liên tiếp từ $1$ đến $2020$ (có $2020:4 = 505$ nhóm), mỗi nhóm có dạng $a + (a + 1) - (a + 2) - (a + 3) = - 4$.
$S = 505 \cdot ( - 4) + 2021 = - 2020 + 2021 = 1$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 72 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Số nguyên' and de_bai = 'Cho $31$ số nguyên trong đó tổng của $5$ số bất kì là một số dương. Chứng minh rằng tổng của $31$ số nguyên đó là một số dương.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Số nguyên', 3, 'Cho $31$ số nguyên trong đó tổng của $5$ số bất kì là một số dương. Chứng minh rằng tổng của $31$ số nguyên đó là một số dương.', 'tu_luan', null, null, ngay_bat_dau + 71)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Chứng minh tổng $31$ số là số dương', 'Trong $31$ số đã cho phải có ít nhất một số dương. Thật vậy, nếu tất cả $31$ số đều không dương thì tổng của $5$ số bất kì cũng không dương, trái với giả thiết.
Gọi số dương đó là $a$. Chia $30$ số còn lại thành $6$ nhóm, mỗi nhóm $5$ số. Theo giả thiết, tổng mỗi nhóm là số dương, nên tổng của $30$ số còn lại là số dương.
Vậy tổng của $31$ số $= a +$ (tổng $30$ số còn lại) là tổng của hai số dương, nên là số dương.');
    so_moi := so_moi + 1;
  end if;

  -- ================= TÌM SỐ NGUYÊN X =================

  -- Câu 73 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Tìm số nguyên x' and de_bai = 'Tìm số nguyên $x$ thỏa mãn:
$\left\lbrack 230 - (15 - 5x) \right\rbrack \cdot 3 = 390$') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Tìm số nguyên x', 2, 'Tìm số nguyên $x$ thỏa mãn:
$\left\lbrack 230 - (15 - 5x) \right\rbrack \cdot 3 = 390$', 'tu_luan', null, null, ngay_bat_dau + 72)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$x = -17$', '$230 - (15 - 5x) = 390:3 = 130 \Rightarrow 15 - 5x = 100 \Rightarrow 5x = - 85 \Rightarrow x = - 17$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 74 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Tìm số nguyên x' and de_bai = 'Tìm số nguyên $x$ thỏa mãn:
$345 - 5^{x - 3} = 14^{2} + 24$') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Tìm số nguyên x', 2, 'Tìm số nguyên $x$ thỏa mãn:
$345 - 5^{x - 3} = 14^{2} + 24$', 'tu_luan', null, null, ngay_bat_dau + 73)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$x = 6$', '$345 - 5^{x - 3} = 196 + 24 = 220 \Rightarrow 5^{x - 3} = 125 = 5^{3} \Rightarrow x - 3 = 3 \Rightarrow x = 6$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 75 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Tìm số nguyên x' and de_bai = 'Tìm số nguyên $x$ thỏa mãn:
$x - \left\lbrack 42 + ( - 28) \right\rbrack = - 8$') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Tìm số nguyên x', 2, 'Tìm số nguyên $x$ thỏa mãn:
$x - \left\lbrack 42 + ( - 28) \right\rbrack = - 8$', 'tu_luan', null, null, ngay_bat_dau + 74)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$x = 6$', '$x - 14 = - 8 \Rightarrow x = 6$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 76 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Tìm số nguyên x' and de_bai = 'Tìm số nguyên $x$ thỏa mãn:
$15 - x = 7 - ( - 2)$') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Tìm số nguyên x', 2, 'Tìm số nguyên $x$ thỏa mãn:
$15 - x = 7 - ( - 2)$', 'tu_luan', null, null, ngay_bat_dau + 75)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$x = 6$', '$15 - x = 9 \Rightarrow x = 6$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 77 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Tìm số nguyên x' and de_bai = 'Tìm số nguyên $x$ thỏa mãn:
$720:\left\lbrack 41 - (2x - 5) \right\rbrack = 2^{2} \cdot 5$') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Tìm số nguyên x', 2, 'Tìm số nguyên $x$ thỏa mãn:
$720:\left\lbrack 41 - (2x - 5) \right\rbrack = 2^{2} \cdot 5$', 'tu_luan', null, null, ngay_bat_dau + 76)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$x = 5$', '$41 - (2x - 5) = 720:20 = 36 \Rightarrow 2x - 5 = 5 \Rightarrow 2x = 10 \Rightarrow x = 5$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 78 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Tìm số nguyên x' and de_bai = 'Tìm số nguyên $x$ thỏa mãn:
$(2x - 1)^{3} = - 27$') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Tìm số nguyên x', 2, 'Tìm số nguyên $x$ thỏa mãn:
$(2x - 1)^{3} = - 27$', 'tu_luan', null, null, ngay_bat_dau + 77)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$x = -1$', '$(2x - 1)^{3} = - 27 = ( - 3)^{3} \Rightarrow 2x - 1 = - 3 \Rightarrow 2x = - 2 \Rightarrow x = - 1$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 79 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Tìm số nguyên x' and de_bai = 'Tìm số nguyên $x$ thỏa mãn:
$(x + 16)^{2} + 5^{2} = 106$') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Tìm số nguyên x', 2, 'Tìm số nguyên $x$ thỏa mãn:
$(x + 16)^{2} + 5^{2} = 106$', 'tu_luan', null, null, ngay_bat_dau + 78)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$x = -7$; $x = -25$', '$(x + 16)^{2} = 106 - 25 = 81 = 9^{2} = ( - 9)^{2}$.
- $x + 16 = 9 \Rightarrow x = - 7$;   - $x + 16 = - 9 \Rightarrow x = - 25$. Vậy $x \in \{ - 7; - 25\}$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 80 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Tìm số nguyên x' and de_bai = 'Tìm số nguyên $x$ thỏa mãn:
$1800:\left\lbrack \left( 3^{x} - 14 \right) + 23 \right\rbrack = 20$') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Tìm số nguyên x', 2, 'Tìm số nguyên $x$ thỏa mãn:
$1800:\left\lbrack \left( 3^{x} - 14 \right) + 23 \right\rbrack = 20$', 'tu_luan', null, null, ngay_bat_dau + 79)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$x = 4$', '$\left( 3^{x} - 14 \right) + 23 = 1800:20 = 90 \Rightarrow 3^{x} + 9 = 90 \Rightarrow 3^{x} = 81 = 3^{4} \Rightarrow x = 4$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 81 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Tìm số nguyên x' and de_bai = 'Tìm số nguyên $x$, $y$ biết:
$x + xy + y = 9$') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Tìm số nguyên x', 3, 'Tìm số nguyên $x$, $y$ biết:
$x + xy + y = 9$', 'tu_luan', null, null, ngay_bat_dau + 80)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$(x;y) \in \{(0;9);(1;4);(4;1);(9;0);(-2;-11);(-3;-6);(-6;-3);(-11;-2)\}$', '$x + xy + y = 9 \Rightarrow x(y + 1) + (y + 1) = 10 \Rightarrow (x + 1)(y + 1) = 10$.
$x + 1$: $1$; $2$; $5$; $10$; $- 1$; $- 2$; $- 5$; $- 10$
$y + 1$: $10$; $5$; $2$; $1$; $- 10$; $- 5$; $- 2$; $- 1$
$x$: $0$; $1$; $4$; $9$; $- 2$; $- 3$; $- 6$; $- 11$
$y$: $9$; $4$; $1$; $0$; $- 11$; $- 6$; $- 3$; $- 2$
Vậy $(x;y) \in \{(0;9);(1;4);(4;1);(9;0);( - 2; - 11);( - 3; - 6);( - 6; - 3);( - 11; - 2)\}$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 82 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Tìm số nguyên x' and de_bai = 'Tìm số nguyên $x$, $y$ biết:
$3x(y + 2) + y + 2 = 13$') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Tìm số nguyên x', 3, 'Tìm số nguyên $x$, $y$ biết:
$3x(y + 2) + y + 2 = 13$', 'tu_luan', null, null, ngay_bat_dau + 81)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$(x;y) \in \{(0;11);(4;-1)\}$', '$3x(y + 2) + (y + 2) = 13 \Rightarrow (3x + 1)(y + 2) = 13$.
$3x + 1 \in \text{Ư}(13) = \{ - 13; - 1;1;13\}$.
- $3x + 1 = - 13 \Rightarrow 3x = - 14$ (loại);   - $3x + 1 = - 1 \Rightarrow 3x = - 2$ (loại).
- $3x + 1 = 1$, $y + 2 = 13 \Rightarrow x = 0$, $y = 11$.
- $3x + 1 = 13$, $y + 2 = 1 \Rightarrow x = 4$, $y = - 1$.
Vậy $(x;y) \in \{(0;11);(4; - 1)\}$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 83 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Tìm số nguyên x' and de_bai = 'Tìm số nguyên $x$, $y$ biết:
$xy - x + 3y - 2 = 6$') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Tìm số nguyên x', 3, 'Tìm số nguyên $x$, $y$ biết:
$xy - x + 3y - 2 = 6$', 'tu_luan', null, null, ngay_bat_dau + 82)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$(x;y) \in \{(-2;6);(2;2);(-4;-4);(-8;0)\}$', '$xy - x + 3y - 2 = 6 \Rightarrow x(y - 1) + 3(y - 1) = 6 + 2 - 3 \Rightarrow (x + 3)(y - 1) = 5$.
$x + 3$: $1$; $5$; $- 1$; $- 5$
$y - 1$: $5$; $1$; $- 5$; $- 1$
$x$: $- 2$; $2$; $- 4$; $- 8$
$y$: $6$; $2$; $- 4$; $0$
Vậy $(x;y) \in \{( - 2;6);(2;2);( - 4; - 4);( - 8;0)\}$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 84 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Tìm số nguyên x' and de_bai = 'Tìm số nguyên $x$ biết $\left( x^{2} - 8 \right) \cdot \left( x^{2} - 15 \right) < 0$.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Tìm số nguyên x', 3, 'Tìm số nguyên $x$ biết $\left( x^{2} - 8 \right) \cdot \left( x^{2} - 15 \right) < 0$.', 'tu_luan', null, null, ngay_bat_dau + 83)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$x = -3$; $x = 3$', 'Vì $x^{2} - 8 > x^{2} - 15$ nên $\left( x^{2} - 8 \right) \cdot \left( x^{2} - 15 \right) < 0$ khi và chỉ khi $x^{2} - 8 > 0$ và $x^{2} - 15 < 0$, tức là $8 < x^{2} < 15$.
Mà $x^{2}$ là số chính phương nên $x^{2} = 9 \Rightarrow x \in \{ - 3;3\}$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 85 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Tìm số nguyên x' and de_bai = 'Tìm số nguyên $x$, $y$ biết: $36 - y^{2} = 8 \cdot (x - 15)^{2}$.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Tìm số nguyên x', 3, 'Tìm số nguyên $x$, $y$ biết: $36 - y^{2} = 8 \cdot (x - 15)^{2}$.', 'tu_luan', null, null, ngay_bat_dau + 84)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$(x;y) \in \{(15;6);(15;-6);(13;2);(13;-2);(17;2);(17;-2)\}$', 'Vì $y^{2} \geq 0$ nên $8 \cdot (x - 15)^{2} = 36 - y^{2} \leq 36 \Rightarrow (x - 15)^{2} \leq 4$. Mà $(x - 15)^{2}$ là số chính phương nên $(x - 15)^{2} \in \{ 0;1;4\}$.
- $(x - 15)^{2} = 0 \Rightarrow x = 15$, $y^{2} = 36 \Rightarrow y \in \{ - 6;6\}$.
- $(x - 15)^{2} = 1 \Rightarrow y^{2} = 28$, không là số chính phương (loại).
- $(x - 15)^{2} = 4 \Rightarrow x \in \{ 13;17\}$, $y^{2} = 36 - 32 = 4 \Rightarrow y \in \{ - 2;2\}$.
Vậy $(x;y) \in \{(15;6);(15; - 6);(13;2);(13; - 2);(17;2);(17; - 2)\}$.');
    so_moi := so_moi + 1;
  end if;

  -- ================= CHU VI VÀ DIỆN TÍCH =================

  -- Câu 86 (trac_nghiem)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Chu vi và diện tích' and de_bai = 'Tính diện tích hình vuông biết diện tích hình vuông bằng diện tích hình chữ nhật có chiều dài bằng $30\,\text{cm}$ và chiều rộng bằng $20\,\text{cm}$.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Chu vi và diện tích', 1, 'Tính diện tích hình vuông biết diện tích hình vuông bằng diện tích hình chữ nhật có chiều dài bằng $30\,\text{cm}$ và chiều rộng bằng $20\,\text{cm}$.', 'trac_nghiem', '["$300\\,\\text{cm}^{2}$", "$400\\,\\text{cm}^{2}$", "$500\\,\\text{cm}^{2}$", "$600\\,\\text{cm}^{2}$"]'::jsonb, null, ngay_bat_dau + 85)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'D', '$S = 30 \cdot 20 = 600\,\left( \text{cm}^{2} \right)$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 87 (trac_nghiem)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Chu vi và diện tích' and de_bai = 'Hình chữ nhật có diện tích là $24\,\text{cm}^{2}$, chiều dài là $8\,\text{cm}$. Chu vi hình chữ nhật đó là:') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Chu vi và diện tích', 1, 'Hình chữ nhật có diện tích là $24\,\text{cm}^{2}$, chiều dài là $8\,\text{cm}$. Chu vi hình chữ nhật đó là:', 'trac_nghiem', '["$11\\,\\text{cm}$", "$20\\,\\text{cm}$", "$22\\,\\text{cm}$", "$16\\,\\text{cm}$"]'::jsonb, null, ngay_bat_dau + 86)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'C', 'Chiều rộng: $24:8 = 3\,\left( \text{cm} \right)$. Chu vi: $2 \cdot (8 + 3) = 22\,\left( \text{cm} \right)$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 88 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Chu vi và diện tích' and de_bai = 'Tính chu vi và diện tích của hình sau: Hình chữ nhật có chiều dài bằng $20\,\text{cm}$ và chiều rộng bằng $12\,\text{cm}$.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Chu vi và diện tích', 1, 'Tính chu vi và diện tích của hình sau: Hình chữ nhật có chiều dài bằng $20\,\text{cm}$ và chiều rộng bằng $12\,\text{cm}$.', 'tu_luan', null, null, ngay_bat_dau + 87)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Chu vi $64\,\text{cm}$; diện tích $240\,\text{cm}^{2}$', 'Chu vi: $2 \cdot (20 + 12) = 64\,\left( \text{cm} \right)$. Diện tích: $20 \cdot 12 = 240\,\left( \text{cm}^{2} \right)$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 89 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Chu vi và diện tích' and de_bai = 'Tính chu vi và diện tích của hình sau: Hình vuông có cạnh bằng $5\,\text{cm}$.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Chu vi và diện tích', 1, 'Tính chu vi và diện tích của hình sau: Hình vuông có cạnh bằng $5\,\text{cm}$.', 'tu_luan', null, null, ngay_bat_dau + 88)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Chu vi $20\,\text{cm}$; diện tích $25\,\text{cm}^{2}$', 'Chu vi: $4 \cdot 5 = 20\,\left( \text{cm} \right)$. Diện tích: $5 \cdot 5 = 25\,\left( \text{cm}^{2} \right)$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 90 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Chu vi và diện tích' and de_bai = 'Một phòng họp hình chữ nhật có chiều dài $24\,\text{m}$, chiều rộng $10\,\text{m}$. Biết rằng cứ mỗi $6\,\text{m}^{2}$ người ta xếp vào đó $4$ cái ghế sao cho đều nhau và kín phòng họp.
Tính diện tích phòng họp.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Chu vi và diện tích', 1, 'Một phòng họp hình chữ nhật có chiều dài $24\,\text{m}$, chiều rộng $10\,\text{m}$. Biết rằng cứ mỗi $6\,\text{m}^{2}$ người ta xếp vào đó $4$ cái ghế sao cho đều nhau và kín phòng họp.
Tính diện tích phòng họp.', 'tu_luan', null, null, ngay_bat_dau + 89)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$240\,\text{m}^{2}$', 'Diện tích phòng họp: $24 \cdot 10 = 240\,\left( \text{m}^{2} \right)$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 91 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Chu vi và diện tích' and de_bai = 'Một phòng họp hình chữ nhật có chiều dài $24\,\text{m}$, chiều rộng $10\,\text{m}$. Biết rằng cứ mỗi $6\,\text{m}^{2}$ người ta xếp vào đó $4$ cái ghế sao cho đều nhau và kín phòng họp.
Hỏi phòng đó có bao nhiêu ghế?') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Chu vi và diện tích', 1, 'Một phòng họp hình chữ nhật có chiều dài $24\,\text{m}$, chiều rộng $10\,\text{m}$. Biết rằng cứ mỗi $6\,\text{m}^{2}$ người ta xếp vào đó $4$ cái ghế sao cho đều nhau và kín phòng họp.
Hỏi phòng đó có bao nhiêu ghế?', 'tu_luan', null, null, ngay_bat_dau + 90)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$160$ cái ghế', 'Số phần $6\,\text{m}^{2}$: $240:6 = 40$. Số ghế: $40 \cdot 4 = 160$ (cái).');
    so_moi := so_moi + 1;
  end if;

  -- Câu 92 (trac_nghiem)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Chu vi và diện tích' and de_bai = 'Hình thang cân $PQRS$ có độ dài đáy $PQ = 20\,\text{cm}$, đáy $RS$ ngắn hơn đáy $PQ$ là $12\,\text{cm}$, độ dài cạnh bên $PS$ bằng một nửa độ dài đáy $PQ$. Chu vi của hình thang $PQRS$ là:') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Chu vi và diện tích', 2, 'Hình thang cân $PQRS$ có độ dài đáy $PQ = 20\,\text{cm}$, đáy $RS$ ngắn hơn đáy $PQ$ là $12\,\text{cm}$, độ dài cạnh bên $PS$ bằng một nửa độ dài đáy $PQ$. Chu vi của hình thang $PQRS$ là:', 'trac_nghiem', '["$46\\,\\text{cm}$", "$44\\,\\text{cm}$", "$40\\,\\text{cm}$", "$48\\,\\text{cm}$"]'::jsonb, null, ngay_bat_dau + 91)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'D', '$RS = 20 - 12 = 8\,\left( \text{cm} \right)$; $PS = QR = 20:2 = 10\,\left( \text{cm} \right)$. Chu vi: $20 + 8 + 10 + 10 = 48\,\left( \text{cm} \right)$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 93 (trac_nghiem)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Chu vi và diện tích' and de_bai = 'Cho các hình bình hành $ABCD$, $FBCE$, $AFED$ (hình vẽ). Tính diện tích hình bình hành $FBCE$ biết diện tích hình bình hành $ABCD$ là $48\,\text{cm}^{2}$ và độ dài cạnh $DC$ gấp $3$ lần độ dài cạnh $EC$.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Chu vi và diện tích', 2, 'Cho các hình bình hành $ABCD$, $FBCE$, $AFED$ (hình vẽ). Tính diện tích hình bình hành $FBCE$ biết diện tích hình bình hành $ABCD$ là $48\,\text{cm}^{2}$ và độ dài cạnh $DC$ gấp $3$ lần độ dài cạnh $EC$.', 'trac_nghiem', '["$12\\,\\text{cm}^{2}$", "$14\\,\\text{cm}^{2}$", "$10\\,\\text{cm}^{2}$", "$16\\,\\text{cm}^{2}$"]'::jsonb, 'anh hinh-de/ck1-6-cau17.png', ngay_bat_dau + 92)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'D', 'Hai hình bình hành $ABCD$ và $FBCE$ có cùng chiều cao, đáy $EC = \frac{1}{3}DC$ nên $S_{FBCE} = \frac{1}{3}S_{ABCD} = 48:3 = 16\,\left( \text{cm}^{2} \right)$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 94 (trac_nghiem)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Chu vi và diện tích' and de_bai = 'Trong một bản thiết kế nội thất, kỹ sư cần ốp gỗ cho một phần tường có dạng hình bình hành. Trên bản vẽ tỉ lệ $1:50$, hình bình hành có đáy dài $6\,\text{cm}$ và chiều cao $4\,\text{cm}$. Hỏi diện tích thật của phần tường đó là bao nhiêu mét vuông?') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Chu vi và diện tích', 2, 'Trong một bản thiết kế nội thất, kỹ sư cần ốp gỗ cho một phần tường có dạng hình bình hành. Trên bản vẽ tỉ lệ $1:50$, hình bình hành có đáy dài $6\,\text{cm}$ và chiều cao $4\,\text{cm}$. Hỏi diện tích thật của phần tường đó là bao nhiêu mét vuông?', 'trac_nghiem', '["$6\\,\\text{m}^{2}$", "$48\\,\\text{m}^{2}$", "$24\\,\\text{m}^{2}$", "$30\\,\\text{m}^{2}$"]'::jsonb, null, ngay_bat_dau + 93)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'A', 'Đáy thật: $6 \cdot 50 = 300\,\text{cm} = 3\,\text{m}$; chiều cao thật: $4 \cdot 50 = 200\,\text{cm} = 2\,\text{m}$. Diện tích thật: $3 \cdot 2 = 6\,\left( \text{m}^{2} \right)$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 95 (dung_sai)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Chu vi và diện tích' and de_bai = 'Một cửa hàng lát gạch một nền nhà hình chữ nhật dài $12\,\text{m}$, rộng $6\,\text{m}$ bằng gạch vuông cạnh $\text{0,6}\,\text{m}$. Xét tính đúng sai các câu sau:') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Chu vi và diện tích', 2, 'Một cửa hàng lát gạch một nền nhà hình chữ nhật dài $12\,\text{m}$, rộng $6\,\text{m}$ bằng gạch vuông cạnh $\text{0,6}\,\text{m}$. Xét tính đúng sai các câu sau:', 'dung_sai', '["Diện tích nền nhà là $72\\,\\text{m}^{2}$.", "Diện tích mỗi viên gạch là $\\text{0,36}\\,\\text{m}^{2}$.", "Số viên gạch cần ít nhất là $200$ viên.", "Nếu mua đúng $200$ viên thì có dư $8$ viên sau khi lát."]'::jsonb, null, ngay_bat_dau + 94)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'DDDS', 'a) Đúng: $12 \cdot 6 = 72\,\left( \text{m}^{2} \right)$.   b) Đúng: $\text{0,6} \cdot \text{0,6} = \text{0,36}\,\left( \text{m}^{2} \right)$.
c) Đúng: chiều dài lát $12:\text{0,6} = 20$ viên, chiều rộng lát $6:\text{0,6} = 10$ viên, cần $20 \cdot 10 = 200$ viên.   d) Sai vì lát vừa đủ $200$ viên, không dư.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 96 (dung_sai)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Chu vi và diện tích' and de_bai = 'Cho mảnh đất hình thang như hình vẽ.
 Xét tính đúng sai của các câu sau:') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Chu vi và diện tích', 2, 'Cho mảnh đất hình thang như hình vẽ.
 Xét tính đúng sai của các câu sau:', 'dung_sai', '["Diện tích của mảnh đất hình thang trên là $78\\,\\text{m}^{2}$.", "Nếu người ta rào xung quanh mảnh đất bằng lưới cao $2\\,\\text{m}$ (rào kín cả chu vi) thì cần $156\\,\\text{m}^{2}$ lưới.", "Người ta trồng hoa cả khu vườn, nếu mỗi mét vuông trồng được $2$ cây hoa thì trồng được tất cả $156$ cây.", "Nếu giá trồng $1\\,\\text{m}^{2}$ hoa là $20\\, 000$ đồng thì chi phí trồng hoa là $3\\, 120\\, 000$ đồng."]'::jsonb, 'anh hinh-de/ck1-6-cau29.png', ngay_bat_dau + 95)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'DSDS', 'Mảnh đất là hình thang có hai đáy $9\,\text{m}$, $17\,\text{m}$, chiều cao $6\,\text{m}$, cạnh bên $10\,\text{m}$.
a) Đúng: $S = \frac{(9 + 17) \cdot 6}{2} = 78\,\left( \text{m}^{2} \right)$.
b) Sai: chu vi mảnh đất là $9 + 10 + 17 + 6 = 42\,\left( \text{m} \right)$, lưới cao $2\,\text{m}$ nên diện tích lưới cần là $42 \cdot 2 = 84\,\left( \text{m}^{2} \right)$, không phải $156\,\text{m}^{2}$.
c) Đúng: $78 \cdot 2 = 156$ (cây).
d) Sai: chi phí là $78 \cdot 20\, 000 = 1\, 560\, 000$ (đồng).');
    so_moi := so_moi + 1;
  end if;

  -- Câu 97 (tra_loi_ngan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Chu vi và diện tích' and de_bai = 'Một bức tường có dạng hình chữ nhật. Trên bản vẽ tỉ lệ $1:100$, bức tường có chiều dài $8\,\text{cm}$ và chiều rộng $3\,\text{cm}$. Hỏi diện tích thật của bức tường đó là bao nhiêu mét vuông?') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Chu vi và diện tích', 2, 'Một bức tường có dạng hình chữ nhật. Trên bản vẽ tỉ lệ $1:100$, bức tường có chiều dài $8\,\text{cm}$ và chiều rộng $3\,\text{cm}$. Hỏi diện tích thật của bức tường đó là bao nhiêu mét vuông?', 'tra_loi_ngan', null, null, ngay_bat_dau + 96)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '24', 'Chiều dài thật: $8 \cdot 100 = 800\,\text{cm} = 8\,\text{m}$; chiều rộng thật: $3 \cdot 100 = 300\,\text{cm} = 3\,\text{m}$. Diện tích thật: $8 \cdot 3 = 24\,\left( \text{m}^{2} \right)$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 98 (tra_loi_ngan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Chu vi và diện tích' and de_bai = 'Tiệm bánh cần thiết kế một chiếc hộp vuông vừa khít để đựng một chiếc bánh pizza tròn có bán kính $15\,\text{cm}$. Hỏi diện tích nhỏ nhất (đơn vị $\text{cm}^{2}$) của mặt đáy hộp vuông đó là bao nhiêu?') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Chu vi và diện tích', 2, 'Tiệm bánh cần thiết kế một chiếc hộp vuông vừa khít để đựng một chiếc bánh pizza tròn có bán kính $15\,\text{cm}$. Hỏi diện tích nhỏ nhất (đơn vị $\text{cm}^{2}$) của mặt đáy hộp vuông đó là bao nhiêu?', 'tra_loi_ngan', null, 'anh hinh-de/ck1-6-cau38.png', ngay_bat_dau + 97)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '900', 'Hộp vuông vừa khít thì cạnh hộp bằng đường kính bánh: $2 \cdot 15 = 30\,\left( \text{cm} \right)$. Diện tích đáy hộp nhỏ nhất: $30 \cdot 30 = 900\,\left( \text{cm}^{2} \right)$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 99 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Chu vi và diện tích' and de_bai = 'Tính chu vi và diện tích của hình sau: Hình thang cân có hai đáy là $4\,\text{cm}$ và $10\,\text{cm}$, chiều cao bằng $4\,\text{cm}$, cạnh bên bằng $5\,\text{cm}$.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Chu vi và diện tích', 2, 'Tính chu vi và diện tích của hình sau: Hình thang cân có hai đáy là $4\,\text{cm}$ và $10\,\text{cm}$, chiều cao bằng $4\,\text{cm}$, cạnh bên bằng $5\,\text{cm}$.', 'tu_luan', null, null, ngay_bat_dau + 98)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Chu vi $24\,\text{cm}$; diện tích $28\,\text{cm}^{2}$', 'Chu vi: $4 + 10 + 5 + 5 = 24\,\left( \text{cm} \right)$. Diện tích: $\frac{(4 + 10) \cdot 4}{2} = 28\,\left( \text{cm}^{2} \right)$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 100 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Chu vi và diện tích' and de_bai = 'Tính chu vi và diện tích của hình sau: Hình thoi có cạnh $5\,\text{dm}$, độ dài hai đường chéo là $60\,\text{cm}$ và $80\,\text{cm}$.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Chu vi và diện tích', 2, 'Tính chu vi và diện tích của hình sau: Hình thoi có cạnh $5\,\text{dm}$, độ dài hai đường chéo là $60\,\text{cm}$ và $80\,\text{cm}$.', 'tu_luan', null, null, ngay_bat_dau + 99)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Chu vi $200\,\text{cm}$; diện tích $2400\,\text{cm}^{2}$', 'Đổi $5\,\text{dm} = 50\,\text{cm}$. Chu vi: $4 \cdot 50 = 200\,\left( \text{cm} \right)$. Diện tích: $\frac{60 \cdot 80}{2} = 2400\,\left( \text{cm}^{2} \right)$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 101 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Chu vi và diện tích' and de_bai = 'Tính chu vi và diện tích của hình sau: Hình bình hành có độ dài hai cạnh là $12\,\text{cm}$ và $16\,\text{cm}$, chiều cao ứng với cạnh $16\,\text{cm}$ là $10\,\text{cm}$.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Chu vi và diện tích', 2, 'Tính chu vi và diện tích của hình sau: Hình bình hành có độ dài hai cạnh là $12\,\text{cm}$ và $16\,\text{cm}$, chiều cao ứng với cạnh $16\,\text{cm}$ là $10\,\text{cm}$.', 'tu_luan', null, null, ngay_bat_dau + 100)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Chu vi $56\,\text{cm}$; diện tích $160\,\text{cm}^{2}$', 'Chu vi: $2 \cdot (12 + 16) = 56\,\left( \text{cm} \right)$. Diện tích: $16 \cdot 10 = 160\,\left( \text{cm}^{2} \right)$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 102 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Chu vi và diện tích' and de_bai = 'Một thửa ruộng hình thang có các kích thước như hình dưới. Biết năng suất lúa là $2\,\text{kg}/\text{m}^{2}$.
Tính diện tích thửa ruộng.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Chu vi và diện tích', 2, 'Một thửa ruộng hình thang có các kích thước như hình dưới. Biết năng suất lúa là $2\,\text{kg}/\text{m}^{2}$.
Tính diện tích thửa ruộng.', 'tu_luan', null, 'anh hinh-de/ck1-6-bai16.png', ngay_bat_dau + 101)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$414\,\text{m}^{2}$', 'Diện tích thửa ruộng: $\frac{(20 + 26) \cdot 18}{2} = 414\,\left( \text{m}^{2} \right)$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 103 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Chu vi và diện tích' and de_bai = 'Một thửa ruộng hình thang có các kích thước như hình dưới. Biết năng suất lúa là $2\,\text{kg}/\text{m}^{2}$.
Hỏi thửa ruộng cho sản lượng là bao nhiêu ki-lô-gam lúa?') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Chu vi và diện tích', 2, 'Một thửa ruộng hình thang có các kích thước như hình dưới. Biết năng suất lúa là $2\,\text{kg}/\text{m}^{2}$.
Hỏi thửa ruộng cho sản lượng là bao nhiêu ki-lô-gam lúa?', 'tu_luan', null, 'anh hinh-de/ck1-6-bai16.png', ngay_bat_dau + 102)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$828\,\text{kg}$', 'Sản lượng lúa: $414 \cdot 2 = 828\,\left( \text{kg} \right)$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 104 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Chu vi và diện tích' and de_bai = 'Một mảnh vườn hình thoi có độ dài hai đường chéo là $9\,\text{m}$ và $6\,\text{m}$. Ở giữa vườn người ta xây một bể cá hình vuông có độ dài mỗi cạnh là $2\,\text{m}$, phần còn lại để trồng hoa. Tính diện tích phần vườn trồng hoa.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Chu vi và diện tích', 2, 'Một mảnh vườn hình thoi có độ dài hai đường chéo là $9\,\text{m}$ và $6\,\text{m}$. Ở giữa vườn người ta xây một bể cá hình vuông có độ dài mỗi cạnh là $2\,\text{m}$, phần còn lại để trồng hoa. Tính diện tích phần vườn trồng hoa.', 'tu_luan', null, null, ngay_bat_dau + 103)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$23\,\text{m}^{2}$', 'Diện tích mảnh vườn hình thoi: $\frac{9 \cdot 6}{2} = 27\,\left( \text{m}^{2} \right)$.
Diện tích bể cá: $2 \cdot 2 = 4\,\left( \text{m}^{2} \right)$.
Diện tích phần trồng hoa: $27 - 4 = 23\,\left( \text{m}^{2} \right)$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 105 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Chu vi và diện tích' and de_bai = 'Một thửa ruộng hình thang có diện tích là $1155\,\text{m}^{2}$ và có đáy bé kém đáy lớn $33\,\text{m}$. Người ta kéo dài đáy bé thêm $20\,\text{m}$ và kéo dài đáy lớn thêm $5\,\text{m}$ về cùng một phía để được hình thang mới. Diện tích hình thang mới này bằng diện tích của một hình chữ nhật có chiều rộng là $30\,\text{m}$ và chiều dài $51\,\text{m}$. Hãy tính đáy bé, đáy lớn của thửa ruộng ban đầu.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Chu vi và diện tích', 3, 'Một thửa ruộng hình thang có diện tích là $1155\,\text{m}^{2}$ và có đáy bé kém đáy lớn $33\,\text{m}$. Người ta kéo dài đáy bé thêm $20\,\text{m}$ và kéo dài đáy lớn thêm $5\,\text{m}$ về cùng một phía để được hình thang mới. Diện tích hình thang mới này bằng diện tích của một hình chữ nhật có chiều rộng là $30\,\text{m}$ và chiều dài $51\,\text{m}$. Hãy tính đáy bé, đáy lớn của thửa ruộng ban đầu.', 'tu_luan', null, null, ngay_bat_dau + 104)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Đáy bé $22\,\text{m}$; đáy lớn $55\,\text{m}$', 'Diện tích hình thang mới: $30 \cdot 51 = 1530\,\left( \text{m}^{2} \right)$.
Diện tích tăng thêm: $1530 - 1155 = 375\,\left( \text{m}^{2} \right)$. Phần tăng thêm là hình thang có hai đáy $20\,\text{m}$, $5\,\text{m}$ và có chiều cao bằng chiều cao $h$ của thửa ruộng.
$\frac{(20 + 5) \cdot h}{2} = 375 \Rightarrow h = 375 \cdot 2:25 = 30\,\left( \text{m} \right)$.
Tổng hai đáy ban đầu: $1155 \cdot 2:30 = 77\,\left( \text{m} \right)$.
Đáy bé: $(77 - 33):2 = 22\,\left( \text{m} \right)$. Đáy lớn: $22 + 33 = 55\,\left( \text{m} \right)$.');
    so_moi := so_moi + 1;
  end if;

  -- ================= TÍNH ĐỐI XỨNG =================

  -- Câu 106 (trac_nghiem)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Tính đối xứng' and de_bai = 'Trong các hình sau, hình nào có trục đối xứng?') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Tính đối xứng', 1, 'Trong các hình sau, hình nào có trục đối xứng?', 'trac_nghiem', '["Hình a, b, c", "Hình a, b, d", "Hình a, c, d", "Hình b, c, d"]'::jsonb, 'anh hinh-de/ck1-6-cau19.png', ngay_bat_dau + 105)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'A', 'Hình thoi (a), hình thang cân (b), hình chữ nhật (c) có trục đối xứng; hình bình hành (d) không có.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 107 (trac_nghiem)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Tính đối xứng' and de_bai = 'Trong các hình sau, hình nào có tâm đối xứng?') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Tính đối xứng', 1, 'Trong các hình sau, hình nào có tâm đối xứng?', 'trac_nghiem', '["Hình 1, 2, 3", "Hình 1, 4, 5", "Hình 1, 3, 4", "Hình 2, 4, 5"]'::jsonb, 'anh hinh-de/ck1-6-cau20.png', ngay_bat_dau + 106)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'B', 'Hình vuông (1), lục giác đều (4), hình bình hành (5) có tâm đối xứng; tam giác đều (2) và hình thang cân (3) không có.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 108 (trac_nghiem)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Tính đối xứng' and de_bai = 'Mỗi hình dưới đây vẽ những đường nét chính của một công trình kiến trúc biểu tượng nổi tiếng trên thế giới. Hình nào không có trục đối xứng?') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Tính đối xứng', 1, 'Mỗi hình dưới đây vẽ những đường nét chính của một công trình kiến trúc biểu tượng nổi tiếng trên thế giới. Hình nào không có trục đối xứng?', 'trac_nghiem', '["Hình 1", "Hình 2", "Hình 3", "Hình 4"]'::jsonb, 'anh hinh-de/ck1-6-cau21.png', ngay_bat_dau + 107)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'C', 'Hình 3 (nhà thờ Thánh Basil) có các mái vòm hai bên không giống nhau nên không có trục đối xứng.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 109 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Tính đối xứng' and de_bai = 'Vẽ hình sau (không cần nêu cách vẽ), xác định tâm đối xứng, trục đối xứng (nếu có) của hình đó: Hình tam giác đều $ABC$ có cạnh là $3\,\text{cm}$.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Tính đối xứng', 2, 'Vẽ hình sau (không cần nêu cách vẽ), xác định tâm đối xứng, trục đối xứng (nếu có) của hình đó: Hình tam giác đều $ABC$ có cạnh là $3\,\text{cm}$.', 'tu_luan', null, null, ngay_bat_dau + 108)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$3$ trục đối xứng, không có tâm đối xứng', 'Tam giác đều $ABC$: có $3$ trục đối xứng (là các đường thẳng đi qua một đỉnh và trung điểm cạnh đối diện); không có tâm đối xứng.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 110 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Tính đối xứng' and de_bai = 'Vẽ hình sau (không cần nêu cách vẽ), xác định tâm đối xứng, trục đối xứng (nếu có) của hình đó: Hình vuông $ABCD$ có cạnh bằng $4\,\text{cm}$.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Tính đối xứng', 2, 'Vẽ hình sau (không cần nêu cách vẽ), xác định tâm đối xứng, trục đối xứng (nếu có) của hình đó: Hình vuông $ABCD$ có cạnh bằng $4\,\text{cm}$.', 'tu_luan', null, null, ngay_bat_dau + 109)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$4$ trục đối xứng, có tâm đối xứng là giao điểm hai đường chéo', 'Hình vuông $ABCD$: có $4$ trục đối xứng (hai đường chéo $AC$, $BD$ và hai đường thẳng đi qua trung điểm hai cặp cạnh đối); tâm đối xứng là giao điểm $O$ của hai đường chéo.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 111 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Tính đối xứng' and de_bai = 'Vẽ hình sau (không cần nêu cách vẽ), xác định tâm đối xứng, trục đối xứng (nếu có) của hình đó: Hình chữ nhật $MNPQ$ có chiều dài $MN = 8\,\text{cm}$, chiều rộng $NP = 6\,\text{cm}$.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Tính đối xứng', 2, 'Vẽ hình sau (không cần nêu cách vẽ), xác định tâm đối xứng, trục đối xứng (nếu có) của hình đó: Hình chữ nhật $MNPQ$ có chiều dài $MN = 8\,\text{cm}$, chiều rộng $NP = 6\,\text{cm}$.', 'tu_luan', null, null, ngay_bat_dau + 110)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$2$ trục đối xứng, có tâm đối xứng là giao điểm hai đường chéo', 'Hình chữ nhật $MNPQ$: có $2$ trục đối xứng (hai đường thẳng đi qua trung điểm hai cặp cạnh đối); tâm đối xứng là giao điểm $O$ của hai đường chéo $MP$ và $NQ$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 112 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Tính đối xứng' and de_bai = 'Vẽ hình sau (không cần nêu cách vẽ), xác định tâm đối xứng, trục đối xứng (nếu có) của hình đó: Hình thoi $EFGH$ có $EF = 3\,\text{cm}$, $EG = 5\,\text{cm}$.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Tính đối xứng', 2, 'Vẽ hình sau (không cần nêu cách vẽ), xác định tâm đối xứng, trục đối xứng (nếu có) của hình đó: Hình thoi $EFGH$ có $EF = 3\,\text{cm}$, $EG = 5\,\text{cm}$.', 'tu_luan', null, null, ngay_bat_dau + 111)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$2$ trục đối xứng là hai đường chéo, có tâm đối xứng là giao điểm hai đường chéo', 'Hình thoi $EFGH$: có $2$ trục đối xứng là hai đường chéo $EG$ và $FH$; tâm đối xứng là giao điểm $O$ của hai đường chéo.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 113 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Tính đối xứng' and de_bai = 'Vẽ hình sau (không cần nêu cách vẽ), xác định tâm đối xứng, trục đối xứng (nếu có) của hình đó: Hình bình hành $GHIK$ có $GH = 3\,\text{cm}$, $HI = 5\,\text{cm}$, $GI = 7\,\text{cm}$.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Tính đối xứng', 2, 'Vẽ hình sau (không cần nêu cách vẽ), xác định tâm đối xứng, trục đối xứng (nếu có) của hình đó: Hình bình hành $GHIK$ có $GH = 3\,\text{cm}$, $HI = 5\,\text{cm}$, $GI = 7\,\text{cm}$.', 'tu_luan', null, null, ngay_bat_dau + 112)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Không có trục đối xứng, có tâm đối xứng là giao điểm hai đường chéo', 'Hình bình hành $GHIK$: không có trục đối xứng; tâm đối xứng là giao điểm $O$ của hai đường chéo $GI$ và $HK$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 114 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 6 and chu_de = 'Tính đối xứng' and de_bai = 'Vẽ hình sau (không cần nêu cách vẽ), xác định tâm đối xứng, trục đối xứng (nếu có) của hình đó: Hình thang cân $ABCD$ có hai đáy lần lượt bằng $4\,\text{cm}$ và $6\,\text{cm}$, chiều cao là $3\,\text{cm}$.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (6, 'Tính đối xứng', 2, 'Vẽ hình sau (không cần nêu cách vẽ), xác định tâm đối xứng, trục đối xứng (nếu có) của hình đó: Hình thang cân $ABCD$ có hai đáy lần lượt bằng $4\,\text{cm}$ và $6\,\text{cm}$, chiều cao là $3\,\text{cm}$.', 'tu_luan', null, null, ngay_bat_dau + 113)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$1$ trục đối xứng, không có tâm đối xứng', 'Hình thang cân $ABCD$ (đáy $AB = 4\,\text{cm}$, $CD = 6\,\text{cm}$): có $1$ trục đối xứng là đường thẳng đi qua trung điểm hai đáy; không có tâm đối xứng.');
    so_moi := so_moi + 1;
  end if;

  raise notice 'Đã thêm % câu mới (câu đã có thì bỏ qua).', so_moi;
end $$;

-- Kiểm tra: số câu lớp 6 theo từng chủ đề
select chu_de as "Chủ đề", count(*) as "Số câu", min(ngay_dang) as "Từ ngày", max(ngay_dang) as "Đến ngày"
from public.problems where khoi_lop = 6 and ngay_dang is not null
group by chu_de order by min(ngay_dang);
