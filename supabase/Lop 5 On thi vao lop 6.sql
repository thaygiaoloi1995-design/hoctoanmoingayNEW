-- =====================================================================
-- HỌC TOÁN MỖI NGÀY · Lớp 5 CLC · Ôn thi vào lớp 6 THCS chất lượng cao
-- 238 câu tự luận có lời giải · 13 chủ đề (từ 16 chủ đề của tài liệu)
--
-- File này CÓ ĐÁP ÁN: chỉ dán vào Supabase > SQL Editor > Run.
-- KHÔNG đưa file này lên GitHub.
-- Trước khi chạy: đưa 15 ảnh l5-*.png vào thư mục hinh-de trên GitHub.
-- Chạy lại nhiều lần cũng không bị trùng câu.
--
-- NGÀY ĐĂNG: câu thứ nhất đăng ngày ở dòng "ngay_bat_dau", mỗi câu sau
-- lùi thêm 1 ngày. Muốn đổi thì sửa ngày ở dòng có chữ  <-- SỬA NGÀY
-- =====================================================================

do $$
declare
  ngay_bat_dau date := '2026-12-11';   -- <-- SỬA NGÀY (năm-tháng-ngày)
  p_id bigint;
  so_moi int := 0;
begin

  -- ================= SỐ TỰ NHIÊN VÀ CÁC PHÉP TÍNH =================

  -- Câu 1 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Số tự nhiên và các phép tính' and de_bai = 'Từ $1$ đến $2021$ có bao nhiêu số lẻ? Bao nhiêu số chẵn? Tổng các số lẻ và tổng các số chẵn hơn kém nhau bao nhiêu đơn vị?') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Số tự nhiên và các phép tính', 1, 'Từ $1$ đến $2021$ có bao nhiêu số lẻ? Bao nhiêu số chẵn? Tổng các số lẻ và tổng các số chẵn hơn kém nhau bao nhiêu đơn vị?', 'tu_luan', null, null, ngay_bat_dau + 0)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'tổng các số lẻ hơn tổng các số chẵn: $1010 \times 1 + 1 = 1011$ (đơn vị).', 'Từ $1$ đến $2021$ có $2021$ số. Dãy bắt đầu bằng số lẻ và kết thúc bằng số lẻ nên số lẻ nhiều hơn số chẵn $1$ số.
Số các số lẻ: $(2021 + 1):2 = 1011$ (số). Số các số chẵn: $2021 - 1011 = 1010$ (số).
Ghép mỗi số chẵn với số lẻ liền sau nó: $(3 - 2) + (5 - 4) + \ldots + (2021 - 2020)$ có $1010$ cặp, mỗi cặp hơn $1$ đơn vị; ngoài ra còn số lẻ $1$.
Vậy tổng các số lẻ hơn tổng các số chẵn: $1010 \times 1 + 1 = 1011$ (đơn vị).');
    so_moi := so_moi + 1;
  end if;

  -- Câu 2 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Số tự nhiên và các phép tính' and de_bai = 'Tìm số tự nhiên có hai chữ số biết rằng số đó gấp $8$ lần tổng các chữ số của nó.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Số tự nhiên và các phép tính', 1, 'Tìm số tự nhiên có hai chữ số biết rằng số đó gấp $8$ lần tổng các chữ số của nó.', 'tu_luan', null, null, ngay_bat_dau + 1)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'số cần tìm là $72$. (Thử lại: $72 = 8 \times (7 + 2)$.)', 'Gọi số cần tìm là $\overline{ab}$ ($a \neq 0$; $a,b$ là các chữ số). Theo đề bài:
$\overline{ab} = 8 \times (a + b) \Rightarrow 10 \times a + b = 8 \times a + 8 \times b \Rightarrow 2 \times a = 7 \times b$.
Vì $2 \times a \leq 18$ và $2 \times a$ chẵn, $7 \times b$ chia hết cho $7$ nên $2 \times a = 14$, $7 \times b = 14$ (loại trường hợp $a = b = 0$) $\Rightarrow a = 7$; $b = 2$.
Vậy số cần tìm là $72$. (Thử lại: $72 = 8 \times (7 + 2)$.)');
    so_moi := so_moi + 1;
  end if;

  -- Câu 3 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Số tự nhiên và các phép tính' and de_bai = 'Không thực hiện phép tính, hãy tìm $x$: $192 - x = 192 - 37$') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Số tự nhiên và các phép tính', 1, 'Không thực hiện phép tính, hãy tìm $x$: $192 - x = 192 - 37$', 'tu_luan', null, null, ngay_bat_dau + 2)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$192 - x = 192 - 37$. Hai hiệu bằng nhau, có cùng số bị trừ nên số trừ bằng nhau: $x = 37$.', '$192 - x = 192 - 37$. Hai hiệu bằng nhau, có cùng số bị trừ nên số trừ bằng nhau: $x = 37$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 4 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Số tự nhiên và các phép tính' and de_bai = 'Không thực hiện phép tính, hãy tìm $x$: $x - 467 = 2021 - 467$.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Số tự nhiên và các phép tính', 1, 'Không thực hiện phép tính, hãy tìm $x$: $x - 467 = 2021 - 467$.', 'tu_luan', null, null, ngay_bat_dau + 3)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$x - 467 = 2021 - 467$. Hai hiệu bằng nhau, có cùng số trừ nên số bị trừ bằng nhau: $x = 2021$.', '$x - 467 = 2021 - 467$. Hai hiệu bằng nhau, có cùng số trừ nên số bị trừ bằng nhau: $x = 2021$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 5 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Số tự nhiên và các phép tính' and de_bai = 'So sánh $A$ với $B$ biết: $A = 73 \times 73$ và $B = 72 \times 74$.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Số tự nhiên và các phép tính', 1, 'So sánh $A$ với $B$ biết: $A = 73 \times 73$ và $B = 72 \times 74$.', 'tu_luan', null, null, ngay_bat_dau + 4)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Vì $73 > 72$ nên $A > B$ ($A$ hơn $B$ đúng $1$ đơn vị).', '$A = 73 \times 73 = 73 \times (72 + 1) = 73 \times 72 + 73$.
$B = 72 \times 74 = 72 \times (73 + 1) = 72 \times 73 + 72$.
Vì $73 > 72$ nên $A > B$ ($A$ hơn $B$ đúng $1$ đơn vị).');
    so_moi := so_moi + 1;
  end if;

  -- Câu 6 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Số tự nhiên và các phép tính' and de_bai = 'Cho $A = 1 \times 2 + 2 \times 3 + 3 \times 4 + \ldots + 19 \times 20$. Tính $A \times 3$.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Số tự nhiên và các phép tính', 2, 'Cho $A = 1 \times 2 + 2 \times 3 + 3 \times 4 + \ldots + 19 \times 20$. Tính $A \times 3$.', 'tu_luan', null, null, ngay_bat_dau + 5)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$A \times 3 = 19 \times 20 \times 21 = 7980$.', 'Nhân mỗi số hạng với $3$ và tách $3$ thành hiệu của hai số:
$1 \times 2 \times 3 = 1 \times 2 \times 3$
$2 \times 3 \times 3 = 2 \times 3 \times (4 - 1) = 2 \times 3 \times 4 - 1 \times 2 \times 3$
$3 \times 4 \times 3 = 3 \times 4 \times (5 - 2) = 3 \times 4 \times 5 - 2 \times 3 \times 4$
$\ldots$
$19 \times 20 \times 3 = 19 \times 20 \times (21 - 18) = 19 \times 20 \times 21 - 18 \times 19 \times 20$
Cộng vế với vế, các số hạng triệt tiêu nhau, ta được:
$A \times 3 = 19 \times 20 \times 21 = 7980$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 7 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Số tự nhiên và các phép tính' and de_bai = 'Từ $1975$ đến $2900$ có bao nhiêu số lẻ, bao nhiêu số chẵn? Bao nhiêu số có chữ số tận cùng là $3$?') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Số tự nhiên và các phép tính', 1, 'Từ $1975$ đến $2900$ có bao nhiêu số lẻ, bao nhiêu số chẵn? Bao nhiêu số có chữ số tận cùng là $3$?', 'tu_luan', null, null, ngay_bat_dau + 6)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Các số có tận cùng là $3$: $1983;1993;\ldots;2893$, có $(2893 - 1983):10 + 1 = 92$ (số).', 'Từ $1975$ đến $2900$ có $2900 - 1975 + 1 = 926$ (số).
Dãy bắt đầu bằng số lẻ, kết thúc bằng số chẵn nên số lẻ bằng số chẵn: $926:2 = 463$ (số lẻ) và $463$ (số chẵn).
Các số có tận cùng là $3$: $1983;1993;\ldots;2893$, có $(2893 - 1983):10 + 1 = 92$ (số).');
    so_moi := so_moi + 1;
  end if;

  -- Câu 8 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Số tự nhiên và các phép tính' and de_bai = 'Không thực hiện phép tính. Tìm số tự nhiên $x$ biết: $x - 2021 = 2022 - 2021$') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Số tự nhiên và các phép tính', 1, 'Không thực hiện phép tính. Tìm số tự nhiên $x$ biết: $x - 2021 = 2022 - 2021$', 'tu_luan', null, null, ngay_bat_dau + 7)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$x - 2021 = 2022 - 2021$. Hai hiệu bằng nhau, có cùng số trừ nên $x = 2022$.', '$x - 2021 = 2022 - 2021$. Hai hiệu bằng nhau, có cùng số trừ nên $x = 2022$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 9 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Số tự nhiên và các phép tính' and de_bai = 'Không thực hiện phép tính. Tìm số tự nhiên $x$ biết: $999 + x = 99 + 999$.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Số tự nhiên và các phép tính', 1, 'Không thực hiện phép tính. Tìm số tự nhiên $x$ biết: $999 + x = 99 + 999$.', 'tu_luan', null, null, ngay_bat_dau + 8)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$999 + x = 99 + 999 = 999 + 99$. Hai tổng bằng nhau, có chung số hạng $999$ nên $x = 99$.', '$999 + x = 99 + 999 = 999 + 99$. Hai tổng bằng nhau, có chung số hạng $999$ nên $x = 99$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 10 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Số tự nhiên và các phép tính' and de_bai = 'Tìm số tự nhiên $x$ biết: $27 - x < 27 - 5$') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Số tự nhiên và các phép tính', 1, 'Tìm số tự nhiên $x$ biết: $27 - x < 27 - 5$', 'tu_luan', null, null, ngay_bat_dau + 9)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$x \in \{ 6;7;8;\ldots;27\}$.', '$27 - x < 27 - 5$. Cùng số bị trừ $27$, hiệu nào nhỏ hơn thì số trừ lớn hơn nên $x > 5$. Mặt khác $x \leq 27$.
Vậy $x \in \{ 6;7;8;\ldots;27\}$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 11 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Số tự nhiên và các phép tính' and de_bai = 'Tìm số tự nhiên $x$ biết: $x - 11 < 35 - 11$') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Số tự nhiên và các phép tính', 1, 'Tìm số tự nhiên $x$ biết: $x - 11 < 35 - 11$', 'tu_luan', null, null, ngay_bat_dau + 10)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$x \in \{ 11;12;\ldots;34\}$.', '$x - 11 < 35 - 11$. Cùng số trừ $11$ nên $x < 35$. Mặt khác $x \geq 11$. Vậy $x \in \{ 11;12;\ldots;34\}$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 12 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Số tự nhiên và các phép tính' and de_bai = 'Tìm số tự nhiên $x$ biết: $x - 10 < 45$.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Số tự nhiên và các phép tính', 1, 'Tìm số tự nhiên $x$ biết: $x - 10 < 45$.', 'tu_luan', null, null, ngay_bat_dau + 11)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$x \in \{ 10;11;\ldots;54\}$.', '$x - 10 < 45 \Rightarrow x < 45 + 10 = 55$. Mặt khác $x \geq 10$. Vậy $x \in \{ 10;11;\ldots;54\}$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 13 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Số tự nhiên và các phép tính' and de_bai = 'So sánh $C$ và $D$ biết: $C = 1995 \times 1995$ và $D = 1991 \times 1999$.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Số tự nhiên và các phép tính', 1, 'So sánh $C$ và $D$ biết: $C = 1995 \times 1995$ và $D = 1991 \times 1999$.', 'tu_luan', null, null, ngay_bat_dau + 12)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Vì $1995 \times 4 > 1991 \times 4$ nên $C > D$.', '$C = 1995 \times 1995 = 1995 \times (1991 + 4) = 1995 \times 1991 + 1995 \times 4$.
$D = 1991 \times 1999 = 1991 \times (1995 + 4) = 1991 \times 1995 + 1991 \times 4$.
Vì $1995 \times 4 > 1991 \times 4$ nên $C > D$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 14 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Số tự nhiên và các phép tính' and de_bai = 'Tính giá trị biểu thức sau bằng cách hợp lý: $1994 \times 867 + 1994 \times 133$') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Số tự nhiên và các phép tính', 1, 'Tính giá trị biểu thức sau bằng cách hợp lý: $1994 \times 867 + 1994 \times 133$', 'tu_luan', null, null, ngay_bat_dau + 13)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$1994 \times 867 + 1994 \times 133 = 1994 \times (867 + 133) = 1994 \times 1000 = 1\, 994\, 000$.', '$1994 \times 867 + 1994 \times 133 = 1994 \times (867 + 133) = 1994 \times 1000 = 1\, 994\, 000$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 15 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Số tự nhiên và các phép tính' and de_bai = 'Tính giá trị biểu thức sau bằng cách hợp lý: $1994 \times 867 + 1995 \times 133$.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Số tự nhiên và các phép tính', 1, 'Tính giá trị biểu thức sau bằng cách hợp lý: $1994 \times 867 + 1995 \times 133$.', 'tu_luan', null, null, ngay_bat_dau + 14)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$= 1\, 994\, 000 + 133 = 1\, 994\, 133$.', '$1994 \times 867 + 1995 \times 133 = 1994 \times 867 + 1994 \times 133 + 133 = 1994 \times (867 + 133) + 133$
$= 1\, 994\, 000 + 133 = 1\, 994\, 133$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 16 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Số tự nhiên và các phép tính' and de_bai = 'Cho dãy số $1;2;3;4;5;6;\ \ldots;\ 1991;1992$.
a) Hỏi dãy số đó có bao nhiêu chữ số?
b) Tìm chữ số thứ $3000$ của dãy số.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Số tự nhiên và các phép tính', 2, 'Cho dãy số $1;2;3;4;5;6;\ \ldots;\ 1991;1992$.
a) Hỏi dãy số đó có bao nhiêu chữ số?
b) Tìm chữ số thứ $3000$ của dãy số.', 'tu_luan', null, null, ngay_bat_dau + 15)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'a) Dãy có tất cả: $9 + 180 + 2700 + 3972 = 6861$ (chữ số).; b) chữ số thứ $3000$ của dãy là chữ số $2$.', 'a) Các số có một chữ số: $1;2;\ldots;9$, có $9$ số nên có $1 \times 9 = 9$ (chữ số).
Các số có hai chữ số: $10;11;\ldots;99$, có $(99 - 10):1 + 1 = 90$ (số) nên có $2 \times 90 = 180$ (chữ số).
Các số có ba chữ số: $100;101;\ldots;999$, có $(999 - 100):1 + 1 = 900$ (số) nên có $3 \times 900 = 2700$ (chữ số).
Các số có bốn chữ số: $1000;1001;\ldots;1992$, có $(1992 - 1000):1 + 1 = 993$ (số) nên có $4 \times 993 = 3972$ (chữ số).
Dãy có tất cả: $9 + 180 + 2700 + 3972 = 6861$ (chữ số).
b) Ta thấy $9 + 180 + 2700 = 2889 < 3000 < 6861$ nên chữ số thứ $3000$ là chữ số của một số có $4$ chữ số.
$3000 - 2889 = 111$; $111:4 = 27$ (dư $3$). Vậy chữ số thứ $3000$ là chữ số thứ $3$ (hàng chục) của số có $4$ chữ số thứ $28$ kể từ $1000$, số đó là $1000 + 27 = 1027$.
Vậy chữ số thứ $3000$ của dãy là chữ số $2$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 17 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Số tự nhiên và các phép tính' and de_bai = 'Cho dãy số tự nhiên: $1;2;3;4;\ \ldots;\ x$.
a) Tìm $x$ nhỏ nhất để số chữ số của dãy gấp $3$ lần $x$.
b) Tính tổng các số hạng của dãy với $x$ vừa tìm được.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Số tự nhiên và các phép tính', 2, 'Cho dãy số tự nhiên: $1;2;3;4;\ \ldots;\ x$.
a) Tìm $x$ nhỏ nhất để số chữ số của dãy gấp $3$ lần $x$.
b) Tính tổng các số hạng của dãy với $x$ vừa tìm được.', 'tu_luan', null, null, ngay_bat_dau + 16)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'a) $x = 1107$.; b) Tổng các số hạng của dãy: $(1107 + 1) \times 1107:2 = 613\, 278$.', 'a) Với mỗi số có $3$ chữ số thì số chữ số gấp $3$ lần số các số ấy. Mỗi số có $2$ chữ số thiếu $1$ chữ số, mỗi số có $1$ chữ số thiếu $2$ chữ số. Mỗi số có $4$ chữ số thì dư $1$ chữ số.
Có $9$ số có một chữ số và $90$ số có hai chữ số nên số chữ số còn thiếu là: $9 \times 2 + 90 \times 1 = 108$ (chữ số).
Để bù đủ, cần đúng $108$ số có $4$ chữ số. Khi đó $(x - 1000):1 + 1 = 108 \Rightarrow x = 1107$.
Vậy $x = 1107$.
b) Tổng các số hạng của dãy: $(1107 + 1) \times 1107:2 = 613\, 278$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 18 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Số tự nhiên và các phép tính' and de_bai = 'Tìm số tự nhiên khác $0$ biết rằng số đó gấp $21$ lần chữ số hàng đơn vị của nó.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Số tự nhiên và các phép tính', 2, 'Tìm số tự nhiên khác $0$ biết rằng số đó gấp $21$ lần chữ số hàng đơn vị của nó.', 'tu_luan', null, null, ngay_bat_dau + 17)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'các số cần tìm là: $21;42;63;84;105;126;147;168;189$.', 'Gọi số cần tìm là $\overline{Ab}$, với $b$ là chữ số hàng đơn vị ($b \neq 0$) và $A$ là số tạo bởi các chữ số còn lại. Ta có:
$\overline{Ab} = 21 \times b \Rightarrow 10 \times A + b = 21 \times b \Rightarrow 10 \times A = 20 \times b \Rightarrow A = 2 \times b$.
$b$: $1$; $2$; $3$; $4$; $5$; $6$; $7$; $8$; $9$
$A$: $2$; $4$; $6$; $8$; $10$; $12$; $14$; $16$; $18$
Số cần tìm: $21$; $42$; $63$; $84$; $105$; $126$; $147$; $168$; $189$
Vậy các số cần tìm là: $21;42;63;84;105;126;147;168;189$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 19 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Số tự nhiên và các phép tính' and de_bai = 'Có bao nhiêu số có ba chữ số viết bởi các chữ số $1;2;3;4;5$? Mỗi chữ số ở mỗi hàng xuất hiện bao nhiêu lần?') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Số tự nhiên và các phép tính', 2, 'Có bao nhiêu số có ba chữ số viết bởi các chữ số $1;2;3;4;5$? Mỗi chữ số ở mỗi hàng xuất hiện bao nhiêu lần?', 'tu_luan', null, null, ngay_bat_dau + 18)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '1) Hàng trăm có $5$ cách chọn, hàng chục có $5$ cách chọn, hàng đơn vị có $5$ cách chọn. Có tất cả $5 \times 5 \times 5 = 125$ số.; 2) mỗi chữ số ở mỗi hàng xuất hiện $25$ lần.', '1) Hàng trăm có $5$ cách chọn, hàng chục có $5$ cách chọn, hàng đơn vị có $5$ cách chọn. Có tất cả $5 \times 5 \times 5 = 125$ số.
2) Khi cố định một chữ số ở một hàng, hai hàng còn lại có $5 \times 5 = 25$ cách chọn. Vậy mỗi chữ số ở mỗi hàng xuất hiện $25$ lần.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 20 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Số tự nhiên và các phép tính' and de_bai = 'Tìm $x$ trong các phép tính sau (với $a$ là chữ số khác $0$): $a \times x = \overline{aa}$') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Số tự nhiên và các phép tính', 3, 'Tìm $x$ trong các phép tính sau (với $a$ là chữ số khác $0$): $a \times x = \overline{aa}$', 'tu_luan', null, null, ngay_bat_dau + 19)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$\overline{aa} = 10 \times a + a = 11 \times a$. Từ $a \times x = 11 \times a$ suy ra $x = 11$.', 'Phân tích cấu tạo số ở vế phải.
$\overline{aa} = 10 \times a + a = 11 \times a$. Từ $a \times x = 11 \times a$ suy ra $x = 11$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 21 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Số tự nhiên và các phép tính' and de_bai = 'Tìm $x$ trong các phép tính sau (với $a$ là chữ số khác $0$): $a \times x = \overline{aaa}$.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Số tự nhiên và các phép tính', 3, 'Tìm $x$ trong các phép tính sau (với $a$ là chữ số khác $0$): $a \times x = \overline{aaa}$.', 'tu_luan', null, null, ngay_bat_dau + 20)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$\overline{aaa} = 100 \times a + 10 \times a + a = 111 \times a$. Từ $a \times x = 111 \times a$ suy ra $x = 111$.', 'Phân tích cấu tạo số ở vế phải.
$\overline{aaa} = 100 \times a + 10 \times a + a = 111 \times a$. Từ $a \times x = 111 \times a$ suy ra $x = 111$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 22 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Số tự nhiên và các phép tính' and de_bai = 'Cho dãy số $1;2;3;4;5;\ \ldots;\ 2024$.
a) Hỏi dãy số đó có bao nhiêu chữ số?
b) Tìm chữ số thứ $3500$ của dãy số.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Số tự nhiên và các phép tính', 2, 'Cho dãy số $1;2;3;4;5;\ \ldots;\ 2024$.
a) Hỏi dãy số đó có bao nhiêu chữ số?
b) Tìm chữ số thứ $3500$ của dãy số.', 'tu_luan', null, null, ngay_bat_dau + 21)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'a) Dãy có tất cả: $9 + 180 + 2700 + 4100 = 6989$ (chữ số).; b) chữ số thứ $3500$ của dãy là chữ số $5$.', 'a) Có $9$ số có một chữ số ($9$ chữ số), $90$ số có hai chữ số ($180$ chữ số), $900$ số có ba chữ số ($2700$ chữ số).
Các số có bốn chữ số: $1000;\ldots;2024$, có $2024 - 1000 + 1 = 1025$ (số), gồm $4 \times 1025 = 4100$ (chữ số).
Dãy có tất cả: $9 + 180 + 2700 + 4100 = 6989$ (chữ số).
b) $9 + 180 + 2700 = 2889 < 3500$ nên chữ số thứ $3500$ thuộc một số có $4$ chữ số.
$3500 - 2889 = 611$; $611:4 = 152$ (dư $3$). Chữ số thứ $3500$ là chữ số thứ $3$ (hàng chục) của số có $4$ chữ số thứ $153$, đó là số $1000 + 152 = 1152$.
Vậy chữ số thứ $3500$ của dãy là chữ số $5$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 23 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Số tự nhiên và các phép tính' and de_bai = 'Cho dãy số tự nhiên liên tiếp: $1;2;3;4;5;\ \ldots;\ x$.
a) Tìm $x$ để số chữ số của dãy gấp $2$ lần số các số của dãy.
b) Tính tổng các số hạng của dãy với $x$ vừa tìm được.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Số tự nhiên và các phép tính', 2, 'Cho dãy số tự nhiên liên tiếp: $1;2;3;4;5;\ \ldots;\ x$.
a) Tìm $x$ để số chữ số của dãy gấp $2$ lần số các số của dãy.
b) Tính tổng các số hạng của dãy với $x$ vừa tìm được.', 'tu_luan', null, null, ngay_bat_dau + 22)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'a) $x = 108$. (Thử lại: số chữ số là $9 + 180 + 3 \times 9 = 216 = 2 \times 108$.); b) Tổng các số hạng: $(108 + 1) \times 108:2 = 5886$.', 'a) Dãy có $x$ số, cần số chữ số là $2 \times x$.
Mỗi số có $2$ chữ số thì số chữ số gấp đúng $2$ lần; mỗi số có $1$ chữ số thiếu $1$ chữ số, mỗi số có $3$ chữ số dư $1$ chữ số.
$9$ số có một chữ số thiếu $9$ chữ số, nên cần $9$ số có ba chữ số để bù: $100;101;\ldots;108$.
Vậy $x = 108$. (Thử lại: số chữ số là $9 + 180 + 3 \times 9 = 216 = 2 \times 108$.)
b) Tổng các số hạng: $(108 + 1) \times 108:2 = 5886$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 24 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Số tự nhiên và các phép tính' and de_bai = 'Có bao nhiêu số có bốn chữ số mà ở mỗi số không có chữ số $3$ nào cả?') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Số tự nhiên và các phép tính', 2, 'Có bao nhiêu số có bốn chữ số mà ở mỗi số không có chữ số $3$ nào cả?', 'tu_luan', null, null, ngay_bat_dau + 23)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Có tất cả: $8 \times 9 \times 9 \times 9 = 5832$ (số).', 'Số có bốn chữ số $\overline{abcd}$ không có chữ số $3$:
- Chữ số hàng nghìn $a$ khác $0$ và khác $3$: có $8$ cách chọn.
- Mỗi chữ số $b$, $c$, $d$ khác $3$: mỗi chữ số có $9$ cách chọn.
Có tất cả: $8 \times 9 \times 9 \times 9 = 5832$ (số).');
    so_moi := so_moi + 1;
  end if;

  -- Câu 25 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Số tự nhiên và các phép tính' and de_bai = 'Tìm số tự nhiên biết rằng số đó gấp $13$ lần chữ số hàng chục của nó.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Số tự nhiên và các phép tính', 2, 'Tìm số tự nhiên biết rằng số đó gấp $13$ lần chữ số hàng chục của nó.', 'tu_luan', null, null, ngay_bat_dau + 24)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'các số cần tìm là: $13;26;39$.', 'Gọi chữ số hàng chục là $a$ ($a \neq 0$). Số cần tìm bằng $13 \times a \leq 13 \times 9 = 117$.
- Nếu số cần tìm có hai chữ số $\overline{ab}$: $10 \times a + b = 13 \times a \Rightarrow b = 3 \times a$. Vì $b \leq 9$ nên $a \in \{ 1;2;3\}$, ta được các số $13;26;39$.
- Nếu số cần tìm có ba chữ số $\overline{1ab}$ (vì số đó $\leq 117$): $100 + 10 \times a + b = 13 \times a \Rightarrow 100 + b = 3 \times a \leq 27$, vô lí.
Vậy các số cần tìm là: $13;26;39$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 26 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Số tự nhiên và các phép tính' and de_bai = 'Tìm $x$ trong các phép tính sau (với $a,b,c,d$ là các chữ số, $a \neq 0$): $\overline{ab} \times x = \overline{abab}$') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Số tự nhiên và các phép tính', 2, 'Tìm $x$ trong các phép tính sau (với $a,b,c,d$ là các chữ số, $a \neq 0$): $\overline{ab} \times x = \overline{abab}$', 'tu_luan', null, null, ngay_bat_dau + 25)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$x = 101$.', '$\overline{abab} = \overline{ab} \times 100 + \overline{ab} = \overline{ab} \times 101$. Vậy $x = 101$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 27 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Số tự nhiên và các phép tính' and de_bai = 'Tìm $x$ trong các phép tính sau (với $a,b,c,d$ là các chữ số, $a \neq 0$): $\overline{abc} \times x = \overline{abcabc}$') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Số tự nhiên và các phép tính', 2, 'Tìm $x$ trong các phép tính sau (với $a,b,c,d$ là các chữ số, $a \neq 0$): $\overline{abc} \times x = \overline{abcabc}$', 'tu_luan', null, null, ngay_bat_dau + 26)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$x = 1001$.', '$\overline{abcabc} = \overline{abc} \times 1000 + \overline{abc} = \overline{abc} \times 1001$. Vậy $x = 1001$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 28 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Số tự nhiên và các phép tính' and de_bai = 'Tìm $x$ trong các phép tính sau (với $a,b,c,d$ là các chữ số, $a \neq 0$): $\overline{abcdabcdabcd}:x = \overline{abcd}$.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Số tự nhiên và các phép tính', 2, 'Tìm $x$ trong các phép tính sau (với $a,b,c,d$ là các chữ số, $a \neq 0$): $\overline{abcdabcdabcd}:x = \overline{abcd}$.', 'tu_luan', null, null, ngay_bat_dau + 27)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Từ $\overline{abcdabcdabcd}:x = \overline{abcd}$ suy ra $x = 100\, 010\, 001$.', '$\overline{abcdabcdabcd} = \overline{abcd} \times 100\, 000\, 000 + \overline{abcd} \times 10\, 000 + \overline{abcd} = \overline{abcd} \times 100\, 010\, 001$.
Từ $\overline{abcdabcdabcd}:x = \overline{abcd}$ suy ra $x = 100\, 010\, 001$.');
    so_moi := so_moi + 1;
  end if;

  -- ================= LẬP SỐ VÀ ĐẾM SỐ =================

  -- Câu 29 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Lập số và đếm số' and de_bai = 'Có bao nhiêu số có $3$ chữ số được tạo thành từ $3$ chữ số $1,3,8$? Tính tổng các số lập được.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Lập số và đếm số', 2, 'Có bao nhiêu số có $3$ chữ số được tạo thành từ $3$ chữ số $1,3,8$? Tính tổng các số lập được.', 'tu_luan', null, null, ngay_bat_dau + 28)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Tổng các số lập được: $(1 + 3 + 8) \times 9 \times (100 + 10 + 1) = 12 \times 9 \times 111 = 11\, 988$.', 'Mỗi hàng (trăm, chục, đơn vị) đều có $3$ cách chọn nên lập được $3 \times 3 \times 3 = 27$ (số).
Mỗi chữ số xuất hiện ở mỗi hàng $27:3 = 9$ (lần).
Tổng các số lập được: $(1 + 3 + 8) \times 9 \times (100 + 10 + 1) = 12 \times 9 \times 111 = 11\, 988$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 30 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Lập số và đếm số' and de_bai = 'Cho ba chữ số $2,3,5$. Hãy lập tất cả các số có ba chữ số mà mỗi số có đủ ba chữ số đã cho. Hỏi:
a) Lập được mấy số như thế?   b) Mỗi chữ số đứng ở mỗi hàng mấy lần?   c) Tính tổng các số lập được.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Lập số và đếm số', 2, 'Cho ba chữ số $2,3,5$. Hãy lập tất cả các số có ba chữ số mà mỗi số có đủ ba chữ số đã cho. Hỏi:
a) Lập được mấy số như thế?   b) Mỗi chữ số đứng ở mỗi hàng mấy lần?   c) Tính tổng các số lập được.', 'tu_luan', null, null, ngay_bat_dau + 29)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'a) Hàng trăm có $3$ cách chọn, hàng chục có $2$ cách chọn, hàng đơn vị có $1$ cách chọn. Lập được $3 \times 2 \times 1 = 6$ (số): $235;253;325;352;523;532$.; b) Mỗi chữ số đứng ở mỗi hàng $6:3 = 2$ (lần).; c) Tổng các số lập được: $(2 + 3 + 5) \times 2 \times (100 + 10 + 1) = 2220$.', 'a) Hàng trăm có $3$ cách chọn, hàng chục có $2$ cách chọn, hàng đơn vị có $1$ cách chọn. Lập được $3 \times 2 \times 1 = 6$ (số): $235;253;325;352;523;532$.
b) Mỗi chữ số đứng ở mỗi hàng $6:3 = 2$ (lần).
c) Tổng các số lập được: $(2 + 3 + 5) \times 2 \times (100 + 10 + 1) = 2220$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 31 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Lập số và đếm số' and de_bai = 'Cho bốn chữ số $1,2,3,4$. Hãy lập tất cả các số có $4$ chữ số mà ở mỗi số có đủ $4$ chữ số đã cho. Tính tổng các số đó.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Lập số và đếm số', 2, 'Cho bốn chữ số $1,2,3,4$. Hãy lập tất cả các số có $4$ chữ số mà ở mỗi số có đủ $4$ chữ số đã cho. Tính tổng các số đó.', 'tu_luan', null, null, ngay_bat_dau + 30)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Tổng các số đó: $(1 + 2 + 3 + 4) \times 6 \times (1000 + 100 + 10 + 1) = 60 \times 1111 = 66\, 660$.', 'Số các số lập được: $4 \times 3 \times 2 \times 1 = 24$ (số). Mỗi chữ số đứng ở mỗi hàng $24:4 = 6$ (lần).
Tổng các số đó: $(1 + 2 + 3 + 4) \times 6 \times (1000 + 100 + 10 + 1) = 60 \times 1111 = 66\, 660$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 32 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Lập số và đếm số' and de_bai = 'Có bao nhiêu số có $4$ chữ số được tạo thành từ các chữ số $0,2,4,5$? Tính tổng các số lập được.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Lập số và đếm số', 2, 'Có bao nhiêu số có $4$ chữ số được tạo thành từ các chữ số $0,2,4,5$? Tính tổng các số lập được.', 'tu_luan', null, null, ngay_bat_dau + 31)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$(2 + 4 + 5) \times 64 \times 1000 + (0 + 2 + 4 + 5) \times 48 \times (100 + 10 + 1) = 704\, 000 + 58\, 608 = 762\, 608$.', 'Hàng nghìn có $3$ cách chọn (khác $0$); hàng trăm, hàng chục, hàng đơn vị mỗi hàng có $4$ cách chọn.
Số các số lập được: $3 \times 4 \times 4 \times 4 = 192$ (số).
Ở hàng nghìn, mỗi chữ số $2,4,5$ xuất hiện $192:3 = 64$ (lần).
Ở mỗi hàng trăm, chục, đơn vị, mỗi chữ số $0,2,4,5$ xuất hiện $192:4 = 48$ (lần).
Tổng các số lập được:
$(2 + 4 + 5) \times 64 \times 1000 + (0 + 2 + 4 + 5) \times 48 \times (100 + 10 + 1) = 704\, 000 + 58\, 608 = 762\, 608$.');
    so_moi := so_moi + 1;
  end if;

  -- ================= DẤU HIỆU CHIA HẾT VÀ PHÉP CHIA CÓ DƯ =================

  -- Câu 33 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Dấu hiệu chia hết và phép chia có dư' and de_bai = 'Trong các số tự nhiên từ $1$ đến $50$ có bao nhiêu số chia hết cho $2$? Bao nhiêu số chia hết cho $5$? Bao nhiêu số chia hết cho cả $2$ và $5$?') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Dấu hiệu chia hết và phép chia có dư', 2, 'Trong các số tự nhiên từ $1$ đến $50$ có bao nhiêu số chia hết cho $2$? Bao nhiêu số chia hết cho $5$? Bao nhiêu số chia hết cho cả $2$ và $5$?', 'tu_luan', null, null, ngay_bat_dau + 32)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Các số chia hết cho cả $2$ và $5$ là các số có tận cùng là $0$: $10;20;30;40;50$, có $5$ số.', 'Các số chia hết cho $2$ từ $1$ đến $50$: $2;4;\ldots;50$, có $(50 - 2):2 + 1 = 25$ (số).
Các số chia hết cho $5$: $5;10;\ldots;50$, có $(50 - 5):5 + 1 = 10$ (số).
Các số chia hết cho cả $2$ và $5$ là các số có tận cùng là $0$: $10;20;30;40;50$, có $5$ số.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 34 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Dấu hiệu chia hết và phép chia có dư' and de_bai = 'Tìm một số tự nhiên biết số đó chia cho $534$ được thương là $37$ và số dư là $123$.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Dấu hiệu chia hết và phép chia có dư', 2, 'Tìm một số tự nhiên biết số đó chia cho $534$ được thương là $37$ và số dư là $123$.', 'tu_luan', null, null, ngay_bat_dau + 33)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Số cần tìm là: $534 \times 37 + 123 = 19\, 758 + 123 = 19\, 881$.', 'Số cần tìm là: $534 \times 37 + 123 = 19\, 758 + 123 = 19\, 881$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 35 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Dấu hiệu chia hết và phép chia có dư' and de_bai = 'Cho các số tự nhiên $a$, $b$, $c$, $d$ ($a > b > c > d$). Chứng tỏ rằng tích của tất cả các hiệu của hai số có thể lập được từ $4$ số đó thì chia hết cho $12$.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Dấu hiệu chia hết và phép chia có dư', 2, 'Cho các số tự nhiên $a$, $b$, $c$, $d$ ($a > b > c > d$). Chứng tỏ rằng tích của tất cả các hiệu của hai số có thể lập được từ $4$ số đó thì chia hết cho $12$.', 'tu_luan', null, null, ngay_bat_dau + 34)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Vì $P$ chia hết cho cả $3$ và $4$ nên $P\, \vdots \, 12$.', 'Từ $4$ số $a$, $b$, $c$, $d$ lập được $6$ hiệu: $a - b$; $a - c$; $a - d$; $b - c$; $b - d$; $c - d$. Gọi $P$ là tích của $6$ hiệu đó. Vì $12 = 3 \times 4$ nên ta chứng tỏ $P$ chia hết cho $3$ và cho $4$.
- Chia hết cho 3: Một số chia cho $3$ chỉ có thể dư $0$, $1$ hoặc $2$. Có $4$ số mà chỉ có $3$ số dư nên ít nhất hai số có cùng số dư khi chia cho $3$. Hiệu của hai số đó chia hết cho $3$, do đó $P\, \vdots \, 3$.
- Chia hết cho 4: Một số chia cho $4$ có thể dư $0$, $1$, $2$ hoặc $3$.
+ Nếu có hai số cùng số dư khi chia cho $4$ thì hiệu của chúng chia hết cho $4$, nên $P\, \vdots \, 4$.
+ Nếu bốn số có bốn số dư khác nhau $0$, $1$, $2$, $3$ thì có hai số chẵn và hai số lẻ. Hiệu hai số chẵn là số chẵn, hiệu hai số lẻ là số chẵn, nên tích hai hiệu này chia hết cho $4$, do đó $P\, \vdots \, 4$.
Vì $P$ chia hết cho cả $3$ và $4$ nên $P\, \vdots \, 12$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 36 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Dấu hiệu chia hết và phép chia có dư' and de_bai = 'Có $32$ đoạn que, mỗi đoạn dài $1\,\text{cm}$; $48$ đoạn que, mỗi đoạn dài $2\,\text{cm}$ và $45$ đoạn que, mỗi đoạn dài $3\,\text{cm}$. Hỏi có thể xếp nối các đoạn que đó thành một hình chữ nhật được không?') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Dấu hiệu chia hết và phép chia có dư', 2, 'Có $32$ đoạn que, mỗi đoạn dài $1\,\text{cm}$; $48$ đoạn que, mỗi đoạn dài $2\,\text{cm}$ và $45$ đoạn que, mỗi đoạn dài $3\,\text{cm}$. Hỏi có thể xếp nối các đoạn que đó thành một hình chữ nhật được không?', 'tu_luan', null, null, ngay_bat_dau + 35)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'không thể xếp các đoạn que đó thành một hình chữ nhật.', 'Tổng độ dài các đoạn que là: $32 \times 1 + 48 \times 2 + 45 \times 3 = 32 + 96 + 135 = 263\,\left( \text{cm} \right)$.
Chu vi hình chữ nhật bằng $2 \times \left( \text{chiều dài} + \text{chiều rộng} \right)$ luôn là số chẵn, mà $263$ là số lẻ.
Vậy không thể xếp các đoạn que đó thành một hình chữ nhật.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 37 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Dấu hiệu chia hết và phép chia có dư' and de_bai = 'Tìm số bé nhất chia $3$ dư $1$, chia cho $4$ dư $2$, chia cho $5$ dư $3$, chia cho $6$ dư $4$.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Dấu hiệu chia hết và phép chia có dư', 3, 'Tìm số bé nhất chia $3$ dư $1$, chia cho $4$ dư $2$, chia cho $5$ dư $3$, chia cho $6$ dư $4$.', 'tu_luan', null, null, ngay_bat_dau + 36)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'số cần tìm là $58$.', 'Gọi số cần tìm là $x$. Ta thấy: $x$ chia $3$ dư $1$, chia $4$ dư $2$, chia $5$ dư $3$, chia $6$ dư $4$ nên $x + 2$ chia hết cho cả $3$, $4$, $5$ và $6$.
Số nhỏ nhất khác $0$ chia hết cho cả $3$, $4$, $5$, $6$ là $60$. Do đó $x + 2 = 60 \Rightarrow x = 58$.
Vậy số cần tìm là $58$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 38 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Dấu hiệu chia hết và phép chia có dư' and de_bai = 'Tìm một số, biết rằng khi chia số đó cho $26$ và $24$ thì đều được số dư là $5$, còn thương của phép chia cho $24$ hơn thương của phép chia cho $26$ là $2$ đơn vị.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Dấu hiệu chia hết và phép chia có dư', 3, 'Tìm một số, biết rằng khi chia số đó cho $26$ và $24$ thì đều được số dư là $5$, còn thương của phép chia cho $24$ hơn thương của phép chia cho $26$ là $2$ đơn vị.', 'tu_luan', null, null, ngay_bat_dau + 37)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Số cần tìm là: $26 \times 24 + 5 = 629$. (Thử lại: $629:24 = 26$ dư $5$ và $26 = 24 + 2$.)', 'Gọi thương của phép chia cho $26$ là $q$ thì thương của phép chia cho $24$ là $q + 2$. Ta có:
Số cần tìm $= 26 \times q + 5 = 24 \times (q + 2) + 5 = 24 \times q + 48 + 5$.
$\Rightarrow 26 \times q = 24 \times q + 48 \Rightarrow 2 \times q = 48 \Rightarrow q = 24$.
Số cần tìm là: $26 \times 24 + 5 = 629$. (Thử lại: $629:24 = 26$ dư $5$ và $26 = 24 + 2$.)');
    so_moi := so_moi + 1;
  end if;

  -- Câu 39 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Dấu hiệu chia hết và phép chia có dư' and de_bai = 'Tìm số bị chia của một phép chia, biết rằng số chia là $123$, thương là $137$ và số dư là số dư lớn nhất có thể được.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Dấu hiệu chia hết và phép chia có dư', 3, 'Tìm số bị chia của một phép chia, biết rằng số chia là $123$, thương là $137$ và số dư là số dư lớn nhất có thể được.', 'tu_luan', null, null, ngay_bat_dau + 38)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Số bị chia là: $123 \times 137 + 122 = 16\, 851 + 122 = 16\, 973$.', 'Số dư lớn nhất có thể được khi chia cho $123$ là $122$.
Số bị chia là: $123 \times 137 + 122 = 16\, 851 + 122 = 16\, 973$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 40 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Dấu hiệu chia hết và phép chia có dư' and de_bai = 'Trong các số tự nhiên từ $1$ đến $2000$ có bao nhiêu số chia hết cho $2$? Bao nhiêu số chia hết cho $5$? Bao nhiêu số chia hết cho cả $2$ và $5$?') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Dấu hiệu chia hết và phép chia có dư', 2, 'Trong các số tự nhiên từ $1$ đến $2000$ có bao nhiêu số chia hết cho $2$? Bao nhiêu số chia hết cho $5$? Bao nhiêu số chia hết cho cả $2$ và $5$?', 'tu_luan', null, null, ngay_bat_dau + 39)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Từ $1$ đến $2000$: có $(2000 - 2):2 + 1 = 1000$ số chia hết cho $2$; có $(2000 - 5):5 + 1 = 400$ số chia hết cho $5$; có $(2000 - 10):10 + 1 = 200$ số chia hết cho cả $2$ và $5$.', 'Từ $1$ đến $2000$: có $(2000 - 2):2 + 1 = 1000$ số chia hết cho $2$; có $(2000 - 5):5 + 1 = 400$ số chia hết cho $5$; có $(2000 - 10):10 + 1 = 200$ số chia hết cho cả $2$ và $5$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 41 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Dấu hiệu chia hết và phép chia có dư' and de_bai = 'Tìm một số tự nhiên biết số đó chia cho $735$ được thương là $23$ và số dư là $321$.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Dấu hiệu chia hết và phép chia có dư', 2, 'Tìm một số tự nhiên biết số đó chia cho $735$ được thương là $23$ và số dư là $321$.', 'tu_luan', null, null, ngay_bat_dau + 40)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Số cần tìm là: $735 \times 23 + 321 = 16\, 905 + 321 = 17\, 226$.', 'Số cần tìm là: $735 \times 23 + 321 = 16\, 905 + 321 = 17\, 226$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 42 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Dấu hiệu chia hết và phép chia có dư' and de_bai = 'Tìm số chia trong một phép chia có số bị chia là $135$, thương là $11$ và số dư là $3$.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Dấu hiệu chia hết và phép chia có dư', 2, 'Tìm số chia trong một phép chia có số bị chia là $135$, thương là $11$ và số dư là $3$.', 'tu_luan', null, null, ngay_bat_dau + 41)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Số chia là: $(135 - 3):11 = 12$.', 'Số bị chia $=$ số chia $\times$ thương $+$ số dư nên: số chia $\times 11 + 3 = 135$.
Số chia là: $(135 - 3):11 = 12$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 43 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Dấu hiệu chia hết và phép chia có dư' and de_bai = 'Tìm số có bốn chữ số chia hết cho cả $3$ và $5$. Biết rằng số đó đọc xuôi cũng như đọc ngược có giá trị không đổi.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Dấu hiệu chia hết và phép chia có dư', 2, 'Tìm số có bốn chữ số chia hết cho cả $3$ và $5$. Biết rằng số đó đọc xuôi cũng như đọc ngược có giá trị không đổi.', 'tu_luan', null, null, ngay_bat_dau + 42)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'các số cần tìm là: $5115;5445;5775$.', 'Số có bốn chữ số đọc xuôi cũng như đọc ngược có dạng $\overline{abba}$ ($a \neq 0$).
Vì $\overline{abba}\, \vdots \, 5$ nên $a \in \{ 0;5\}$, mà $a \neq 0$ nên $a = 5$, số có dạng $\overline{5bb5}$.
Vì $\overline{5bb5}\, \vdots \, 3$ nên $(5 + b + b + 5) = (10 + 2 \times b)\, \vdots \, 3 \Rightarrow b \in \{ 1;4;7\}$.
Vậy các số cần tìm là: $5115;5445;5775$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 44 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Dấu hiệu chia hết và phép chia có dư' and de_bai = 'Một cửa hàng có $6$ hòm xà phòng gồm: hòm $15\,\text{kg}$, hòm $16\,\text{kg}$, hòm $18\,\text{kg}$, hòm $19\,\text{kg}$, hòm $20\,\text{kg}$ và hòm $31\,\text{kg}$, bán trong một ngày hết $5$ hòm. Biết rằng khối lượng xà phòng buổi sáng bán gấp đôi buổi chiều. Hỏi cửa hàng còn lại hòm xà phòng nào?') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Dấu hiệu chia hết và phép chia có dư', 2, 'Một cửa hàng có $6$ hòm xà phòng gồm: hòm $15\,\text{kg}$, hòm $16\,\text{kg}$, hòm $18\,\text{kg}$, hòm $19\,\text{kg}$, hòm $20\,\text{kg}$ và hòm $31\,\text{kg}$, bán trong một ngày hết $5$ hòm. Biết rằng khối lượng xà phòng buổi sáng bán gấp đôi buổi chiều. Hỏi cửa hàng còn lại hòm xà phòng nào?', 'tu_luan', null, null, ngay_bat_dau + 43)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'cửa hàng còn lại hòm $20\,\text{kg}$.', 'Tổng khối lượng $6$ hòm: $15 + 16 + 18 + 19 + 20 + 31 = 119\,\left( \text{kg} \right)$.
Khối lượng bán buổi sáng gấp đôi buổi chiều nên khối lượng đã bán gấp $3$ lần buổi chiều, tức là chia hết cho $3$.
$119$ chia $3$ dư $2$ nên hòm còn lại phải có khối lượng chia $3$ dư $2$. Trong các số $15;16;18;19;20;31$ chỉ có $20$ chia $3$ dư $2$.
Vậy cửa hàng còn lại hòm $20\,\text{kg}$.
(Thử lại: đã bán $99\,\text{kg}$; buổi chiều bán $33\,\text{kg}$ gồm hòm $15\,\text{kg}$ và $18\,\text{kg}$; buổi sáng bán $66\,\text{kg}$ gồm hòm $16\,\text{kg}$, $19\,\text{kg}$ và $31\,\text{kg}$.)');
    so_moi := so_moi + 1;
  end if;

  -- Câu 45 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Dấu hiệu chia hết và phép chia có dư' and de_bai = 'Viết số tự nhiên lớn nhất có $3$ chữ số chia hết cho $3$ mà không chia hết cho $9$.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Dấu hiệu chia hết và phép chia có dư', 2, 'Viết số tự nhiên lớn nhất có $3$ chữ số chia hết cho $3$ mà không chia hết cho $9$.', 'tu_luan', null, null, ngay_bat_dau + 44)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'số cần tìm là $996$.', 'Số lớn nhất có $3$ chữ số là $999$, nhưng $999$ chia hết cho $9$. Số chia hết cho $3$ liền trước $999$ là $996$, có tổng các chữ số là $9 + 9 + 6 = 24$ chia hết cho $3$ nhưng không chia hết cho $9$.
Vậy số cần tìm là $996$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 46 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Dấu hiệu chia hết và phép chia có dư' and de_bai = '(Tuyển sinh vào lớp 6 trường Amsterdam năm 2022) Biết số $\overline{2022ab}$ chia hết cho cả $5$ và $9$ ($b > 0$). Tìm $a$ và $b$.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Dấu hiệu chia hết và phép chia có dư', 2, '(Tuyển sinh vào lớp 6 trường Amsterdam năm 2022) Biết số $\overline{2022ab}$ chia hết cho cả $5$ và $9$ ($b > 0$). Tìm $a$ và $b$.', 'tu_luan', null, null, ngay_bat_dau + 45)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$a = 7$; $b = 5$.', '$\overline{2022ab}\, \vdots \, 5$ và $b > 0$ nên $b = 5$.
$\overline{2022a5}\, \vdots \, 9 \Rightarrow (2 + 0 + 2 + 2 + a + 5) = (11 + a)\, \vdots \, 9 \Rightarrow a = 7$.
Vậy $a = 7$; $b = 5$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 47 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Dấu hiệu chia hết và phép chia có dư' and de_bai = 'Tìm chữ số $a$ biết $\overline{2011a}$ vừa chia hết cho $2$, vừa chia hết cho $3$.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Dấu hiệu chia hết và phép chia có dư', 2, 'Tìm chữ số $a$ biết $\overline{2011a}$ vừa chia hết cho $2$, vừa chia hết cho $3$.', 'tu_luan', null, null, ngay_bat_dau + 46)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Kết hợp lại: $a \in \{ 2;8\}$.', '$\overline{2011a}\, \vdots \, 2 \Rightarrow a \in \{ 0;2;4;6;8\}$.
$\overline{2011a}\, \vdots \, 3 \Rightarrow (2 + 0 + 1 + 1 + a) = (4 + a)\, \vdots \, 3 \Rightarrow a \in \{ 2;5;8\}$.
Kết hợp lại: $a \in \{ 2;8\}$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 48 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Dấu hiệu chia hết và phép chia có dư' and de_bai = '(Tuyển sinh vào lớp 6 trường Amsterdam năm 2019) Biết $\overline{2a36b}$ chia hết cho $2,3,5$. Tính tổng các chữ số mà $a$ có thể nhận.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Dấu hiệu chia hết và phép chia có dư', 2, '(Tuyển sinh vào lớp 6 trường Amsterdam năm 2019) Biết $\overline{2a36b}$ chia hết cho $2,3,5$. Tính tổng các chữ số mà $a$ có thể nhận.', 'tu_luan', null, null, ngay_bat_dau + 47)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Tổng các chữ số mà $a$ có thể nhận: $1 + 4 + 7 = 12$.', '$\overline{2a36b}$ chia hết cho $2$ và $5$ nên $b = 0$.
$\overline{2a360}\, \vdots \, 3 \Rightarrow (2 + a + 3 + 6 + 0) = (11 + a)\, \vdots \, 3 \Rightarrow a \in \{ 1;4;7\}$.
Tổng các chữ số mà $a$ có thể nhận: $1 + 4 + 7 = 12$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 49 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Dấu hiệu chia hết và phép chia có dư' and de_bai = '(Tuyển sinh vào lớp 6 trường THCS Cầu Giấy năm 2023) Cho $A = \overline{52xy}$. Biết $A$ chia hết cho $2$ và cho $9$, chia cho $5$ dư $4$. Tìm $A$.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Dấu hiệu chia hết và phép chia có dư', 3, '(Tuyển sinh vào lớp 6 trường THCS Cầu Giấy năm 2023) Cho $A = \overline{52xy}$. Biết $A$ chia hết cho $2$ và cho $9$, chia cho $5$ dư $4$. Tìm $A$.', 'tu_luan', null, null, ngay_bat_dau + 48)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$A = 5274$.', '$A$ chia cho $5$ dư $4$ nên $y \in \{ 4;9\}$; $A\, \vdots \, 2$ nên $y$ chẵn. Do đó $y = 4$.
$A = \overline{52x4}\, \vdots \, 9 \Rightarrow (5 + 2 + x + 4) = (11 + x)\, \vdots \, 9 \Rightarrow x = 7$.
Vậy $A = 5274$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 50 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Dấu hiệu chia hết và phép chia có dư' and de_bai = 'Cho năm chữ số $0;1;2;5;7$. Có thể lập được bao nhiêu số có bốn chữ số khác nhau mà mỗi số chia hết cho $5$?') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Dấu hiệu chia hết và phép chia có dư', 3, 'Cho năm chữ số $0;1;2;5;7$. Có thể lập được bao nhiêu số có bốn chữ số khác nhau mà mỗi số chia hết cho $5$?', 'tu_luan', null, null, ngay_bat_dau + 49)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Lập được tất cả $24 + 18 = 42$ (số).', 'Số chia hết cho $5$ có chữ số tận cùng là $0$ hoặc $5$.
- Tận cùng là $0$: chữ số hàng nghìn có $4$ cách chọn ($1;2;5;7$), hàng trăm có $3$ cách chọn, hàng chục có $2$ cách chọn. Có $4 \times 3 \times 2 = 24$ (số).
- Tận cùng là $5$: chữ số hàng nghìn có $3$ cách chọn ($1;2;7$), hàng trăm có $3$ cách chọn, hàng chục có $2$ cách chọn. Có $3 \times 3 \times 2 = 18$ (số).
Lập được tất cả $24 + 18 = 42$ (số).');
    so_moi := so_moi + 1;
  end if;

  -- Câu 51 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Dấu hiệu chia hết và phép chia có dư' and de_bai = 'Tìm các số tự nhiên $x$, $y$ khác nhau và khác $0$ thỏa mãn: $\frac{1}{x} + \frac{2}{y} = \frac{3}{4}$.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Dấu hiệu chia hết và phép chia có dư', 3, 'Tìm các số tự nhiên $x$, $y$ khác nhau và khác $0$ thỏa mãn: $\frac{1}{x} + \frac{2}{y} = \frac{3}{4}$.', 'tu_luan', null, null, ngay_bat_dau + 50)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$(x;y) \in \{(12;3);(2;8)\}$.', 'Vì $\frac{1}{x} > 0$ nên $\frac{2}{y} < \frac{3}{4} \Rightarrow y \geq 3$. Ta xét các giá trị của $y$:
- $y = 3$: $\frac{1}{x} = \frac{3}{4} - \frac{2}{3} = \frac{1}{12} \Rightarrow x = 12$ (thỏa mãn).
- $y = 4$: $\frac{1}{x} = \frac{3}{4} - \frac{2}{4} = \frac{1}{4} \Rightarrow x = 4 = y$ (loại vì $x$, $y$ khác nhau).
- $y = 5$: $\frac{1}{x} = \frac{7}{20}$; $y = 6$: $\frac{1}{x} = \frac{5}{12}$; $y = 7$: $\frac{1}{x} = \frac{13}{28}$. Không có $x$ tự nhiên (loại).
- $y = 8$: $\frac{1}{x} = \frac{3}{4} - \frac{2}{8} = \frac{1}{2} \Rightarrow x = 2$ (thỏa mãn).
- $y \geq 9$: $\frac{1}{x} = \frac{3}{4} - \frac{2}{y} \geq \frac{3}{4} - \frac{2}{9} = \frac{19}{36} > \frac{1}{2} \Rightarrow x < 2 \Rightarrow x = 1$, khi đó $\frac{1}{x} = 1 > \frac{3}{4}$ (loại).
Vậy $(x;y) \in \{(12;3);(2;8)\}$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 52 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Dấu hiệu chia hết và phép chia có dư' and de_bai = 'Viết số tự nhiên nhỏ nhất có $4$ chữ số chia hết cho $5$ mà không chia hết cho $2$.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Dấu hiệu chia hết và phép chia có dư', 2, 'Viết số tự nhiên nhỏ nhất có $4$ chữ số chia hết cho $5$ mà không chia hết cho $2$.', 'tu_luan', null, null, ngay_bat_dau + 51)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Số chia hết cho $5$ mà không chia hết cho $2$ có tận cùng là $5$. Số nhỏ nhất có $4$ chữ số như vậy là $1005$.', 'Số chia hết cho $5$ mà không chia hết cho $2$ có tận cùng là $5$. Số nhỏ nhất có $4$ chữ số như vậy là $1005$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 53 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Dấu hiệu chia hết và phép chia có dư' and de_bai = '(Tuyển sinh vào lớp 6 trường Amsterdam năm 2023) Biết $\overline{224ab}$ chia hết cho $2;3$ và $5$. Tìm $a \times b$.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Dấu hiệu chia hết và phép chia có dư', 2, '(Tuyển sinh vào lớp 6 trường Amsterdam năm 2023) Biết $\overline{224ab}$ chia hết cho $2;3$ và $5$. Tìm $a \times b$.', 'tu_luan', null, null, ngay_bat_dau + 52)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Vì $b = 0$ nên $a \times b = 0$.', '$\overline{224ab}$ chia hết cho $2$ và $5$ nên $b = 0$.
$\overline{224a0}\, \vdots \, 3 \Rightarrow (2 + 2 + 4 + a) = (8 + a)\, \vdots \, 3 \Rightarrow a \in \{ 1;4;7\}$.
Vì $b = 0$ nên $a \times b = 0$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 54 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Dấu hiệu chia hết và phép chia có dư' and de_bai = 'Tìm chữ số $a$ và $b$, biết $\overline{20a4b}$ vừa chia hết cho $3$, vừa chia hết cho $5$ và $b$ là số lẻ.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Dấu hiệu chia hết và phép chia có dư', 2, 'Tìm chữ số $a$ và $b$, biết $\overline{20a4b}$ vừa chia hết cho $3$, vừa chia hết cho $5$ và $b$ là số lẻ.', 'tu_luan', null, null, ngay_bat_dau + 53)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$b = 5$ và $a \in \{ 1;4;7\}$; các số tìm được là $20\, 145$; $20\, 445$; $20\, 745$.', '$\overline{20a4b}\, \vdots \, 5$ nên $b \in \{ 0;5\}$, mà $b$ lẻ nên $b = 5$.
$\overline{20a45}\, \vdots \, 3 \Rightarrow (2 + 0 + a + 4 + 5) = (11 + a)\, \vdots \, 3 \Rightarrow a \in \{ 1;4;7\}$.
Vậy $b = 5$ và $a \in \{ 1;4;7\}$; các số tìm được là $20\, 145$; $20\, 445$; $20\, 745$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 55 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Dấu hiệu chia hết và phép chia có dư' and de_bai = 'Tìm số $\overline{abc}$ biết $\overline{abc} \times 5 = \overline{dad}$.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Dấu hiệu chia hết và phép chia có dư', 2, 'Tìm số $\overline{abc}$ biết $\overline{abc} \times 5 = \overline{dad}$.', 'tu_luan', null, null, ngay_bat_dau + 54)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$\overline{abc} = 103$.', '$\overline{dad} = \overline{abc} \times 5$ chia hết cho $5$ nên $d \in \{ 0;5\}$, mà $d \neq 0$ (chữ số đầu) nên $d = 5$.
Khi đó $\overline{abc} = \overline{5a5}:5 \leq 595:5 = 119$ nên $a = 1$.
$\overline{abc} = 515:5 = 103$. Thử lại: $103 \times 5 = 515$ (đúng).
Vậy $\overline{abc} = 103$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 56 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Dấu hiệu chia hết và phép chia có dư' and de_bai = '(Tuyển sinh vào lớp 6 trường THCS và THPT Nguyễn Tất Thành năm 2023) Tìm số tự nhiên lớn nhất có dạng $\overline{a1024b}$. Biết số đó có $6$ chữ số và chia hết cho $45$.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Dấu hiệu chia hết và phép chia có dư', 2, '(Tuyển sinh vào lớp 6 trường THCS và THPT Nguyễn Tất Thành năm 2023) Tìm số tự nhiên lớn nhất có dạng $\overline{a1024b}$. Biết số đó có $6$ chữ số và chia hết cho $45$.', 'tu_luan', null, null, ngay_bat_dau + 55)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Số lớn nhất là $610\, 245$.', '$45 = 5 \times 9$ nên $\overline{a1024b}$ chia hết cho $5$ và $9$.
$\overline{a1024b}\, \vdots \, 5 \Rightarrow b \in \{ 0;5\}$.
$\overline{a1024b}\, \vdots \, 9 \Rightarrow (a + 1 + 0 + 2 + 4 + b) = (7 + a + b)\, \vdots \, 9$.
- $b = 0$: $7 + a\, \vdots \, 9 \Rightarrow a = 2$, được số $210\, 240$.
- $b = 5$: $12 + a\, \vdots \, 9 \Rightarrow a = 6$, được số $610\, 245$.
Số lớn nhất là $610\, 245$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 57 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Dấu hiệu chia hết và phép chia có dư' and de_bai = '(Tuyển sinh vào lớp 6 trường Amsterdam năm 2019) Tìm số nhỏ nhất có $3$ chữ số chia hết cho $5$ và tổng các chữ số của số đó bằng $10$.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Dấu hiệu chia hết và phép chia có dư', 2, '(Tuyển sinh vào lớp 6 trường Amsterdam năm 2019) Tìm số nhỏ nhất có $3$ chữ số chia hết cho $5$ và tổng các chữ số của số đó bằng $10$.', 'tu_luan', null, null, ngay_bat_dau + 56)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'số nhỏ nhất cần tìm là $145$.', 'Số cần tìm chia hết cho $5$ nên có tận cùng là $0$ hoặc $5$. Để số nhỏ nhất, chọn chữ số hàng trăm là $1$.
- Dạng $\overline{1b0}$: $1 + b + 0 = 10 \Rightarrow b = 9$, được số $190$.
- Dạng $\overline{1b5}$: $1 + b + 5 = 10 \Rightarrow b = 4$, được số $145$.
Vậy số nhỏ nhất cần tìm là $145$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 58 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Dấu hiệu chia hết và phép chia có dư' and de_bai = 'Thực hiện các phép chia sau: $78:9$') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Dấu hiệu chia hết và phép chia có dư', 1, 'Thực hiện các phép chia sau: $78:9$', 'tu_luan', null, null, ngay_bat_dau + 57)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$78:9 = 8$ dư $6$ (vì $78 = 9 \times 8 + 6$).', '$78:9 = 8$ dư $6$ (vì $78 = 9 \times 8 + 6$).');
    so_moi := so_moi + 1;
  end if;

  -- Câu 59 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Dấu hiệu chia hết và phép chia có dư' and de_bai = 'Thực hiện các phép chia sau: $1355:12$') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Dấu hiệu chia hết và phép chia có dư', 1, 'Thực hiện các phép chia sau: $1355:12$', 'tu_luan', null, null, ngay_bat_dau + 58)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$1355:12 = 112$ dư $11$ (vì $1355 = 12 \times 112 + 11$).', '$1355:12 = 112$ dư $11$ (vì $1355 = 12 \times 112 + 11$).');
    so_moi := so_moi + 1;
  end if;

  -- Câu 60 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Dấu hiệu chia hết và phép chia có dư' and de_bai = 'Thực hiện các phép chia sau: $456:32$') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Dấu hiệu chia hết và phép chia có dư', 1, 'Thực hiện các phép chia sau: $456:32$', 'tu_luan', null, null, ngay_bat_dau + 59)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$456:32 = 14$ dư $8$ (vì $456 = 32 \times 14 + 8$).', '$456:32 = 14$ dư $8$ (vì $456 = 32 \times 14 + 8$).');
    so_moi := so_moi + 1;
  end if;

  -- Câu 61 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Dấu hiệu chia hết và phép chia có dư' and de_bai = 'Thực hiện các phép chia sau: $5678:25$') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Dấu hiệu chia hết và phép chia có dư', 1, 'Thực hiện các phép chia sau: $5678:25$', 'tu_luan', null, null, ngay_bat_dau + 60)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$5678:25 = 227$ dư $3$ (vì $5678 = 25 \times 227 + 3$).', '$5678:25 = 227$ dư $3$ (vì $5678 = 25 \times 227 + 3$).');
    so_moi := so_moi + 1;
  end if;

  -- Câu 62 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Dấu hiệu chia hết và phép chia có dư' and de_bai = 'Tìm số tự nhiên $x$, biết: $89:x = 11$ dư $1$') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Dấu hiệu chia hết và phép chia có dư', 1, 'Tìm số tự nhiên $x$, biết: $89:x = 11$ dư $1$', 'tu_luan', null, null, ngay_bat_dau + 61)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$89:x = 11$ dư $1 \Rightarrow 11 \times x = 89 - 1 = 88 \Rightarrow x = 8$ (thỏa mãn số dư $1 < 8$).', '$89:x = 11$ dư $1 \Rightarrow 11 \times x = 89 - 1 = 88 \Rightarrow x = 8$ (thỏa mãn số dư $1 < 8$).');
    so_moi := so_moi + 1;
  end if;

  -- Câu 63 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Dấu hiệu chia hết và phép chia có dư' and de_bai = 'Tìm số tự nhiên $x$, biết: $(2 \times x + 1):6 = 15$ dư $3$') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Dấu hiệu chia hết và phép chia có dư', 1, 'Tìm số tự nhiên $x$, biết: $(2 \times x + 1):6 = 15$ dư $3$', 'tu_luan', null, null, ngay_bat_dau + 62)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$(2 \times x + 1):6 = 15$ dư $3 \Rightarrow 2 \times x + 1 = 15 \times 6 + 3 = 93 \Rightarrow 2 \times x = 92 \Rightarrow x = 46$.', '$(2 \times x + 1):6 = 15$ dư $3 \Rightarrow 2 \times x + 1 = 15 \times 6 + 3 = 93 \Rightarrow 2 \times x = 92 \Rightarrow x = 46$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 64 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Dấu hiệu chia hết và phép chia có dư' and de_bai = 'Tìm số tự nhiên $x$, biết: $78:(x + 1) = 5$ dư $8$') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Dấu hiệu chia hết và phép chia có dư', 1, 'Tìm số tự nhiên $x$, biết: $78:(x + 1) = 5$ dư $8$', 'tu_luan', null, null, ngay_bat_dau + 63)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$78:(x + 1) = 5$ dư $8 \Rightarrow 5 \times (x + 1) = 78 - 8 = 70 \Rightarrow x + 1 = 14 \Rightarrow x = 13$ (thỏa mãn số dư $8 < 14$).', '$78:(x + 1) = 5$ dư $8 \Rightarrow 5 \times (x + 1) = 78 - 8 = 70 \Rightarrow x + 1 = 14 \Rightarrow x = 13$ (thỏa mãn số dư $8 < 14$).');
    so_moi := so_moi + 1;
  end if;

  -- Câu 65 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Dấu hiệu chia hết và phép chia có dư' and de_bai = 'Tìm số tự nhiên $x$, biết: $(3 \times x - 2):9 = 33$ dư $1$') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Dấu hiệu chia hết và phép chia có dư', 1, 'Tìm số tự nhiên $x$, biết: $(3 \times x - 2):9 = 33$ dư $1$', 'tu_luan', null, null, ngay_bat_dau + 64)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$(3 \times x - 2):9 = 33$ dư $1 \Rightarrow 3 \times x - 2 = 33 \times 9 + 1 = 298 \Rightarrow 3 \times x = 300 \Rightarrow x = 100$.', '$(3 \times x - 2):9 = 33$ dư $1 \Rightarrow 3 \times x - 2 = 33 \times 9 + 1 = 298 \Rightarrow 3 \times x = 300 \Rightarrow x = 100$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 66 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Dấu hiệu chia hết và phép chia có dư' and de_bai = 'Có $31$ mét vải, may mỗi bộ quần áo hết $3$ mét vải. Hỏi có thể may được nhiều nhất bao nhiêu bộ quần áo như thế và còn thừa mấy mét vải?') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Dấu hiệu chia hết và phép chia có dư', 1, 'Có $31$ mét vải, may mỗi bộ quần áo hết $3$ mét vải. Hỏi có thể may được nhiều nhất bao nhiêu bộ quần áo như thế và còn thừa mấy mét vải?', 'tu_luan', null, null, ngay_bat_dau + 65)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'may được nhiều nhất $10$ bộ quần áo và còn thừa $1$ mét vải.', 'Ta có $31:3 = 10$ (dư $1$).
Vậy may được nhiều nhất $10$ bộ quần áo và còn thừa $1$ mét vải.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 67 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Dấu hiệu chia hết và phép chia có dư' and de_bai = 'Một lớp học có $33$ học sinh. Phòng học của lớp đó chỉ có loại bàn $2$ chỗ ngồi. Hỏi cần có ít nhất bao nhiêu bàn học như thế?') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Dấu hiệu chia hết và phép chia có dư', 1, 'Một lớp học có $33$ học sinh. Phòng học của lớp đó chỉ có loại bàn $2$ chỗ ngồi. Hỏi cần có ít nhất bao nhiêu bàn học như thế?', 'tu_luan', null, null, ngay_bat_dau + 66)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'cần ít nhất $16 + 1 = 17$ (bàn).', 'Ta có $33:2 = 16$ (dư $1$).
$16$ bàn ngồi được $32$ học sinh, còn $1$ học sinh cần thêm $1$ bàn nữa. Vậy cần ít nhất $16 + 1 = 17$ (bàn).');
    so_moi := so_moi + 1;
  end if;

  -- Câu 68 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Dấu hiệu chia hết và phép chia có dư' and de_bai = 'Tìm số tự nhiên $a$, biết rằng khi lấy $a$ chia cho $21$ thì được số dư là $11$, còn khi lấy $a$ chia cho $7$ thì được thương là $10$ và còn dư.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Dấu hiệu chia hết và phép chia có dư', 2, 'Tìm số tự nhiên $a$, biết rằng khi lấy $a$ chia cho $21$ thì được số dư là $11$, còn khi lấy $a$ chia cho $7$ thì được thương là $10$ và còn dư.', 'tu_luan', null, null, ngay_bat_dau + 67)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$a = 74$.', '$a$ chia cho $7$ được thương là $10$ và còn dư nên $a = 7 \times 10 + r$ với $0 < r < 7$, tức là $71 \leq a \leq 76$.
$a$ chia cho $21$ dư $11$ nên $a = 21 \times q + 11$. Thử các giá trị: $q = 3$ thì $a = 74$ (thuộc khoảng trên); $q = 2$ thì $a = 53$ và $q = 4$ thì $a = 95$ (không thuộc khoảng trên).
Vậy $a = 74$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 69 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Dấu hiệu chia hết và phép chia có dư' and de_bai = 'Tìm một số biết rằng nếu đem số đó chia cho $13$ thì được thương là $29$ và số dư là số lớn nhất có thể.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Dấu hiệu chia hết và phép chia có dư', 2, 'Tìm một số biết rằng nếu đem số đó chia cho $13$ thì được thương là $29$ và số dư là số lớn nhất có thể.', 'tu_luan', null, null, ngay_bat_dau + 68)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Số cần tìm là: $13 \times 29 + 12 = 377 + 12 = 389$.', 'Số dư lớn nhất có thể khi chia cho $13$ là $12$.
Số cần tìm là: $13 \times 29 + 12 = 377 + 12 = 389$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 70 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Dấu hiệu chia hết và phép chia có dư' and de_bai = 'Thực hiện các phép chia sau:
a) $53:7$   b) $123:60$   c) $458:7$   d) $5223:9$') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Dấu hiệu chia hết và phép chia có dư', 1, 'Thực hiện các phép chia sau:
a) $53:7$   b) $123:60$   c) $458:7$   d) $5223:9$', 'tu_luan', null, null, ngay_bat_dau + 69)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'a) $53:7 = 7$ dư $4$.   b) $123:60 = 2$ dư $3$.; c) $458:7 = 65$ dư $3$.   d) $5223:9 = 580$ dư $3$.', 'a) $53:7 = 7$ dư $4$.   b) $123:60 = 2$ dư $3$.
c) $458:7 = 65$ dư $3$.   d) $5223:9 = 580$ dư $3$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 71 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Dấu hiệu chia hết và phép chia có dư' and de_bai = 'Tìm số tự nhiên $x$, biết: $x:21 = 19$ dư $7$') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Dấu hiệu chia hết và phép chia có dư', 1, 'Tìm số tự nhiên $x$, biết: $x:21 = 19$ dư $7$', 'tu_luan', null, null, ngay_bat_dau + 70)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$x = 21 \times 19 + 7 = 399 + 7 = 406$.', '$x = 21 \times 19 + 7 = 399 + 7 = 406$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 72 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Dấu hiệu chia hết và phép chia có dư' and de_bai = 'Tìm số tự nhiên $x$, biết: $(x + 5):7 = 8$ dư $4$') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Dấu hiệu chia hết và phép chia có dư', 1, 'Tìm số tự nhiên $x$, biết: $(x + 5):7 = 8$ dư $4$', 'tu_luan', null, null, ngay_bat_dau + 71)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$x + 5 = 7 \times 8 + 4 = 60 \Rightarrow x = 55$.', '$x + 5 = 7 \times 8 + 4 = 60 \Rightarrow x = 55$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 73 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Dấu hiệu chia hết và phép chia có dư' and de_bai = 'Tìm số tự nhiên $x$, biết: $112:(x + 1) = 11$ dư $2$') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Dấu hiệu chia hết và phép chia có dư', 1, 'Tìm số tự nhiên $x$, biết: $112:(x + 1) = 11$ dư $2$', 'tu_luan', null, null, ngay_bat_dau + 72)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$11 \times (x + 1) = 112 - 2 = 110 \Rightarrow x + 1 = 10 \Rightarrow x = 9$ (thỏa mãn số dư $2 < 10$).', '$11 \times (x + 1) = 112 - 2 = 110 \Rightarrow x + 1 = 10 \Rightarrow x = 9$ (thỏa mãn số dư $2 < 10$).');
    so_moi := so_moi + 1;
  end if;

  -- Câu 74 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Dấu hiệu chia hết và phép chia có dư' and de_bai = 'Tìm số tự nhiên $x$, biết: $(79 - x):7 = 10$ dư $6$') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Dấu hiệu chia hết và phép chia có dư', 1, 'Tìm số tự nhiên $x$, biết: $(79 - x):7 = 10$ dư $6$', 'tu_luan', null, null, ngay_bat_dau + 73)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$79 - x = 7 \times 10 + 6 = 76 \Rightarrow x = 3$.', '$79 - x = 7 \times 10 + 6 = 76 \Rightarrow x = 3$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 75 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Dấu hiệu chia hết và phép chia có dư' and de_bai = 'Đoàn khách du lịch có $50$ người, muốn thuê xe loại $4$ chỗ ngồi. Hỏi cần thuê ít nhất bao nhiêu xe để chở hết số khách đó?') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Dấu hiệu chia hết và phép chia có dư', 1, 'Đoàn khách du lịch có $50$ người, muốn thuê xe loại $4$ chỗ ngồi. Hỏi cần thuê ít nhất bao nhiêu xe để chở hết số khách đó?', 'tu_luan', null, null, ngay_bat_dau + 74)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'cần thuê ít nhất $12 + 1 = 13$ (xe).', 'Ta có $50:4 = 12$ (dư $2$).
$12$ xe chở được $48$ người, còn $2$ người cần thêm $1$ xe. Vậy cần thuê ít nhất $12 + 1 = 13$ (xe).');
    so_moi := so_moi + 1;
  end if;

  -- Câu 76 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Dấu hiệu chia hết và phép chia có dư' and de_bai = 'Cần có ít nhất bao nhiêu thuyền để chở hết $78$ người của đoàn văn công qua sông, biết rằng mỗi thuyền chỉ ngồi được nhiều nhất là $6$ người, kể cả người lái thuyền?') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Dấu hiệu chia hết và phép chia có dư', 1, 'Cần có ít nhất bao nhiêu thuyền để chở hết $78$ người của đoàn văn công qua sông, biết rằng mỗi thuyền chỉ ngồi được nhiều nhất là $6$ người, kể cả người lái thuyền?', 'tu_luan', null, null, ngay_bat_dau + 75)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'cần ít nhất $15 + 1 = 16$ (thuyền).', 'Mỗi thuyền ngồi được nhiều nhất $6$ người kể cả người lái nên mỗi thuyền chở được nhiều nhất $6 - 1 = 5$ (người) của đoàn.
$78:5 = 15$ (dư $3$). $15$ thuyền chở được $75$ người, còn $3$ người cần thêm $1$ thuyền.
Vậy cần ít nhất $15 + 1 = 16$ (thuyền).');
    so_moi := so_moi + 1;
  end if;

  -- Câu 77 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Dấu hiệu chia hết và phép chia có dư' and de_bai = 'Tìm số tự nhiên $a$, biết rằng khi lấy $a$ chia cho $18$ thì được số dư là $5$, còn khi lấy $a$ chia cho $6$ thì được thương là $30$ và còn dư.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Dấu hiệu chia hết và phép chia có dư', 1, 'Tìm số tự nhiên $a$, biết rằng khi lấy $a$ chia cho $18$ thì được số dư là $5$, còn khi lấy $a$ chia cho $6$ thì được thương là $30$ và còn dư.', 'tu_luan', null, null, ngay_bat_dau + 76)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$a = 185$.', '$a$ chia cho $6$ được thương là $30$ và còn dư nên $a = 6 \times 30 + r$ với $0 < r < 6$, tức là $181 \leq a \leq 185$.
$a$ chia cho $18$ dư $5$ nên $a = 18 \times q + 5$. Với $q = 10$ thì $a = 185$ (thuộc khoảng trên); $q = 9$ thì $a = 167$ và $q = 11$ thì $a = 203$ (không thuộc khoảng trên).
Vậy $a = 185$.');
    so_moi := so_moi + 1;
  end if;

  -- ================= SO SÁNH PHÂN SỐ =================

  -- Câu 78 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'So sánh phân số' and de_bai = 'So sánh các phân số sau: $\frac{1}{3}$ và $\frac{1}{2}$') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'So sánh phân số', 1, 'So sánh các phân số sau: $\frac{1}{3}$ và $\frac{1}{2}$', 'tu_luan', null, null, ngay_bat_dau + 77)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Hai phân số có cùng tử số $1$, mà $3 > 2$ nên $\frac{1}{3} < \frac{1}{2}$.', 'Hai phân số có cùng tử số $1$, mà $3 > 2$ nên $\frac{1}{3} < \frac{1}{2}$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 79 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'So sánh phân số' and de_bai = 'So sánh các phân số sau: $\frac{2}{5}$ và $\frac{1}{3}$.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'So sánh phân số', 1, 'So sánh các phân số sau: $\frac{2}{5}$ và $\frac{1}{3}$.', 'tu_luan', null, null, ngay_bat_dau + 78)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$\frac{2}{5} = \frac{6}{15}$; $\frac{1}{3} = \frac{5}{15}$. Vì $6 > 5$ nên $\frac{2}{5} > \frac{1}{3}$.', '$\frac{2}{5} = \frac{6}{15}$; $\frac{1}{3} = \frac{5}{15}$. Vì $6 > 5$ nên $\frac{2}{5} > \frac{1}{3}$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 80 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'So sánh phân số' and de_bai = 'So sánh các phân số: $\frac{3}{4}$ và $\frac{4}{5}$') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'So sánh phân số', 1, 'So sánh các phân số: $\frac{3}{4}$ và $\frac{4}{5}$', 'tu_luan', null, null, ngay_bat_dau + 79)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$1 - \frac{3}{4} = \frac{1}{4}$; $1 - \frac{4}{5} = \frac{1}{5}$. Vì $\frac{1}{4} > \frac{1}{5}$ nên $\frac{3}{4} < \frac{4}{5}$ (phân số nào có phần bù lớn hơn thì phân số đó nhỏ hơn).', '$1 - \frac{3}{4} = \frac{1}{4}$; $1 - \frac{4}{5} = \frac{1}{5}$. Vì $\frac{1}{4} > \frac{1}{5}$ nên $\frac{3}{4} < \frac{4}{5}$ (phân số nào có phần bù lớn hơn thì phân số đó nhỏ hơn).');
    so_moi := so_moi + 1;
  end if;

  -- Câu 81 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'So sánh phân số' and de_bai = 'So sánh các phân số: $\frac{7}{9}$ và $\frac{5}{7}$.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'So sánh phân số', 1, 'So sánh các phân số: $\frac{7}{9}$ và $\frac{5}{7}$.', 'tu_luan', null, null, ngay_bat_dau + 80)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$1 - \frac{7}{9} = \frac{2}{9}$; $1 - \frac{5}{7} = \frac{2}{7}$. Vì $\frac{2}{9} < \frac{2}{7}$ nên $\frac{7}{9} > \frac{5}{7}$.', '$1 - \frac{7}{9} = \frac{2}{9}$; $1 - \frac{5}{7} = \frac{2}{7}$. Vì $\frac{2}{9} < \frac{2}{7}$ nên $\frac{7}{9} > \frac{5}{7}$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 82 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'So sánh phân số' and de_bai = 'So sánh các phân số: $\frac{n}{n + 1}$ và $\frac{n + 1}{n + 2}$ với $n$ là số tự nhiên') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'So sánh phân số', 1, 'So sánh các phân số: $\frac{n}{n + 1}$ và $\frac{n + 1}{n + 2}$ với $n$ là số tự nhiên', 'tu_luan', null, null, ngay_bat_dau + 81)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$1 - \frac{n}{n + 1} = \frac{1}{n + 1}$; $1 - \frac{n + 1}{n + 2} = \frac{1}{n + 2}$. Vì $\frac{1}{n + 1} > \frac{1}{n + 2}$ nên $\frac{n}{n + 1} < \frac{n + 1}{n + 2}$.', '$1 - \frac{n}{n + 1} = \frac{1}{n + 1}$; $1 - \frac{n + 1}{n + 2} = \frac{1}{n + 2}$. Vì $\frac{1}{n + 1} > \frac{1}{n + 2}$ nên $\frac{n}{n + 1} < \frac{n + 1}{n + 2}$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 83 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'So sánh phân số' and de_bai = 'So sánh các phân số: $\frac{n}{n + 2}$ và $\frac{n + 1}{n + 3}$ với $n$ là số tự nhiên.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'So sánh phân số', 1, 'So sánh các phân số: $\frac{n}{n + 2}$ và $\frac{n + 1}{n + 3}$ với $n$ là số tự nhiên.', 'tu_luan', null, null, ngay_bat_dau + 82)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$1 - \frac{n}{n + 2} = \frac{2}{n + 2}$; $1 - \frac{n + 1}{n + 3} = \frac{2}{n + 3}$. Vì $\frac{2}{n + 2} > \frac{2}{n + 3}$ nên $\frac{n}{n + 2} < \frac{n + 1}{n + 3}$.', '$1 - \frac{n}{n + 2} = \frac{2}{n + 2}$; $1 - \frac{n + 1}{n + 3} = \frac{2}{n + 3}$. Vì $\frac{2}{n + 2} > \frac{2}{n + 3}$ nên $\frac{n}{n + 2} < \frac{n + 1}{n + 3}$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 84 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'So sánh phân số' and de_bai = 'So sánh các phân số: $\frac{20}{19}$ và $\frac{19}{18}$') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'So sánh phân số', 1, 'So sánh các phân số: $\frac{20}{19}$ và $\frac{19}{18}$', 'tu_luan', null, null, ngay_bat_dau + 83)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$\frac{20}{19} - 1 = \frac{1}{19}$; $\frac{19}{18} - 1 = \frac{1}{18}$. Vì $\frac{1}{19} < \frac{1}{18}$ nên $\frac{20}{19} < \frac{19}{18}$ (phân số nào có phần hơn nhỏ hơn thì phân số đó nhỏ hơn).', '$\frac{20}{19} - 1 = \frac{1}{19}$; $\frac{19}{18} - 1 = \frac{1}{18}$. Vì $\frac{1}{19} < \frac{1}{18}$ nên $\frac{20}{19} < \frac{19}{18}$ (phân số nào có phần hơn nhỏ hơn thì phân số đó nhỏ hơn).');
    so_moi := so_moi + 1;
  end if;

  -- Câu 85 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'So sánh phân số' and de_bai = 'So sánh các phân số: $\frac{7}{5}$ và $\frac{11}{9}$.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'So sánh phân số', 1, 'So sánh các phân số: $\frac{7}{5}$ và $\frac{11}{9}$.', 'tu_luan', null, null, ngay_bat_dau + 84)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$\frac{7}{5} - 1 = \frac{2}{5}$; $\frac{11}{9} - 1 = \frac{2}{9}$. Vì $\frac{2}{5} > \frac{2}{9}$ nên $\frac{7}{5} > \frac{11}{9}$.', '$\frac{7}{5} - 1 = \frac{2}{5}$; $\frac{11}{9} - 1 = \frac{2}{9}$. Vì $\frac{2}{5} > \frac{2}{9}$ nên $\frac{7}{5} > \frac{11}{9}$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 86 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'So sánh phân số' and de_bai = 'So sánh các phân số: $\frac{n + 1}{n}$ và $\frac{n + 2}{n + 1}$ với $n$ là số tự nhiên khác $0$') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'So sánh phân số', 2, 'So sánh các phân số: $\frac{n + 1}{n}$ và $\frac{n + 2}{n + 1}$ với $n$ là số tự nhiên khác $0$', 'tu_luan', null, null, ngay_bat_dau + 85)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$\frac{n + 1}{n} - 1 = \frac{1}{n}$; $\frac{n + 2}{n + 1} - 1 = \frac{1}{n + 1}$. Vì $\frac{1}{n} > \frac{1}{n + 1}$ nên $\frac{n + 1}{n} > \frac{n + 2}{n + 1}$.', '$\frac{n + 1}{n} - 1 = \frac{1}{n}$; $\frac{n + 2}{n + 1} - 1 = \frac{1}{n + 1}$. Vì $\frac{1}{n} > \frac{1}{n + 1}$ nên $\frac{n + 1}{n} > \frac{n + 2}{n + 1}$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 87 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'So sánh phân số' and de_bai = 'So sánh các phân số: $\frac{n + 2}{n}$ và $\frac{n + 3}{n + 1}$ với $n$ là số tự nhiên khác $0$.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'So sánh phân số', 2, 'So sánh các phân số: $\frac{n + 2}{n}$ và $\frac{n + 3}{n + 1}$ với $n$ là số tự nhiên khác $0$.', 'tu_luan', null, null, ngay_bat_dau + 86)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$\frac{n + 2}{n} - 1 = \frac{2}{n}$; $\frac{n + 3}{n + 1} - 1 = \frac{2}{n + 1}$. Vì $\frac{2}{n} > \frac{2}{n + 1}$ nên $\frac{n + 2}{n} > \frac{n + 3}{n + 1}$.', '$\frac{n + 2}{n} - 1 = \frac{2}{n}$; $\frac{n + 3}{n + 1} - 1 = \frac{2}{n + 1}$. Vì $\frac{2}{n} > \frac{2}{n + 1}$ nên $\frac{n + 2}{n} > \frac{n + 3}{n + 1}$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 88 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'So sánh phân số' and de_bai = 'So sánh: $\frac{2021 + 2022}{2022 + 2023}$ và $\frac{2021}{2022} + \frac{2022}{2023}$.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'So sánh phân số', 2, 'So sánh: $\frac{2021 + 2022}{2022 + 2023}$ và $\frac{2021}{2022} + \frac{2022}{2023}$.', 'tu_luan', null, null, ngay_bat_dau + 87)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$\frac{2021 + 2022}{2022 + 2023} < \frac{2021}{2022} + \frac{2022}{2023}$.', 'Ta có: $\frac{2021 + 2022}{2022 + 2023} = \frac{2021}{2022 + 2023} + \frac{2022}{2022 + 2023}$.
Vì $\frac{2021}{2022 + 2023} < \frac{2021}{2022}$ và $\frac{2022}{2022 + 2023} < \frac{2022}{2023}$ (cùng tử, mẫu lớn hơn thì phân số nhỏ hơn) nên:
$\frac{2021 + 2022}{2022 + 2023} < \frac{2021}{2022} + \frac{2022}{2023}$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 89 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'So sánh phân số' and de_bai = 'So sánh các phân số: $\frac{5}{8}$ và $\frac{5}{9}$') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'So sánh phân số', 1, 'So sánh các phân số: $\frac{5}{8}$ và $\frac{5}{9}$', 'tu_luan', null, null, ngay_bat_dau + 88)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Cùng tử số $5$, mà $8 < 9$ nên $\frac{5}{8} > \frac{5}{9}$.', 'Cùng tử số $5$, mà $8 < 9$ nên $\frac{5}{8} > \frac{5}{9}$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 90 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'So sánh phân số' and de_bai = 'So sánh các phân số: $\frac{2}{3}$ và $\frac{3}{5}$.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'So sánh phân số', 1, 'So sánh các phân số: $\frac{2}{3}$ và $\frac{3}{5}$.', 'tu_luan', null, null, ngay_bat_dau + 89)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$\frac{2}{3} = \frac{10}{15}$; $\frac{3}{5} = \frac{9}{15}$. Vì $10 > 9$ nên $\frac{2}{3} > \frac{3}{5}$.', '$\frac{2}{3} = \frac{10}{15}$; $\frac{3}{5} = \frac{9}{15}$. Vì $10 > 9$ nên $\frac{2}{3} > \frac{3}{5}$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 91 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'So sánh phân số' and de_bai = 'So sánh các phân số: $\frac{3}{4}$ và $\frac{2022}{2023}$') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'So sánh phân số', 1, 'So sánh các phân số: $\frac{3}{4}$ và $\frac{2022}{2023}$', 'tu_luan', null, null, ngay_bat_dau + 90)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$1 - \frac{3}{4} = \frac{1}{4}$; $1 - \frac{2022}{2023} = \frac{1}{2023}$. Vì $\frac{1}{4} > \frac{1}{2023}$ nên $\frac{3}{4} < \frac{2022}{2023}$.', '$1 - \frac{3}{4} = \frac{1}{4}$; $1 - \frac{2022}{2023} = \frac{1}{2023}$. Vì $\frac{1}{4} > \frac{1}{2023}$ nên $\frac{3}{4} < \frac{2022}{2023}$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 92 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'So sánh phân số' and de_bai = 'So sánh các phân số: $\frac{12}{13}$ và $\frac{14}{15}$.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'So sánh phân số', 1, 'So sánh các phân số: $\frac{12}{13}$ và $\frac{14}{15}$.', 'tu_luan', null, null, ngay_bat_dau + 91)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$1 - \frac{12}{13} = \frac{1}{13}$; $1 - \frac{14}{15} = \frac{1}{15}$. Vì $\frac{1}{13} > \frac{1}{15}$ nên $\frac{12}{13} < \frac{14}{15}$.', '$1 - \frac{12}{13} = \frac{1}{13}$; $1 - \frac{14}{15} = \frac{1}{15}$. Vì $\frac{1}{13} > \frac{1}{15}$ nên $\frac{12}{13} < \frac{14}{15}$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 93 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'So sánh phân số' and de_bai = 'So sánh các phân số: $\frac{a}{a + 1}$ và $\frac{a + 1}{a + 2}$ với $a$ là số tự nhiên') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'So sánh phân số', 1, 'So sánh các phân số: $\frac{a}{a + 1}$ và $\frac{a + 1}{a + 2}$ với $a$ là số tự nhiên', 'tu_luan', null, null, ngay_bat_dau + 92)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$1 - \frac{a}{a + 1} = \frac{1}{a + 1} > \frac{1}{a + 2} = 1 - \frac{a + 1}{a + 2}$ nên $\frac{a}{a + 1} < \frac{a + 1}{a + 2}$.', '$1 - \frac{a}{a + 1} = \frac{1}{a + 1} > \frac{1}{a + 2} = 1 - \frac{a + 1}{a + 2}$ nên $\frac{a}{a + 1} < \frac{a + 1}{a + 2}$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 94 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'So sánh phân số' and de_bai = 'So sánh các phân số: $\frac{n + 2}{n + 3}$ và $\frac{n + 4}{n + 5}$ với $n$ là số tự nhiên.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'So sánh phân số', 1, 'So sánh các phân số: $\frac{n + 2}{n + 3}$ và $\frac{n + 4}{n + 5}$ với $n$ là số tự nhiên.', 'tu_luan', null, null, ngay_bat_dau + 93)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$1 - \frac{n + 2}{n + 3} = \frac{1}{n + 3} > \frac{1}{n + 5} = 1 - \frac{n + 4}{n + 5}$ nên $\frac{n + 2}{n + 3} < \frac{n + 4}{n + 5}$.', '$1 - \frac{n + 2}{n + 3} = \frac{1}{n + 3} > \frac{1}{n + 5} = 1 - \frac{n + 4}{n + 5}$ nên $\frac{n + 2}{n + 3} < \frac{n + 4}{n + 5}$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 95 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'So sánh phân số' and de_bai = 'So sánh các phân số: $\frac{5}{3}$ và $\frac{13}{11}$') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'So sánh phân số', 1, 'So sánh các phân số: $\frac{5}{3}$ và $\frac{13}{11}$', 'tu_luan', null, null, ngay_bat_dau + 94)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$\frac{5}{3} - 1 = \frac{2}{3}$; $\frac{13}{11} - 1 = \frac{2}{11}$. Vì $\frac{2}{3} > \frac{2}{11}$ nên $\frac{5}{3} > \frac{13}{11}$.', '$\frac{5}{3} - 1 = \frac{2}{3}$; $\frac{13}{11} - 1 = \frac{2}{11}$. Vì $\frac{2}{3} > \frac{2}{11}$ nên $\frac{5}{3} > \frac{13}{11}$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 96 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'So sánh phân số' and de_bai = 'So sánh các phân số: $\frac{2022}{2021}$ và $\frac{2021}{2020}$.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'So sánh phân số', 1, 'So sánh các phân số: $\frac{2022}{2021}$ và $\frac{2021}{2020}$.', 'tu_luan', null, null, ngay_bat_dau + 95)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$\frac{2022}{2021} - 1 = \frac{1}{2021}$; $\frac{2021}{2020} - 1 = \frac{1}{2020}$. Vì $\frac{1}{2021} < \frac{1}{2020}$ nên $\frac{2022}{2021} < \frac{2021}{2020}$.', '$\frac{2022}{2021} - 1 = \frac{1}{2021}$; $\frac{2021}{2020} - 1 = \frac{1}{2020}$. Vì $\frac{1}{2021} < \frac{1}{2020}$ nên $\frac{2022}{2021} < \frac{2021}{2020}$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 97 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'So sánh phân số' and de_bai = 'So sánh các phân số: $\frac{b + 1}{b}$ và $\frac{b + 6}{b + 5}$ với $b$ là số tự nhiên khác $0$') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'So sánh phân số', 1, 'So sánh các phân số: $\frac{b + 1}{b}$ và $\frac{b + 6}{b + 5}$ với $b$ là số tự nhiên khác $0$', 'tu_luan', null, null, ngay_bat_dau + 96)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$\frac{b + 1}{b} - 1 = \frac{1}{b} > \frac{1}{b + 5} = \frac{b + 6}{b + 5} - 1$ nên $\frac{b + 1}{b} > \frac{b + 6}{b + 5}$.', '$\frac{b + 1}{b} - 1 = \frac{1}{b} > \frac{1}{b + 5} = \frac{b + 6}{b + 5} - 1$ nên $\frac{b + 1}{b} > \frac{b + 6}{b + 5}$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 98 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'So sánh phân số' and de_bai = 'So sánh: $\frac{2021 + 2022 + 2023}{2022 + 2023 + 2024}$ và $\frac{2021}{2022} + \frac{2022}{2023} + \frac{2023}{2024}$.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'So sánh phân số', 1, 'So sánh: $\frac{2021 + 2022 + 2023}{2022 + 2023 + 2024}$ và $\frac{2021}{2022} + \frac{2022}{2023} + \frac{2023}{2024}$.', 'tu_luan', null, null, ngay_bat_dau + 97)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$\frac{2021 + 2022 + 2023}{2022 + 2023 + 2024} < \frac{2021}{2022} + \frac{2022}{2023} + \frac{2023}{2024}$.', 'Đặt $M = 2022 + 2023 + 2024$. Ta có:
$\frac{2021 + 2022 + 2023}{M} = \frac{2021}{M} + \frac{2022}{M} + \frac{2023}{M}$.
Vì $M > 2022$; $M > 2023$; $M > 2024$ nên $\frac{2021}{M} < \frac{2021}{2022}$; $\frac{2022}{M} < \frac{2022}{2023}$; $\frac{2023}{M} < \frac{2023}{2024}$.
Do đó $\frac{2021 + 2022 + 2023}{2022 + 2023 + 2024} < \frac{2021}{2022} + \frac{2022}{2023} + \frac{2023}{2024}$.');
    so_moi := so_moi + 1;
  end if;

  -- ================= TỔNG CÁC PHÂN SỐ CÓ QUY LUẬT =================

  -- Câu 99 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Tổng các phân số có quy luật' and de_bai = 'Tính các tổng sau: $A = \frac{1}{1 \times 2} + \frac{1}{2 \times 3} + \ldots + \frac{1}{99 \times 100}$') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Tổng các phân số có quy luật', 3, 'Tính các tổng sau: $A = \frac{1}{1 \times 2} + \frac{1}{2 \times 3} + \ldots + \frac{1}{99 \times 100}$', 'tu_luan', null, null, ngay_bat_dau + 98)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$A = \left( 1 - \frac{1}{2} \right) + \left( \frac{1}{2} - \frac{1}{3} \right) + \ldots + \left( \frac{1}{99} - \frac{1}{100} \right) = 1 - \frac{1}{100} = \frac{99}{100}$.', '$A = \left( 1 - \frac{1}{2} \right) + \left( \frac{1}{2} - \frac{1}{3} \right) + \ldots + \left( \frac{1}{99} - \frac{1}{100} \right) = 1 - \frac{1}{100} = \frac{99}{100}$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 100 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Tổng các phân số có quy luật' and de_bai = 'Tính các tổng sau: $B = \frac{2}{2 \times 4} + \frac{2}{4 \times 6} + \ldots + \frac{2}{98 \times 100}$.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Tổng các phân số có quy luật', 3, 'Tính các tổng sau: $B = \frac{2}{2 \times 4} + \frac{2}{4 \times 6} + \ldots + \frac{2}{98 \times 100}$.', 'tu_luan', null, null, ngay_bat_dau + 99)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$B = \left( \frac{1}{2} - \frac{1}{4} \right) + \left( \frac{1}{4} - \frac{1}{6} \right) + \ldots + \left( \frac{1}{98} - \frac{1}{100} \right) = \frac{1}{2} - \frac{1}{100} = \frac{49}{100}$.', '$B = \left( \frac{1}{2} - \frac{1}{4} \right) + \left( \frac{1}{4} - \frac{1}{6} \right) + \ldots + \left( \frac{1}{98} - \frac{1}{100} \right) = \frac{1}{2} - \frac{1}{100} = \frac{49}{100}$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 101 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Tổng các phân số có quy luật' and de_bai = 'Tính các tổng sau: $A = \frac{1}{1 \times 3} + \frac{1}{3 \times 5} + \ldots + \frac{1}{97 \times 99}$') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Tổng các phân số có quy luật', 3, 'Tính các tổng sau: $A = \frac{1}{1 \times 3} + \frac{1}{3 \times 5} + \ldots + \frac{1}{97 \times 99}$', 'tu_luan', null, null, ngay_bat_dau + 100)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$\Rightarrow A = \frac{98}{99}:2 = \frac{49}{99}$.', '$2 \times A = \frac{2}{1 \times 3} + \frac{2}{3 \times 5} + \ldots + \frac{2}{97 \times 99} = 1 - \frac{1}{3} + \frac{1}{3} - \frac{1}{5} + \ldots + \frac{1}{97} - \frac{1}{99} = 1 - \frac{1}{99} = \frac{98}{99}$.
$\Rightarrow A = \frac{98}{99}:2 = \frac{49}{99}$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 102 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Tổng các phân số có quy luật' and de_bai = 'Tính các tổng sau: $B = \frac{1}{2 \times 4} + \frac{1}{4 \times 6} + \ldots + \frac{1}{98 \times 100}$.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Tổng các phân số có quy luật', 3, 'Tính các tổng sau: $B = \frac{1}{2 \times 4} + \frac{1}{4 \times 6} + \ldots + \frac{1}{98 \times 100}$.', 'tu_luan', null, null, ngay_bat_dau + 101)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$2 \times B = \frac{1}{2} - \frac{1}{100} = \frac{49}{100}$ (theo Bài 1b) $\Rightarrow B = \frac{49}{200}$.', '$2 \times B = \frac{1}{2} - \frac{1}{100} = \frac{49}{100}$ (theo Bài 1b) $\Rightarrow B = \frac{49}{200}$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 103 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Tổng các phân số có quy luật' and de_bai = 'Tính: $C = \frac{1}{7} + \frac{1}{91} + \frac{1}{247} + \frac{1}{475} + \frac{1}{775} + \frac{1}{1147}$.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Tổng các phân số có quy luật', 3, 'Tính: $C = \frac{1}{7} + \frac{1}{91} + \frac{1}{247} + \frac{1}{475} + \frac{1}{775} + \frac{1}{1147}$.', 'tu_luan', null, null, ngay_bat_dau + 102)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$\Rightarrow C = \frac{36}{37}:6 = \frac{6}{37}$.', '$C = \frac{1}{1 \times 7} + \frac{1}{7 \times 13} + \frac{1}{13 \times 19} + \frac{1}{19 \times 25} + \frac{1}{25 \times 31} + \frac{1}{31 \times 37}$.
$6 \times C = 1 - \frac{1}{7} + \frac{1}{7} - \frac{1}{13} + \ldots + \frac{1}{31} - \frac{1}{37} = 1 - \frac{1}{37} = \frac{36}{37}$.
$\Rightarrow C = \frac{36}{37}:6 = \frac{6}{37}$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 104 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Tổng các phân số có quy luật' and de_bai = 'Tính tổng sau: $S = \frac{1}{1 \times 2 \times 3} + \frac{1}{2 \times 3 \times 4} + \ldots + \frac{1}{98 \times 99 \times 100}$.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Tổng các phân số có quy luật', 3, 'Tính tổng sau: $S = \frac{1}{1 \times 2 \times 3} + \frac{1}{2 \times 3 \times 4} + \ldots + \frac{1}{98 \times 99 \times 100}$.', 'tu_luan', null, null, ngay_bat_dau + 103)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$\Rightarrow S = \frac{4949}{19\, 800}$.', 'Ta có: $\frac{2}{n \times (n + 1) \times (n + 2)} = \frac{1}{n \times (n + 1)} - \frac{1}{(n + 1) \times (n + 2)}$.
$2 \times S = \frac{1}{1 \times 2} - \frac{1}{2 \times 3} + \frac{1}{2 \times 3} - \frac{1}{3 \times 4} + \ldots + \frac{1}{98 \times 99} - \frac{1}{99 \times 100}$
$= \frac{1}{2} - \frac{1}{9900} = \frac{4949}{9900}$.
$\Rightarrow S = \frac{4949}{19\, 800}$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 105 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Tổng các phân số có quy luật' and de_bai = 'Tính $S = \frac{1}{3} + \frac{1}{6} + \frac{1}{12} + \frac{1}{24} + \frac{1}{48} + \frac{1}{96}$.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Tổng các phân số có quy luật', 3, 'Tính $S = \frac{1}{3} + \frac{1}{6} + \frac{1}{12} + \frac{1}{24} + \frac{1}{48} + \frac{1}{96}$.', 'tu_luan', null, null, ngay_bat_dau + 104)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$2 \times S - S = \frac{2}{3} - \frac{1}{96} \Rightarrow S = \frac{64}{96} - \frac{1}{96} = \frac{63}{96} = \frac{21}{32}$.', '$2 \times S = \frac{2}{3} + \frac{1}{3} + \frac{1}{6} + \frac{1}{12} + \frac{1}{24} + \frac{1}{48}$.
$2 \times S - S = \frac{2}{3} - \frac{1}{96} \Rightarrow S = \frac{64}{96} - \frac{1}{96} = \frac{63}{96} = \frac{21}{32}$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 106 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Tổng các phân số có quy luật' and de_bai = 'Tính $A = 2 + \frac{2}{3} + \frac{2}{9} + \frac{2}{27} + \ldots + \frac{2}{729} + \frac{2}{2187}$.
Phân số Ai Cập là các phân số có tử số bằng $1$.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Tổng các phân số có quy luật', 3, 'Tính $A = 2 + \frac{2}{3} + \frac{2}{9} + \frac{2}{27} + \ldots + \frac{2}{729} + \frac{2}{2187}$.
Phân số Ai Cập là các phân số có tử số bằng $1$.', 'tu_luan', null, null, ngay_bat_dau + 105)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$3 \times A - A = 6 - \frac{2}{2187} \Rightarrow 2 \times A = \frac{13\, 122 - 2}{2187} = \frac{13\, 120}{2187} \Rightarrow A = \frac{6560}{2187}$.', '$3 \times A = 6 + 2 + \frac{2}{3} + \frac{2}{9} + \ldots + \frac{2}{729}$.
$3 \times A - A = 6 - \frac{2}{2187} \Rightarrow 2 \times A = \frac{13\, 122 - 2}{2187} = \frac{13\, 120}{2187} \Rightarrow A = \frac{6560}{2187}$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 107 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Tổng các phân số có quy luật' and de_bai = 'Viết phân số $\frac{11}{16}$ thành tổng của ba phân số có tử số đều bằng $1$.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Tổng các phân số có quy luật', 3, 'Viết phân số $\frac{11}{16}$ thành tổng của ba phân số có tử số đều bằng $1$.', 'tu_luan', null, null, ngay_bat_dau + 106)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$\frac{11}{16} = \frac{8}{16} + \frac{2}{16} + \frac{1}{16} = \frac{1}{2} + \frac{1}{8} + \frac{1}{16}$.', 'Ta có $11 = 8 + 2 + 1$ và $8$, $2$, $1$ đều là ước của $16$. Do đó:
$\frac{11}{16} = \frac{8}{16} + \frac{2}{16} + \frac{1}{16} = \frac{1}{2} + \frac{1}{8} + \frac{1}{16}$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 108 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Tổng các phân số có quy luật' and de_bai = 'Tính: $M = \frac{1 + \frac{1}{3} + \frac{1}{5} + \frac{1}{7} + \ldots + \frac{1}{97} + \frac{1}{99}}{\frac{1}{1 \times 99} + \frac{1}{3 \times 97} + \frac{1}{5 \times 95} + \ldots + \frac{1}{97 \times 3} + \frac{1}{99 \times 1}}$.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Tổng các phân số có quy luật', 3, 'Tính: $M = \frac{1 + \frac{1}{3} + \frac{1}{5} + \frac{1}{7} + \ldots + \frac{1}{97} + \frac{1}{99}}{\frac{1}{1 \times 99} + \frac{1}{3 \times 97} + \frac{1}{5 \times 95} + \ldots + \frac{1}{97 \times 3} + \frac{1}{99 \times 1}}$.', 'tu_luan', null, null, ngay_bat_dau + 107)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$M = T:\frac{T}{50} = 50$.', 'Gọi tử số là $T = 1 + \frac{1}{3} + \frac{1}{5} + \ldots + \frac{1}{99}$.
Ta có: $\frac{1}{k \times (100 - k)} = \frac{1}{100} \times \frac{100}{k \times (100 - k)} = \frac{1}{100} \times \left( \frac{1}{k} + \frac{1}{100 - k} \right)$.
Do đó mẫu số bằng:
$\frac{1}{100} \times \left\lbrack \left( 1 + \frac{1}{99} \right) + \left( \frac{1}{3} + \frac{1}{97} \right) + \ldots + \left( \frac{1}{99} + 1 \right) \right\rbrack = \frac{1}{100} \times 2 \times T = \frac{T}{50}$.
Vậy $M = T:\frac{T}{50} = 50$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 109 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Tổng các phân số có quy luật' and de_bai = 'Tính các tổng sau: $A = \frac{1}{1 \times 2} + \frac{1}{2 \times 3} + \ldots + \frac{1}{49 \times 50}$') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Tổng các phân số có quy luật', 3, 'Tính các tổng sau: $A = \frac{1}{1 \times 2} + \frac{1}{2 \times 3} + \ldots + \frac{1}{49 \times 50}$', 'tu_luan', null, null, ngay_bat_dau + 108)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$A = 1 - \frac{1}{2} + \frac{1}{2} - \frac{1}{3} + \ldots + \frac{1}{49} - \frac{1}{50} = 1 - \frac{1}{50} = \frac{49}{50}$.', '$A = 1 - \frac{1}{2} + \frac{1}{2} - \frac{1}{3} + \ldots + \frac{1}{49} - \frac{1}{50} = 1 - \frac{1}{50} = \frac{49}{50}$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 110 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Tổng các phân số có quy luật' and de_bai = 'Tính các tổng sau: $B = \frac{2}{2 \times 4} + \frac{2}{4 \times 6} + \ldots + \frac{2}{48 \times 50}$') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Tổng các phân số có quy luật', 3, 'Tính các tổng sau: $B = \frac{2}{2 \times 4} + \frac{2}{4 \times 6} + \ldots + \frac{2}{48 \times 50}$', 'tu_luan', null, null, ngay_bat_dau + 109)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$B = \frac{1}{2} - \frac{1}{4} + \frac{1}{4} - \frac{1}{6} + \ldots + \frac{1}{48} - \frac{1}{50} = \frac{1}{2} - \frac{1}{50} = \frac{12}{25}$.', '$B = \frac{1}{2} - \frac{1}{4} + \frac{1}{4} - \frac{1}{6} + \ldots + \frac{1}{48} - \frac{1}{50} = \frac{1}{2} - \frac{1}{50} = \frac{12}{25}$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 111 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Tổng các phân số có quy luật' and de_bai = 'Tính các tổng sau: $C = \frac{1}{12} + \frac{1}{20} + \frac{1}{30} + \ldots + \frac{1}{380}$.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Tổng các phân số có quy luật', 3, 'Tính các tổng sau: $C = \frac{1}{12} + \frac{1}{20} + \frac{1}{30} + \ldots + \frac{1}{380}$.', 'tu_luan', null, null, ngay_bat_dau + 110)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$C = \frac{1}{3 \times 4} + \frac{1}{4 \times 5} + \frac{1}{5 \times 6} + \ldots + \frac{1}{19 \times 20} = \frac{1}{3} - \frac{1}{20} = \frac{17}{60}$.', '$C = \frac{1}{3 \times 4} + \frac{1}{4 \times 5} + \frac{1}{5 \times 6} + \ldots + \frac{1}{19 \times 20} = \frac{1}{3} - \frac{1}{20} = \frac{17}{60}$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 112 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Tổng các phân số có quy luật' and de_bai = 'Tính các tổng sau: $B = \frac{1}{2 \times 4} + \frac{1}{4 \times 6} + \ldots + \frac{1}{98 \times 100}$') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Tổng các phân số có quy luật', 3, 'Tính các tổng sau: $B = \frac{1}{2 \times 4} + \frac{1}{4 \times 6} + \ldots + \frac{1}{98 \times 100}$', 'tu_luan', null, null, ngay_bat_dau + 111)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$B = \frac{49}{200}$ (như Bài 2b trên lớp).', '$B = \frac{49}{200}$ (như Bài 2b trên lớp).');
    so_moi := so_moi + 1;
  end if;

  -- Câu 113 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Tổng các phân số có quy luật' and de_bai = 'Tính các tổng sau: $C = \frac{1}{3} + \frac{1}{15} + \frac{1}{35} + \ldots + \frac{1}{575}$.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Tổng các phân số có quy luật', 3, 'Tính các tổng sau: $C = \frac{1}{3} + \frac{1}{15} + \frac{1}{35} + \ldots + \frac{1}{575}$.', 'tu_luan', null, null, ngay_bat_dau + 112)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$2 \times C = 1 - \frac{1}{25} = \frac{24}{25} \Rightarrow C = \frac{12}{25}$.', '$C = \frac{1}{1 \times 3} + \frac{1}{3 \times 5} + \frac{1}{5 \times 7} + \ldots + \frac{1}{23 \times 25}$.
$2 \times C = 1 - \frac{1}{25} = \frac{24}{25} \Rightarrow C = \frac{12}{25}$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 114 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Tổng các phân số có quy luật' and de_bai = 'Tính tổng: $S = \frac{1}{1 \times 2 \times 3} + \frac{1}{2 \times 3 \times 4} + \ldots + \frac{1}{18 \times 19 \times 20}$.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Tổng các phân số có quy luật', 3, 'Tính tổng: $S = \frac{1}{1 \times 2 \times 3} + \frac{1}{2 \times 3 \times 4} + \ldots + \frac{1}{18 \times 19 \times 20}$.', 'tu_luan', null, null, ngay_bat_dau + 113)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$2 \times S = \frac{1}{1 \times 2} - \frac{1}{19 \times 20} = \frac{1}{2} - \frac{1}{380} = \frac{189}{380} \Rightarrow S = \frac{189}{760}$.', '$2 \times S = \frac{1}{1 \times 2} - \frac{1}{19 \times 20} = \frac{1}{2} - \frac{1}{380} = \frac{189}{380} \Rightarrow S = \frac{189}{760}$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 115 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Tổng các phân số có quy luật' and de_bai = 'Tính tổng: $A = \frac{1}{4} + \frac{1}{28} + \frac{1}{70} + \frac{1}{130} + \frac{1}{208} + \frac{1}{304}$.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Tổng các phân số có quy luật', 3, 'Tính tổng: $A = \frac{1}{4} + \frac{1}{28} + \frac{1}{70} + \frac{1}{130} + \frac{1}{208} + \frac{1}{304}$.', 'tu_luan', null, null, ngay_bat_dau + 114)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$3 \times A = 1 - \frac{1}{19} = \frac{18}{19} \Rightarrow A = \frac{6}{19}$.', '$A = \frac{1}{1 \times 4} + \frac{1}{4 \times 7} + \frac{1}{7 \times 10} + \frac{1}{10 \times 13} + \frac{1}{13 \times 16} + \frac{1}{16 \times 19}$.
$3 \times A = 1 - \frac{1}{19} = \frac{18}{19} \Rightarrow A = \frac{6}{19}$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 116 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Tổng các phân số có quy luật' and de_bai = 'Tính tổng: $B = \frac{2}{3} + \frac{2}{9} + \frac{2}{27} + \ldots + \frac{2}{6561}$.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Tổng các phân số có quy luật', 3, 'Tính tổng: $B = \frac{2}{3} + \frac{2}{9} + \frac{2}{27} + \ldots + \frac{2}{6561}$.', 'tu_luan', null, null, ngay_bat_dau + 115)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$3 \times B - B = 2 - \frac{2}{6561} \Rightarrow 2 \times B = \frac{13\, 120}{6561} \Rightarrow B = \frac{6560}{6561}$.', '$3 \times B = 2 + \frac{2}{3} + \frac{2}{9} + \ldots + \frac{2}{2187}$.
$3 \times B - B = 2 - \frac{2}{6561} \Rightarrow 2 \times B = \frac{13\, 120}{6561} \Rightarrow B = \frac{6560}{6561}$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 117 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Tổng các phân số có quy luật' and de_bai = 'Viết $\frac{21}{32}$ thành tổng các phân số Ai Cập.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Tổng các phân số có quy luật', 3, 'Viết $\frac{21}{32}$ thành tổng các phân số Ai Cập.', 'tu_luan', null, null, ngay_bat_dau + 116)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$\frac{21}{32} = \frac{16}{32} + \frac{4}{32} + \frac{1}{32} = \frac{1}{2} + \frac{1}{8} + \frac{1}{32}$.', 'Ta có $21 = 16 + 4 + 1$ và $16$, $4$, $1$ đều là ước của $32$. Do đó:
$\frac{21}{32} = \frac{16}{32} + \frac{4}{32} + \frac{1}{32} = \frac{1}{2} + \frac{1}{8} + \frac{1}{32}$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 118 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Tổng các phân số có quy luật' and de_bai = 'Cho $A = \frac{2012 + \frac{2011}{2} + \frac{2010}{3} + \frac{2009}{4} + \ldots + \frac{1}{2012}}{\frac{1}{2} + \frac{1}{3} + \frac{1}{4} + \ldots + \frac{1}{2012} + \frac{1}{2013}}$. Hỏi $A$ có chia hết cho $3$ hay không?') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Tổng các phân số có quy luật', 3, 'Cho $A = \frac{2012 + \frac{2011}{2} + \frac{2010}{3} + \frac{2009}{4} + \ldots + \frac{1}{2012}}{\frac{1}{2} + \frac{1}{3} + \frac{1}{4} + \ldots + \frac{1}{2012} + \frac{1}{2013}}$. Hỏi $A$ có chia hết cho $3$ hay không?', 'tu_luan', null, null, ngay_bat_dau + 117)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$A = 2013$. Vì $2 + 0 + 1 + 3 = 6\, \vdots \, 3$ nên $A$ chia hết cho $3$.', 'Tử số có $2012$ số hạng. Tách $2012 = 1 + 1 + \ldots + 1$ ($2012$ số $1$) rồi ghép mỗi số $1$ với một phân số phía sau:
Tử số $= \left( 1 + \frac{2011}{2} \right) + \left( 1 + \frac{2010}{3} \right) + \ldots + \left( 1 + \frac{1}{2012} \right) + 1$
$= \frac{2013}{2} + \frac{2013}{3} + \ldots + \frac{2013}{2012} + \frac{2013}{2013}$
$= 2013 \times \left( \frac{1}{2} + \frac{1}{3} + \ldots + \frac{1}{2012} + \frac{1}{2013} \right)$.
Do đó $A = 2013$. Vì $2 + 0 + 1 + 3 = 6\, \vdots \, 3$ nên $A$ chia hết cho $3$.');
    so_moi := so_moi + 1;
  end if;

  -- ================= SỐ TRUNG BÌNH CỘNG =================

  -- Câu 119 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Số trung bình cộng' and de_bai = 'Lớp 5A và 5B trung bình mỗi lớp có $22$ học sinh tiên tiến. Hỏi lớp 5B có bao nhiêu học sinh tiên tiến, biết lớp 5A có $24$ học sinh tiên tiến.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Số trung bình cộng', 2, 'Lớp 5A và 5B trung bình mỗi lớp có $22$ học sinh tiên tiến. Hỏi lớp 5B có bao nhiêu học sinh tiên tiến, biết lớp 5A có $24$ học sinh tiên tiến.', 'tu_luan', null, null, ngay_bat_dau + 118)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Lớp 5B có số học sinh tiên tiến là: $44 - 24 = 20$ (học sinh).', 'Tổng số học sinh tiên tiến của hai lớp: $22 \times 2 = 44$ (học sinh).
Lớp 5B có số học sinh tiên tiến là: $44 - 24 = 20$ (học sinh).');
    so_moi := so_moi + 1;
  end if;

  -- Câu 120 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Số trung bình cộng' and de_bai = 'Tìm trung bình cộng của tất cả các số có hai chữ số chia hết cho $4$ (các số đó cách đều nhau $4$ đơn vị).') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Số trung bình cộng', 2, 'Tìm trung bình cộng của tất cả các số có hai chữ số chia hết cho $4$ (các số đó cách đều nhau $4$ đơn vị).', 'tu_luan', null, null, ngay_bat_dau + 119)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$(12 + 96):2 = 54$.', 'Các số có hai chữ số chia hết cho $4$ là: $12;16;20;\ldots;96$. Đây là dãy cách đều nên trung bình cộng bằng trung bình cộng của số đầu và số cuối:
$(12 + 96):2 = 54$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 121 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Số trung bình cộng' and de_bai = 'Tìm ba số tự nhiên, biết hai số liền nhau hơn kém nhau $70$ đơn vị và trung bình cộng của ba số đó là $140$.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Số trung bình cộng', 2, 'Tìm ba số tự nhiên, biết hai số liền nhau hơn kém nhau $70$ đơn vị và trung bình cộng của ba số đó là $140$.', 'tu_luan', null, null, ngay_bat_dau + 120)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'ba số là: $70;140;210$.', 'Ba số cách đều nhau $70$ đơn vị nên số ở giữa bằng trung bình cộng của ba số, tức là $140$.
Số bé nhất: $140 - 70 = 70$; số lớn nhất: $140 + 70 = 210$.
Vậy ba số là: $70;140;210$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 122 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Số trung bình cộng' and de_bai = 'Tìm $5$ số có trung bình cộng bằng $155$, biết số sau gấp đôi số liền trước.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Số trung bình cộng', 2, 'Tìm $5$ số có trung bình cộng bằng $155$, biết số sau gấp đôi số liền trước.', 'tu_luan', null, null, ngay_bat_dau + 121)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'năm số là: $25;50;100;200;400$.', 'Tổng của $5$ số là: $155 \times 5 = 775$.
Coi số thứ nhất là $1$ phần thì các số tiếp theo lần lượt là $2$; $4$; $8$; $16$ phần. Tổng số phần: $1 + 2 + 4 + 8 + 16 = 31$ (phần).
Số thứ nhất: $775:31 = 25$. Vậy năm số là: $25;50;100;200;400$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 123 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Số trung bình cộng' and de_bai = 'Tìm $3$ số có trung bình cộng bằng $62$, biết mỗi số bằng $\frac{1}{5}$ số liền sau.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Số trung bình cộng', 3, 'Tìm $3$ số có trung bình cộng bằng $62$, biết mỗi số bằng $\frac{1}{5}$ số liền sau.', 'tu_luan', null, null, ngay_bat_dau + 122)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'ba số là: $6;30;150$.', 'Tổng của $3$ số là: $62 \times 3 = 186$.
Coi số thứ nhất là $1$ phần thì số thứ hai là $5$ phần, số thứ ba là $25$ phần. Tổng số phần: $1 + 5 + 25 = 31$ (phần).
Số thứ nhất: $186:31 = 6$. Vậy ba số là: $6;30;150$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 124 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Số trung bình cộng' and de_bai = 'Tuổi trung bình của $11$ cầu thủ một đội bóng đá là $22$ tuổi. Nếu không kể thủ môn thì tuổi trung bình của $10$ cầu thủ còn lại là $21$ tuổi. Hỏi thủ môn bao nhiêu tuổi?') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Số trung bình cộng', 3, 'Tuổi trung bình của $11$ cầu thủ một đội bóng đá là $22$ tuổi. Nếu không kể thủ môn thì tuổi trung bình của $10$ cầu thủ còn lại là $21$ tuổi. Hỏi thủ môn bao nhiêu tuổi?', 'tu_luan', null, null, ngay_bat_dau + 123)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Tuổi của thủ môn: $242 - 210 = 32$ (tuổi).', 'Tổng số tuổi của $11$ cầu thủ: $22 \times 11 = 242$ (tuổi).
Tổng số tuổi của $10$ cầu thủ (không kể thủ môn): $21 \times 10 = 210$ (tuổi).
Tuổi của thủ môn: $242 - 210 = 32$ (tuổi).');
    so_moi := so_moi + 1;
  end if;

  -- Câu 125 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Số trung bình cộng' and de_bai = 'Tuổi trung bình của hai anh em nhiều hơn tuổi em $3$ tuổi. Hỏi anh hơn em mấy tuổi?') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Số trung bình cộng', 3, 'Tuổi trung bình của hai anh em nhiều hơn tuổi em $3$ tuổi. Hỏi anh hơn em mấy tuổi?', 'tu_luan', null, null, ngay_bat_dau + 124)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'anh hơn em: $3 + 3 = 6$ (tuổi).', 'Tuổi trung bình của hai anh em nhiều hơn tuổi em $3$ tuổi nên cũng kém tuổi anh $3$ tuổi.
Vậy anh hơn em: $3 + 3 = 6$ (tuổi).');
    so_moi := so_moi + 1;
  end if;

  -- Câu 126 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Số trung bình cộng' and de_bai = 'Một tháng có $20$ lần kiểm tra, sau $10$ lần kiểm tra bạn An thấy điểm trung bình của mình là $7$. Hỏi còn $10$ lần kiểm tra nữa bạn An phải đạt được tất cả bao nhiêu điểm để điểm trung bình cả tháng là $8$?') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Số trung bình cộng', 3, 'Một tháng có $20$ lần kiểm tra, sau $10$ lần kiểm tra bạn An thấy điểm trung bình của mình là $7$. Hỏi còn $10$ lần kiểm tra nữa bạn An phải đạt được tất cả bao nhiêu điểm để điểm trung bình cả tháng là $8$?', 'tu_luan', null, null, ngay_bat_dau + 125)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$10$ lần còn lại An phải đạt tất cả: $160 - 70 = 90$ (điểm).', 'Tổng điểm cả tháng cần đạt: $8 \times 20 = 160$ (điểm).
Tổng điểm $10$ lần đầu: $7 \times 10 = 70$ (điểm).
$10$ lần còn lại An phải đạt tất cả: $160 - 70 = 90$ (điểm).');
    so_moi := so_moi + 1;
  end if;

  -- Câu 127 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Số trung bình cộng' and de_bai = 'Một con gà và một con vịt nặng tất cả là $5\,\text{kg}$, con gà đó và một con ngỗng nặng tất cả là $9\,\text{kg}$, con ngỗng đó và con vịt đó nặng tất cả là $10\,\text{kg}$. Hỏi trung bình mỗi con nặng mấy ki-lô-gam?') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Số trung bình cộng', 3, 'Một con gà và một con vịt nặng tất cả là $5\,\text{kg}$, con gà đó và một con ngỗng nặng tất cả là $9\,\text{kg}$, con ngỗng đó và con vịt đó nặng tất cả là $10\,\text{kg}$. Hỏi trung bình mỗi con nặng mấy ki-lô-gam?', 'tu_luan', null, null, ngay_bat_dau + 126)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Tổng khối lượng ba con: $24:2 = 12\,\left( \text{kg} \right)$. Trung bình mỗi con nặng: $12:3 = 4\,\left( \text{kg} \right)$.', 'Cộng ba lần cân ta được hai lần khối lượng của cả ba con: $5 + 9 + 10 = 24\,\left( \text{kg} \right)$.
Tổng khối lượng ba con: $24:2 = 12\,\left( \text{kg} \right)$. Trung bình mỗi con nặng: $12:3 = 4\,\left( \text{kg} \right)$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 128 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Số trung bình cộng' and de_bai = '$a$ là số có một chữ số, $b$ là số có hai chữ số, $c$ là số có ba chữ số. Trung bình cộng của $3$ số đó là $369$. Tìm $a$, $b$, $c$.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Số trung bình cộng', 3, '$a$ là số có một chữ số, $b$ là số có hai chữ số, $c$ là số có ba chữ số. Trung bình cộng của $3$ số đó là $369$. Tìm $a$, $b$, $c$.', 'tu_luan', null, null, ngay_bat_dau + 127)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$a = 9$; $b = 99$; $c = 999$.', 'Tổng của ba số: $369 \times 3 = 1107$.
$a + b$ lớn nhất là $9 + 99 = 108$ nên $c \geq 1107 - 108 = 999$. Mà $c$ là số có ba chữ số nên $c = 999$, khi đó $a + b = 108$ nên $a = 9$, $b = 99$.
Vậy $a = 9$; $b = 99$; $c = 999$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 129 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Số trung bình cộng' and de_bai = 'Tìm $3$ số tự nhiên, biết hai số liền nhau hơn kém nhau $70$ đơn vị và trung bình cộng của ba số đó là $140$.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Số trung bình cộng', 2, 'Tìm $3$ số tự nhiên, biết hai số liền nhau hơn kém nhau $70$ đơn vị và trung bình cộng của ba số đó là $140$.', 'tu_luan', null, null, ngay_bat_dau + 128)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Giống Bài 3 trên lớp: ba số là $70;140;210$.', 'Giống Bài 3 trên lớp: ba số là $70;140;210$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 130 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Số trung bình cộng' and de_bai = 'Tìm số có hai chữ số biết trung bình cộng hai chữ số đó bằng $6$ và chữ số này gấp $2$ lần chữ số kia.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Số trung bình cộng', 2, 'Tìm số có hai chữ số biết trung bình cộng hai chữ số đó bằng $6$ và chữ số này gấp $2$ lần chữ số kia.', 'tu_luan', null, null, ngay_bat_dau + 129)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'số cần tìm là $48$ hoặc $84$.', 'Tổng hai chữ số: $6 \times 2 = 12$. Coi chữ số bé là $1$ phần thì chữ số lớn là $2$ phần.
Chữ số bé: $12:3 = 4$; chữ số lớn: $8$. Vậy số cần tìm là $48$ hoặc $84$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 131 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Số trung bình cộng' and de_bai = 'Tìm số có $3$ chữ số, biết trung bình cộng $3$ chữ số bằng $2$ và chữ số hàng trăm bằng tổng các chữ số hàng chục và hàng đơn vị.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Số trung bình cộng', 2, 'Tìm số có $3$ chữ số, biết trung bình cộng $3$ chữ số bằng $2$ và chữ số hàng trăm bằng tổng các chữ số hàng chục và hàng đơn vị.', 'tu_luan', null, null, ngay_bat_dau + 130)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Các số cần tìm: $303;312;321;330$.', 'Tổng ba chữ số: $2 \times 3 = 6$. Chữ số hàng trăm bằng tổng hai chữ số còn lại nên chữ số hàng trăm là $6:2 = 3$, tổng chữ số hàng chục và hàng đơn vị là $3$.
Các số cần tìm: $303;312;321;330$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 132 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Số trung bình cộng' and de_bai = 'Ba số có trung bình cộng bằng $112$, xóa chữ số $0$ ở cuối số thứ nhất thì được số thứ hai, số thứ nhất gấp đôi số thứ ba. Tìm $3$ số đó.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Số trung bình cộng', 2, 'Ba số có trung bình cộng bằng $112$, xóa chữ số $0$ ở cuối số thứ nhất thì được số thứ hai, số thứ nhất gấp đôi số thứ ba. Tìm $3$ số đó.', 'tu_luan', null, null, ngay_bat_dau + 131)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'ba số là: $210;21;105$.', 'Tổng ba số: $112 \times 3 = 336$.
Xóa chữ số $0$ ở cuối số thứ nhất thì được số thứ hai nên số thứ nhất gấp $10$ lần số thứ hai. Coi số thứ hai là $2$ phần thì số thứ nhất là $20$ phần, số thứ ba là $20:2 = 10$ phần.
Tổng số phần: $2 + 20 + 10 = 32$ (phần). Một phần là: $336:32 = \text{10,5}$.
Số thứ hai: $\text{10,5} \times 2 = 21$; số thứ nhất: $210$; số thứ ba: $105$.
Vậy ba số là: $210;21;105$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 133 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Số trung bình cộng' and de_bai = 'Lớp 5A, 5B, 5C trồng cây. Biết trung bình cộng số cây $3$ lớp trồng được là $220$ cây và nếu lớp 5A trồng bớt đi $30$ cây, lớp 5B trồng thêm $80$ cây, lớp 5C trồng thêm $40$ cây thì số cây $3$ lớp trồng được sẽ bằng nhau. Tính số cây mỗi lớp đã trồng.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Số trung bình cộng', 2, 'Lớp 5A, 5B, 5C trồng cây. Biết trung bình cộng số cây $3$ lớp trồng được là $220$ cây và nếu lớp 5A trồng bớt đi $30$ cây, lớp 5B trồng thêm $80$ cây, lớp 5C trồng thêm $40$ cây thì số cây $3$ lớp trồng được sẽ bằng nhau. Tính số cây mỗi lớp đã trồng.', 'tu_luan', null, null, ngay_bat_dau + 132)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Lớp 5A trồng: $250 + 30 = 280$ (cây); lớp 5B trồng: $250 - 80 = 170$ (cây); lớp 5C trồng: $250 - 40 = 210$ (cây).', 'Tổng số cây ba lớp đã trồng: $220 \times 3 = 660$ (cây).
Nếu thay đổi như đề bài thì tổng số cây là: $660 - 30 + 80 + 40 = 750$ (cây), và mỗi lớp có $750:3 = 250$ (cây).
Lớp 5A trồng: $250 + 30 = 280$ (cây); lớp 5B trồng: $250 - 80 = 170$ (cây); lớp 5C trồng: $250 - 40 = 210$ (cây).');
    so_moi := so_moi + 1;
  end if;

  -- Câu 134 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Số trung bình cộng' and de_bai = 'Tìm số trung bình cộng của tất cả các số, mỗi số có đủ ba chữ số $3,4,5$.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Số trung bình cộng', 2, 'Tìm số trung bình cộng của tất cả các số, mỗi số có đủ ba chữ số $3,4,5$.', 'tu_luan', null, null, ngay_bat_dau + 133)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Trung bình cộng: $2664:6 = 444$.', 'Các số có đủ ba chữ số $3,4,5$ là: $345;354;435;453;534;543$ (có $6$ số).
Mỗi chữ số đứng ở mỗi hàng $2$ lần nên tổng các số là: $(3 + 4 + 5) \times 2 \times 111 = 2664$.
Trung bình cộng: $2664:6 = 444$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 135 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Số trung bình cộng' and de_bai = 'Để đánh số trang của một cuốn sách, trung bình mỗi trang phải dùng $2$ chữ số. Hỏi quyển sách đó có bao nhiêu trang?') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Số trung bình cộng', 2, 'Để đánh số trang của một cuốn sách, trung bình mỗi trang phải dùng $2$ chữ số. Hỏi quyển sách đó có bao nhiêu trang?', 'tu_luan', null, null, ngay_bat_dau + 134)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'quyển sách có $108$ trang.', 'Trung bình mỗi trang dùng $2$ chữ số. Các trang từ $1$ đến $9$ mỗi trang dùng $1$ chữ số nên thiếu tất cả $9$ chữ số so với trung bình.
Các trang có ba chữ số, mỗi trang thừa $1$ chữ số. Cần $9$ trang có ba chữ số để bù vào: từ trang $100$ đến trang $108$.
Vậy quyển sách có $108$ trang.');
    so_moi := so_moi + 1;
  end if;

  -- ================= TỔNG – TỈ VÀ HIỆU – TỈ =================

  -- Câu 136 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Tổng – tỉ và hiệu – tỉ' and de_bai = 'Tuổi mẹ và An là $36$ tuổi. Tuổi mẹ bằng $\frac{7}{2}$ tuổi An. Hỏi mỗi người bao nhiêu tuổi?') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Tổng – tỉ và hiệu – tỉ', 2, 'Tuổi mẹ và An là $36$ tuổi. Tuổi mẹ bằng $\frac{7}{2}$ tuổi An. Hỏi mỗi người bao nhiêu tuổi?', 'tu_luan', null, null, ngay_bat_dau + 135)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Giá trị một phần: $36:9 = 4$ (tuổi). Tuổi An: $4 \times 2 = 8$ (tuổi); tuổi mẹ: $4 \times 7 = 28$ (tuổi).', 'Coi tuổi An là $2$ phần thì tuổi mẹ là $7$ phần. Tổng số phần: $2 + 7 = 9$ (phần).
Giá trị một phần: $36:9 = 4$ (tuổi). Tuổi An: $4 \times 2 = 8$ (tuổi); tuổi mẹ: $4 \times 7 = 28$ (tuổi).');
    so_moi := so_moi + 1;
  end if;

  -- Câu 137 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Tổng – tỉ và hiệu – tỉ' and de_bai = 'An có nhiều hơn Bình $12$ quyển vở. Tìm số vở của mỗi bạn. Biết rằng số vở của An gấp $4$ lần số vở của Bình.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Tổng – tỉ và hiệu – tỉ', 2, 'An có nhiều hơn Bình $12$ quyển vở. Tìm số vở của mỗi bạn. Biết rằng số vở của An gấp $4$ lần số vở của Bình.', 'tu_luan', null, null, ngay_bat_dau + 136)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Giá trị một phần: $12:3 = 4$ (quyển). Bình có $4$ quyển vở; An có $4 \times 4 = 16$ (quyển vở).', 'Coi số vở của Bình là $1$ phần thì số vở của An là $4$ phần. Hiệu số phần: $4 - 1 = 3$ (phần).
Giá trị một phần: $12:3 = 4$ (quyển). Bình có $4$ quyển vở; An có $4 \times 4 = 16$ (quyển vở).');
    so_moi := so_moi + 1;
  end if;

  -- Câu 138 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Tổng – tỉ và hiệu – tỉ' and de_bai = 'Một hình chữ nhật có chu vi là $350\,\text{m}$, chiều rộng bằng $\frac{3}{4}$ chiều dài. Tìm chiều dài, chiều rộng của hình chữ nhật đó.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Tổng – tỉ và hiệu – tỉ', 2, 'Một hình chữ nhật có chu vi là $350\,\text{m}$, chiều rộng bằng $\frac{3}{4}$ chiều dài. Tìm chiều dài, chiều rộng của hình chữ nhật đó.', 'tu_luan', null, null, ngay_bat_dau + 137)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Giá trị một phần: $175:7 = 25\,\left( \text{m} \right)$. Chiều dài: $25 \times 4 = 100\,\left( \text{m} \right)$; chiều rộng: $25 \times 3 = 75\,\left( \text{m} \right)$.', 'Nửa chu vi hình chữ nhật: $350:2 = 175\,\left( \text{m} \right)$.
Coi chiều rộng là $3$ phần thì chiều dài là $4$ phần. Tổng số phần: $3 + 4 = 7$ (phần).
Giá trị một phần: $175:7 = 25\,\left( \text{m} \right)$. Chiều dài: $25 \times 4 = 100\,\left( \text{m} \right)$; chiều rộng: $25 \times 3 = 75\,\left( \text{m} \right)$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 139 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Tổng – tỉ và hiệu – tỉ' and de_bai = 'Số thứ nhất bằng $\frac{2}{5}$ số thứ hai. Tìm hai số đó, biết rằng nếu viết thêm vào số thứ nhất $120$ đơn vị và bớt số thứ hai đi $243$ đơn vị thì hai số bằng nhau.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Tổng – tỉ và hiệu – tỉ', 2, 'Số thứ nhất bằng $\frac{2}{5}$ số thứ hai. Tìm hai số đó, biết rằng nếu viết thêm vào số thứ nhất $120$ đơn vị và bớt số thứ hai đi $243$ đơn vị thì hai số bằng nhau.', 'tu_luan', null, null, ngay_bat_dau + 138)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Giá trị một phần: $363:3 = 121$. Số thứ nhất: $121 \times 2 = 242$; số thứ hai: $121 \times 5 = 605$.', 'Thêm vào số thứ nhất $120$ đơn vị và bớt số thứ hai $243$ đơn vị thì hai số bằng nhau nên số thứ hai hơn số thứ nhất: $120 + 243 = 363$.
Coi số thứ nhất là $2$ phần thì số thứ hai là $5$ phần. Hiệu số phần: $5 - 2 = 3$ (phần).
Giá trị một phần: $363:3 = 121$. Số thứ nhất: $121 \times 2 = 242$; số thứ hai: $121 \times 5 = 605$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 140 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Tổng – tỉ và hiệu – tỉ' and de_bai = 'Bố hơn con $30$ tuổi, biết $\frac{1}{2}$ tuổi con bằng $\frac{1}{8}$ tuổi bố và bằng $\frac{1}{14}$ tuổi ông. Tính tuổi mỗi người hiện nay.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Tổng – tỉ và hiệu – tỉ', 3, 'Bố hơn con $30$ tuổi, biết $\frac{1}{2}$ tuổi con bằng $\frac{1}{8}$ tuổi bố và bằng $\frac{1}{14}$ tuổi ông. Tính tuổi mỗi người hiện nay.', 'tu_luan', null, null, ngay_bat_dau + 139)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Tuổi con: $5 \times 2 = 10$ (tuổi); tuổi bố: $5 \times 8 = 40$ (tuổi); tuổi ông: $5 \times 14 = 70$ (tuổi).', '$\frac{1}{2}$ tuổi con $= \frac{1}{8}$ tuổi bố $= \frac{1}{14}$ tuổi ông. Coi $\frac{1}{2}$ tuổi con là $1$ phần thì tuổi con là $2$ phần, tuổi bố là $8$ phần, tuổi ông là $14$ phần.
Bố hơn con: $8 - 2 = 6$ (phần) ứng với $30$ tuổi. Giá trị một phần: $30:6 = 5$ (tuổi).
Tuổi con: $5 \times 2 = 10$ (tuổi); tuổi bố: $5 \times 8 = 40$ (tuổi); tuổi ông: $5 \times 14 = 70$ (tuổi).');
    so_moi := so_moi + 1;
  end if;

  -- Câu 141 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Tổng – tỉ và hiệu – tỉ' and de_bai = 'Có hai thùng đựng $96$ lít dầu. $5$ lần thùng thứ nhất bằng $3$ lần thùng thứ hai. Hỏi mỗi thùng đựng bao nhiêu lít dầu?') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Tổng – tỉ và hiệu – tỉ', 3, 'Có hai thùng đựng $96$ lít dầu. $5$ lần thùng thứ nhất bằng $3$ lần thùng thứ hai. Hỏi mỗi thùng đựng bao nhiêu lít dầu?', 'tu_luan', null, null, ngay_bat_dau + 140)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Thùng thứ nhất: $12 \times 3 = 36$ (lít); thùng thứ hai: $12 \times 5 = 60$ (lít).', '$5$ lần thùng thứ nhất bằng $3$ lần thùng thứ hai nên thùng thứ nhất bằng $\frac{3}{5}$ thùng thứ hai. Coi thùng thứ nhất là $3$ phần thì thùng thứ hai là $5$ phần.
Tổng số phần: $3 + 5 = 8$ (phần). Giá trị một phần: $96:8 = 12$ (lít).
Thùng thứ nhất: $12 \times 3 = 36$ (lít); thùng thứ hai: $12 \times 5 = 60$ (lít).');
    so_moi := so_moi + 1;
  end if;

  -- Câu 142 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Tổng – tỉ và hiệu – tỉ' and de_bai = 'Tìm hai số tự nhiên, biết trung bình cộng của chúng bằng $120$ và $\frac{1}{3}$ số thứ nhất bằng $\frac{1}{7}$ số thứ hai.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Tổng – tỉ và hiệu – tỉ', 3, 'Tìm hai số tự nhiên, biết trung bình cộng của chúng bằng $120$ và $\frac{1}{3}$ số thứ nhất bằng $\frac{1}{7}$ số thứ hai.', 'tu_luan', null, null, ngay_bat_dau + 141)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Giá trị một phần: $240:10 = 24$. Số thứ nhất: $24 \times 3 = 72$; số thứ hai: $24 \times 7 = 168$.', 'Tổng hai số: $120 \times 2 = 240$.
$\frac{1}{3}$ số thứ nhất bằng $\frac{1}{7}$ số thứ hai nên coi số thứ nhất là $3$ phần thì số thứ hai là $7$ phần. Tổng số phần: $10$ (phần).
Giá trị một phần: $240:10 = 24$. Số thứ nhất: $24 \times 3 = 72$; số thứ hai: $24 \times 7 = 168$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 143 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Tổng – tỉ và hiệu – tỉ' and de_bai = 'Mẹ sinh con khi $24$ tuổi. Biết hiện nay tuổi mẹ gấp $4$ lần tuổi con. Tính tuổi mẹ sau hai năm nữa.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Tổng – tỉ và hiệu – tỉ', 3, 'Mẹ sinh con khi $24$ tuổi. Biết hiện nay tuổi mẹ gấp $4$ lần tuổi con. Tính tuổi mẹ sau hai năm nữa.', 'tu_luan', null, null, ngay_bat_dau + 142)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Tuổi mẹ sau hai năm nữa: $32 + 2 = 34$ (tuổi).', 'Mẹ sinh con khi $24$ tuổi nên mẹ luôn hơn con $24$ tuổi.
Hiện nay coi tuổi con là $1$ phần thì tuổi mẹ là $4$ phần. Hiệu số phần: $3$ (phần).
Tuổi con hiện nay: $24:3 = 8$ (tuổi); tuổi mẹ hiện nay: $8 \times 4 = 32$ (tuổi).
Tuổi mẹ sau hai năm nữa: $32 + 2 = 34$ (tuổi).');
    so_moi := so_moi + 1;
  end if;

  -- Câu 144 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Tổng – tỉ và hiệu – tỉ' and de_bai = 'Một miếng đất hình chữ nhật có chu vi $200\,\text{m}$, chiều dài gấp $3$ lần chiều rộng. Tính diện tích hình chữ nhật đó.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Tổng – tỉ và hiệu – tỉ', 2, 'Một miếng đất hình chữ nhật có chu vi $200\,\text{m}$, chiều dài gấp $3$ lần chiều rộng. Tính diện tích hình chữ nhật đó.', 'tu_luan', null, null, ngay_bat_dau + 143)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Diện tích: $75 \times 25 = 1875\,\left( \text{m}^{2} \right)$.', 'Nửa chu vi: $200:2 = 100\,\left( \text{m} \right)$. Coi chiều rộng là $1$ phần thì chiều dài là $3$ phần, tổng $4$ phần.
Chiều rộng: $100:4 = 25\,\left( \text{m} \right)$; chiều dài: $25 \times 3 = 75\,\left( \text{m} \right)$.
Diện tích: $75 \times 25 = 1875\,\left( \text{m}^{2} \right)$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 145 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Tổng – tỉ và hiệu – tỉ' and de_bai = 'Mảnh đất hình chữ nhật có chiều rộng bằng $\frac{3}{5}$ chiều dài. Biết rằng nếu giảm chiều dài $9\,\text{m}$ và tăng chiều rộng thêm $7\,\text{m}$ thì mảnh đất có dạng hình vuông. Tính diện tích mảnh đất hình chữ nhật đó.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Tổng – tỉ và hiệu – tỉ', 2, 'Mảnh đất hình chữ nhật có chiều rộng bằng $\frac{3}{5}$ chiều dài. Biết rằng nếu giảm chiều dài $9\,\text{m}$ và tăng chiều rộng thêm $7\,\text{m}$ thì mảnh đất có dạng hình vuông. Tính diện tích mảnh đất hình chữ nhật đó.', 'tu_luan', null, null, ngay_bat_dau + 144)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Diện tích mảnh đất: $40 \times 24 = 960\,\left( \text{m}^{2} \right)$.', 'Giảm chiều dài $9\,\text{m}$ và tăng chiều rộng $7\,\text{m}$ thì được hình vuông nên chiều dài hơn chiều rộng: $9 + 7 = 16\,\left( \text{m} \right)$.
Coi chiều rộng là $3$ phần thì chiều dài là $5$ phần. Hiệu số phần: $2$ (phần). Giá trị một phần: $16:2 = 8\,\left( \text{m} \right)$.
Chiều rộng: $8 \times 3 = 24\,\left( \text{m} \right)$; chiều dài: $8 \times 5 = 40\,\left( \text{m} \right)$.
Diện tích mảnh đất: $40 \times 24 = 960\,\left( \text{m}^{2} \right)$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 146 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Tổng – tỉ và hiệu – tỉ' and de_bai = 'Lớp 5A có $\frac{1}{3}$ số học sinh nam bằng $\frac{1}{5}$ số học sinh nữ. Biết số học sinh nữ hơn số học sinh nam là $10$ bạn. Tìm số học sinh nam, số học sinh nữ của lớp 5A.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Tổng – tỉ và hiệu – tỉ', 2, 'Lớp 5A có $\frac{1}{3}$ số học sinh nam bằng $\frac{1}{5}$ số học sinh nữ. Biết số học sinh nữ hơn số học sinh nam là $10$ bạn. Tìm số học sinh nam, số học sinh nữ của lớp 5A.', 'tu_luan', null, null, ngay_bat_dau + 145)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Giá trị một phần: $10:2 = 5$ (bạn). Số học sinh nam: $5 \times 3 = 15$ (bạn); số học sinh nữ: $5 \times 5 = 25$ (bạn).', '$\frac{1}{3}$ số nam bằng $\frac{1}{5}$ số nữ nên coi số nam là $3$ phần thì số nữ là $5$ phần. Hiệu số phần: $2$ (phần).
Giá trị một phần: $10:2 = 5$ (bạn). Số học sinh nam: $5 \times 3 = 15$ (bạn); số học sinh nữ: $5 \times 5 = 25$ (bạn).');
    so_moi := so_moi + 1;
  end if;

  -- Câu 147 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Tổng – tỉ và hiệu – tỉ' and de_bai = 'Tổng của hai số bằng số lớn nhất có hai chữ số. Tỉ số của hai số đó là $\frac{4}{5}$. Tìm hai số đó.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Tổng – tỉ và hiệu – tỉ', 2, 'Tổng của hai số bằng số lớn nhất có hai chữ số. Tỉ số của hai số đó là $\frac{4}{5}$. Tìm hai số đó.', 'tu_luan', null, null, ngay_bat_dau + 146)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Số bé: $11 \times 4 = 44$; số lớn: $11 \times 5 = 55$.', 'Số lớn nhất có hai chữ số là $99$, nên tổng hai số là $99$.
Coi số bé là $4$ phần thì số lớn là $5$ phần. Tổng số phần: $9$ (phần). Giá trị một phần: $99:9 = 11$.
Số bé: $11 \times 4 = 44$; số lớn: $11 \times 5 = 55$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 148 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Tổng – tỉ và hiệu – tỉ' and de_bai = 'Hiện nay tuổi mẹ gấp $4$ lần tuổi con, trước đây $6$ năm tuổi mẹ gấp $13$ lần tuổi con. Hỏi hiện nay mẹ bao nhiêu tuổi? Con bao nhiêu tuổi?') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Tổng – tỉ và hiệu – tỉ', 2, 'Hiện nay tuổi mẹ gấp $4$ lần tuổi con, trước đây $6$ năm tuổi mẹ gấp $13$ lần tuổi con. Hỏi hiện nay mẹ bao nhiêu tuổi? Con bao nhiêu tuổi?', 'tu_luan', null, null, ngay_bat_dau + 147)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Tuổi con hiện nay: $2 \times 4 = 8$ (tuổi); tuổi mẹ hiện nay: $8 \times 4 = 32$ (tuổi).', 'Hiệu số tuổi của mẹ và con không đổi.
Hiện nay coi tuổi con là $1$ phần thì tuổi mẹ là $4$ phần, hiệu số tuổi là $3$ phần.
Trước đây $6$ năm, coi tuổi con là $1$ phần nhỏ thì tuổi mẹ là $13$ phần nhỏ, hiệu số tuổi là $12$ phần nhỏ.
Vì hiệu không đổi nên $3$ phần $= 12$ phần nhỏ, tức là $1$ phần $= 4$ phần nhỏ. Như vậy tuổi con hiện nay là $4$ phần nhỏ, tuổi con trước đây là $1$ phần nhỏ.
$6$ năm ứng với $4 - 1 = 3$ (phần nhỏ). Một phần nhỏ: $6:3 = 2$ (tuổi).
Tuổi con hiện nay: $2 \times 4 = 8$ (tuổi); tuổi mẹ hiện nay: $8 \times 4 = 32$ (tuổi).');
    so_moi := so_moi + 1;
  end if;

  -- ================= TÌM HAI SỐ BIẾT TỔNG – HIỆU =================

  -- Câu 149 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Tìm hai số biết tổng – hiệu' and de_bai = 'Tuổi bố và tuổi con cộng lại bằng $48$. Bố hơn con $36$ tuổi. Hỏi bố bao nhiêu tuổi, con bao nhiêu tuổi?') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Tìm hai số biết tổng – hiệu', 2, 'Tuổi bố và tuổi con cộng lại bằng $48$. Bố hơn con $36$ tuổi. Hỏi bố bao nhiêu tuổi, con bao nhiêu tuổi?', 'tu_luan', null, null, ngay_bat_dau + 148)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Tuổi bố: $(48 + 36):2 = 42$ (tuổi). Tuổi con: $48 - 42 = 6$ (tuổi).', 'Tuổi bố: $(48 + 36):2 = 42$ (tuổi). Tuổi con: $48 - 42 = 6$ (tuổi).');
    so_moi := so_moi + 1;
  end if;

  -- Câu 150 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Tìm hai số biết tổng – hiệu' and de_bai = 'Có $40$ học sinh đang tập bơi, trong đó có số em biết bơi ít hơn số em chưa biết bơi là $10$ em. Hỏi có bao nhiêu em biết bơi, bao nhiêu em không biết bơi?') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Tìm hai số biết tổng – hiệu', 2, 'Có $40$ học sinh đang tập bơi, trong đó có số em biết bơi ít hơn số em chưa biết bơi là $10$ em. Hỏi có bao nhiêu em biết bơi, bao nhiêu em không biết bơi?', 'tu_luan', null, null, ngay_bat_dau + 149)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Số em biết bơi: $(40 - 10):2 = 15$ (em). Số em chưa biết bơi: $40 - 15 = 25$ (em).', 'Số em biết bơi: $(40 - 10):2 = 15$ (em). Số em chưa biết bơi: $40 - 15 = 25$ (em).');
    so_moi := so_moi + 1;
  end if;

  -- Câu 151 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Tìm hai số biết tổng – hiệu' and de_bai = 'Hai lớp 5A và 5B có tất cả $82$ học sinh. Nếu chuyển $2$ học sinh ở lớp 5A sang lớp 5B thì số học sinh hai lớp sẽ bằng nhau. Tính số học sinh của mỗi lớp.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Tìm hai số biết tổng – hiệu', 2, 'Hai lớp 5A và 5B có tất cả $82$ học sinh. Nếu chuyển $2$ học sinh ở lớp 5A sang lớp 5B thì số học sinh hai lớp sẽ bằng nhau. Tính số học sinh của mỗi lớp.', 'tu_luan', null, null, ngay_bat_dau + 150)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Lớp 5A: $(82 + 4):2 = 43$ (học sinh); lớp 5B: $82 - 43 = 39$ (học sinh).', 'Chuyển $2$ học sinh từ 5A sang 5B thì hai lớp bằng nhau nên lớp 5A hơn lớp 5B: $2 \times 2 = 4$ (học sinh).
Lớp 5A: $(82 + 4):2 = 43$ (học sinh); lớp 5B: $82 - 43 = 39$ (học sinh).');
    so_moi := so_moi + 1;
  end if;

  -- Câu 152 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Tìm hai số biết tổng – hiệu' and de_bai = 'Hai thùng dầu có tất cả $116$ lít. Nếu chuyển $6$ lít từ thùng thứ nhất sang thùng thứ hai thì lượng dầu ở hai thùng bằng nhau. Hỏi mỗi thùng có bao nhiêu lít dầu?') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Tìm hai số biết tổng – hiệu', 2, 'Hai thùng dầu có tất cả $116$ lít. Nếu chuyển $6$ lít từ thùng thứ nhất sang thùng thứ hai thì lượng dầu ở hai thùng bằng nhau. Hỏi mỗi thùng có bao nhiêu lít dầu?', 'tu_luan', null, null, ngay_bat_dau + 151)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Thùng thứ nhất: $(116 + 12):2 = 64$ (lít); thùng thứ hai: $116 - 64 = 52$ (lít).', 'Thùng thứ nhất hơn thùng thứ hai: $6 \times 2 = 12$ (lít).
Thùng thứ nhất: $(116 + 12):2 = 64$ (lít); thùng thứ hai: $116 - 64 = 52$ (lít).');
    so_moi := so_moi + 1;
  end if;

  -- Câu 153 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Tìm hai số biết tổng – hiệu' and de_bai = 'Bố hơn con $32$ tuổi. Biết $5$ năm nữa tổng số tuổi của $2$ bố con là $62$ tuổi. Tính tuổi hai bố con hiện nay.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Tìm hai số biết tổng – hiệu', 3, 'Bố hơn con $32$ tuổi. Biết $5$ năm nữa tổng số tuổi của $2$ bố con là $62$ tuổi. Tính tuổi hai bố con hiện nay.', 'tu_luan', null, null, ngay_bat_dau + 152)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Tuổi bố: $(52 + 32):2 = 42$ (tuổi); tuổi con: $52 - 42 = 10$ (tuổi).', 'Tổng số tuổi hai bố con hiện nay: $62 - 5 \times 2 = 52$ (tuổi).
Tuổi bố: $(52 + 32):2 = 42$ (tuổi); tuổi con: $52 - 42 = 10$ (tuổi).');
    so_moi := so_moi + 1;
  end if;

  -- Câu 154 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Tìm hai số biết tổng – hiệu' and de_bai = 'Trên một bãi cỏ, người ta đếm được $100$ cái chân vừa gà vừa chó. Biết số chân chó nhiều hơn chân gà là $12$ chiếc. Hỏi có bao nhiêu con gà, bao nhiêu con chó?') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Tìm hai số biết tổng – hiệu', 3, 'Trên một bãi cỏ, người ta đếm được $100$ cái chân vừa gà vừa chó. Biết số chân chó nhiều hơn chân gà là $12$ chiếc. Hỏi có bao nhiêu con gà, bao nhiêu con chó?', 'tu_luan', null, null, ngay_bat_dau + 153)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Số con chó: $56:4 = 14$ (con); số con gà: $44:2 = 22$ (con).', 'Số chân chó: $(100 + 12):2 = 56$ (chân); số chân gà: $100 - 56 = 44$ (chân).
Số con chó: $56:4 = 14$ (con); số con gà: $44:2 = 22$ (con).');
    so_moi := so_moi + 1;
  end if;

  -- Câu 155 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Tìm hai số biết tổng – hiệu' and de_bai = 'Tìm hai số biết tổng của chúng gấp $5$ lần số lớn nhất có $2$ chữ số và hiệu của chúng kém số lớn nhất có ba chữ số $9$ lần.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Tìm hai số biết tổng – hiệu', 3, 'Tìm hai số biết tổng của chúng gấp $5$ lần số lớn nhất có $2$ chữ số và hiệu của chúng kém số lớn nhất có ba chữ số $9$ lần.', 'tu_luan', null, null, ngay_bat_dau + 154)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Số lớn: $(495 + 111):2 = 303$; số bé: $495 - 303 = 192$.', 'Tổng hai số: $99 \times 5 = 495$. Hiệu hai số: $999:9 = 111$.
Số lớn: $(495 + 111):2 = 303$; số bé: $495 - 303 = 192$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 156 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Tìm hai số biết tổng – hiệu' and de_bai = 'Bà chia kẹo cho các cháu. Nếu bà chia cho mỗi cháu $5$ cái kẹo thì bà còn thừa $3$ cái kẹo. Nếu bà chia cho mỗi cháu $7$ cái kẹo thì bà thiếu mất $9$ cái kẹo. Hỏi bà chia kẹo cho mấy cháu và bà có bao nhiêu cái kẹo?') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Tìm hai số biết tổng – hiệu', 3, 'Bà chia kẹo cho các cháu. Nếu bà chia cho mỗi cháu $5$ cái kẹo thì bà còn thừa $3$ cái kẹo. Nếu bà chia cho mỗi cháu $7$ cái kẹo thì bà thiếu mất $9$ cái kẹo. Hỏi bà chia kẹo cho mấy cháu và bà có bao nhiêu cái kẹo?', 'tu_luan', null, null, ngay_bat_dau + 155)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Số cháu: $12:2 = 6$ (cháu). Số kẹo của bà: $5 \times 6 + 3 = 33$ (cái kẹo).', 'Mỗi cháu được chia thêm: $7 - 5 = 2$ (cái kẹo). Số kẹo cần thêm để chia lần sau: $3 + 9 = 12$ (cái kẹo).
Số cháu: $12:2 = 6$ (cháu). Số kẹo của bà: $5 \times 6 + 3 = 33$ (cái kẹo).');
    so_moi := so_moi + 1;
  end if;

  -- Câu 157 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Tìm hai số biết tổng – hiệu' and de_bai = 'Nam và Phương có tất cả $45$ viên bi. Nếu Nam có thêm $5$ viên bi thì Nam có nhiều hơn Phương $14$ viên. Hỏi lúc đầu mỗi bạn có bao nhiêu viên bi?') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Tìm hai số biết tổng – hiệu', 2, 'Nam và Phương có tất cả $45$ viên bi. Nếu Nam có thêm $5$ viên bi thì Nam có nhiều hơn Phương $14$ viên. Hỏi lúc đầu mỗi bạn có bao nhiêu viên bi?', 'tu_luan', null, null, ngay_bat_dau + 156)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Nam: $(45 + 9):2 = 27$ (viên); Phương: $45 - 27 = 18$ (viên).', 'Nam có thêm $5$ viên thì hơn Phương $14$ viên nên lúc đầu Nam hơn Phương: $14 - 5 = 9$ (viên).
Nam: $(45 + 9):2 = 27$ (viên); Phương: $45 - 27 = 18$ (viên).');
    so_moi := so_moi + 1;
  end if;

  -- Câu 158 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Tìm hai số biết tổng – hiệu' and de_bai = 'Thu hoạch từ hai thửa ruộng được $4$ tấn $3$ tạ thóc. Thu hoạch được ở thửa ruộng thứ nhất được nhiều hơn ở thửa ruộng thứ hai là $3$ tạ thóc. Hỏi thu hoạch được ở mỗi thửa ruộng bao nhiêu ki-lô-gam thóc?') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Tìm hai số biết tổng – hiệu', 2, 'Thu hoạch từ hai thửa ruộng được $4$ tấn $3$ tạ thóc. Thu hoạch được ở thửa ruộng thứ nhất được nhiều hơn ở thửa ruộng thứ hai là $3$ tạ thóc. Hỏi thu hoạch được ở mỗi thửa ruộng bao nhiêu ki-lô-gam thóc?', 'tu_luan', null, null, ngay_bat_dau + 157)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Thửa thứ nhất: $(4300 + 300):2 = 2300\,\left( \text{kg} \right)$; thửa thứ hai: $4300 - 2300 = 2000\,\left( \text{kg} \right)$.', 'Đổi: $4$ tấn $3$ tạ $= 4300\,\text{kg}$; $3$ tạ $= 300\,\text{kg}$.
Thửa thứ nhất: $(4300 + 300):2 = 2300\,\left( \text{kg} \right)$; thửa thứ hai: $4300 - 2300 = 2000\,\left( \text{kg} \right)$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 159 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Tìm hai số biết tổng – hiệu' and de_bai = 'Một hình chữ nhật có hiệu hai cạnh liên tiếp là $24\,\text{cm}$ và tổng của chúng bằng $92\,\text{cm}$. Tính diện tích của hình chữ nhật đã cho.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Tìm hai số biết tổng – hiệu', 2, 'Một hình chữ nhật có hiệu hai cạnh liên tiếp là $24\,\text{cm}$ và tổng của chúng bằng $92\,\text{cm}$. Tính diện tích của hình chữ nhật đã cho.', 'tu_luan', null, null, ngay_bat_dau + 158)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Diện tích: $58 \times 34 = 1972\,\left( \text{cm}^{2} \right)$.', 'Chiều dài: $(92 + 24):2 = 58\,\left( \text{cm} \right)$; chiều rộng: $92 - 58 = 34\,\left( \text{cm} \right)$.
Diện tích: $58 \times 34 = 1972\,\left( \text{cm}^{2} \right)$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 160 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Tìm hai số biết tổng – hiệu' and de_bai = 'Một thư viện trường cho học sinh mượn $65$ quyển sách gồm $2$ loại: sách giáo khoa và sách đọc thêm. Số sách giáo khoa nhiều hơn số sách đọc thêm $17$ quyển. Hỏi thư viện đó đã cho học sinh mượn mỗi loại bao nhiêu quyển sách?') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Tìm hai số biết tổng – hiệu', 2, 'Một thư viện trường cho học sinh mượn $65$ quyển sách gồm $2$ loại: sách giáo khoa và sách đọc thêm. Số sách giáo khoa nhiều hơn số sách đọc thêm $17$ quyển. Hỏi thư viện đó đã cho học sinh mượn mỗi loại bao nhiêu quyển sách?', 'tu_luan', null, null, ngay_bat_dau + 159)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Sách giáo khoa: $(65 + 17):2 = 41$ (quyển); sách đọc thêm: $65 - 41 = 24$ (quyển).', 'Sách giáo khoa: $(65 + 17):2 = 41$ (quyển); sách đọc thêm: $65 - 41 = 24$ (quyển).');
    so_moi := so_moi + 1;
  end if;

  -- Câu 161 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Tìm hai số biết tổng – hiệu' and de_bai = 'Tìm hai số lẻ có tổng bằng $186$. Biết giữa chúng có $5$ số lẻ.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Tìm hai số biết tổng – hiệu', 2, 'Tìm hai số lẻ có tổng bằng $186$. Biết giữa chúng có $5$ số lẻ.', 'tu_luan', null, null, ngay_bat_dau + 160)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Số lớn: $(186 + 12):2 = 99$; số bé: $186 - 99 = 87$.', 'Giữa hai số lẻ có $5$ số lẻ nên hai số hơn kém nhau: $2 \times (5 + 1) = 12$.
Số lớn: $(186 + 12):2 = 99$; số bé: $186 - 99 = 87$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 162 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Tìm hai số biết tổng – hiệu' and de_bai = 'Tìm hai số chẵn có tổng là $210$, biết giữa chúng có $18$ số chẵn khác.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Tìm hai số biết tổng – hiệu', 2, 'Tìm hai số chẵn có tổng là $210$, biết giữa chúng có $18$ số chẵn khác.', 'tu_luan', null, null, ngay_bat_dau + 161)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Số lớn: $(210 + 38):2 = 124$; số bé: $210 - 124 = 86$.', 'Giữa hai số chẵn có $18$ số chẵn khác nên hai số hơn kém nhau: $2 \times (18 + 1) = 38$.
Số lớn: $(210 + 38):2 = 124$; số bé: $210 - 124 = 86$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 163 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Tìm hai số biết tổng – hiệu' and de_bai = 'Hùng và Dũng có tất cả $45$ viên bi. Nếu Hùng có thêm $5$ viên bi thì Hùng có nhiều hơn Dũng $14$ viên bi. Hỏi lúc đầu mỗi bạn có bao nhiêu viên bi?') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Tìm hai số biết tổng – hiệu', 2, 'Hùng và Dũng có tất cả $45$ viên bi. Nếu Hùng có thêm $5$ viên bi thì Hùng có nhiều hơn Dũng $14$ viên bi. Hỏi lúc đầu mỗi bạn có bao nhiêu viên bi?', 'tu_luan', null, null, ngay_bat_dau + 162)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Hùng: $(45 + 9):2 = 27$ (viên); Dũng: $45 - 27 = 18$ (viên).', 'Lúc đầu Hùng hơn Dũng: $14 - 5 = 9$ (viên).
Hùng: $(45 + 9):2 = 27$ (viên); Dũng: $45 - 27 = 18$ (viên).');
    so_moi := so_moi + 1;
  end if;

  -- Câu 164 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Tìm hai số biết tổng – hiệu' and de_bai = 'Bố hơn con $28$ tuổi, $3$ năm nữa số tuổi của cả hai bố con tròn $50$ tuổi. Tính tuổi hiện nay của mỗi người.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Tìm hai số biết tổng – hiệu', 2, 'Bố hơn con $28$ tuổi, $3$ năm nữa số tuổi của cả hai bố con tròn $50$ tuổi. Tính tuổi hiện nay của mỗi người.', 'tu_luan', null, null, ngay_bat_dau + 163)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Tuổi bố: $(44 + 28):2 = 36$ (tuổi); tuổi con: $44 - 36 = 8$ (tuổi).', 'Tổng số tuổi hai bố con hiện nay: $50 - 3 \times 2 = 44$ (tuổi).
Tuổi bố: $(44 + 28):2 = 36$ (tuổi); tuổi con: $44 - 36 = 8$ (tuổi).');
    so_moi := so_moi + 1;
  end if;

  -- Câu 165 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Tìm hai số biết tổng – hiệu' and de_bai = 'Tổng của hai số là một số lớn nhất có $3$ chữ số chia hết cho $5$. Biết nếu thêm vào số bé $35$ đơn vị thì ta được số lớn. Tìm mỗi số.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Tìm hai số biết tổng – hiệu', 2, 'Tổng của hai số là một số lớn nhất có $3$ chữ số chia hết cho $5$. Biết nếu thêm vào số bé $35$ đơn vị thì ta được số lớn. Tìm mỗi số.', 'tu_luan', null, null, ngay_bat_dau + 164)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Số lớn: $(995 + 35):2 = 515$; số bé: $995 - 515 = 480$.', 'Số lớn nhất có $3$ chữ số chia hết cho $5$ là $995$, nên tổng hai số là $995$. Hiệu hai số là $35$.
Số lớn: $(995 + 35):2 = 515$; số bé: $995 - 515 = 480$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 166 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Tìm hai số biết tổng – hiệu' and de_bai = 'Trên bãi cỏ, người ta đếm được $100$ cái mắt vừa gà, vừa chó. Biết số chó nhiều hơn số gà $12$ con. Hỏi có bao nhiêu con gà, bao nhiêu con chó?') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Tìm hai số biết tổng – hiệu', 2, 'Trên bãi cỏ, người ta đếm được $100$ cái mắt vừa gà, vừa chó. Biết số chó nhiều hơn số gà $12$ con. Hỏi có bao nhiêu con gà, bao nhiêu con chó?', 'tu_luan', null, null, ngay_bat_dau + 165)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Số chó: $(50 + 12):2 = 31$ (con); số gà: $50 - 31 = 19$ (con).', 'Mỗi con gà hay con chó đều có $2$ mắt nên tổng số con: $100:2 = 50$ (con).
Số chó: $(50 + 12):2 = 31$ (con); số gà: $50 - 31 = 19$ (con).');
    so_moi := so_moi + 1;
  end if;

  -- Câu 167 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Tìm hai số biết tổng – hiệu' and de_bai = 'Lớp em được mua một số sách Tiếng Việt và Toán, số lượng bằng nhau. Cô giáo chia cho mỗi tổ $7$ sách Tiếng Việt thì thừa $3$ quyển. Chia cho mỗi tổ $8$ sách Toán thì thiếu $3$ quyển. Tính số sách Tiếng Việt, Toán và số tổ được chia? (Đáp số: $45$ quyển mỗi loại, $6$ tổ).') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Tìm hai số biết tổng – hiệu', 2, 'Lớp em được mua một số sách Tiếng Việt và Toán, số lượng bằng nhau. Cô giáo chia cho mỗi tổ $7$ sách Tiếng Việt thì thừa $3$ quyển. Chia cho mỗi tổ $8$ sách Toán thì thiếu $3$ quyển. Tính số sách Tiếng Việt, Toán và số tổ được chia? (Đáp số: $45$ quyển mỗi loại, $6$ tổ).', 'tu_luan', null, null, ngay_bat_dau + 166)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Số tổ: $6:1 = 6$ (tổ). Số sách mỗi loại: $7 \times 6 + 3 = 45$ (quyển).', 'Chia mỗi tổ $8$ quyển thay vì $7$ quyển thì mỗi tổ nhận thêm $1$ quyển. Số sách chênh lệch giữa hai cách chia: $3 + 3 = 6$ (quyển).
Số tổ: $6:1 = 6$ (tổ). Số sách mỗi loại: $7 \times 6 + 3 = 45$ (quyển).');
    so_moi := so_moi + 1;
  end if;

  -- Câu 168 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Tìm hai số biết tổng – hiệu' and de_bai = 'Hai lớp 5A và 5B tham gia trồng cây. Tuy số học sinh hai lớp bằng nhau nhưng lớp 5B trồng nhiều hơn lớp 5A là $5$ cây. Tìm số cây mỗi lớp trồng được, biết nếu mỗi bạn lớp 5A trồng $3$ cây thì lớp đó thừa $2$ cây; nếu mỗi bạn 5B trồng $4$ cây thì lớp đó thiếu $38$ cây? (Đáp số: 5A: $137$ cây; 5B: $142$ cây).') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Tìm hai số biết tổng – hiệu', 2, 'Hai lớp 5A và 5B tham gia trồng cây. Tuy số học sinh hai lớp bằng nhau nhưng lớp 5B trồng nhiều hơn lớp 5A là $5$ cây. Tìm số cây mỗi lớp trồng được, biết nếu mỗi bạn lớp 5A trồng $3$ cây thì lớp đó thừa $2$ cây; nếu mỗi bạn 5B trồng $4$ cây thì lớp đó thiếu $38$ cây? (Đáp số: 5A: $137$ cây; 5B: $142$ cây).', 'tu_luan', null, null, ngay_bat_dau + 167)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Số cây lớp 5A: $3 \times 45 + 2 = 137$ (cây); số cây lớp 5B: $4 \times 45 - 38 = 142$ (cây).', 'Gọi số học sinh mỗi lớp là $n$.
Số cây lớp 5A: $3 \times n + 2$. Số cây lớp 5B: $4 \times n - 38$.
Lớp 5B trồng nhiều hơn lớp 5A $5$ cây nên: $(4 \times n - 38) - (3 \times n + 2) = 5 \Rightarrow n - 40 = 5 \Rightarrow n = 45$.
Số cây lớp 5A: $3 \times 45 + 2 = 137$ (cây); số cây lớp 5B: $4 \times 45 - 38 = 142$ (cây).');
    so_moi := so_moi + 1;
  end if;

  -- ================= ĐẾM HÌNH, CHU VI VÀ DIỆN TÍCH =================

  -- Câu 169 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Đếm hình, chu vi và diện tích' and de_bai = 'Cho hình vẽ sau:
a) Có bao nhiêu hình chữ nhật trong hình vẽ?   b) Có bao nhiêu hình vuông trong hình vẽ?') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Đếm hình, chu vi và diện tích', 2, 'Cho hình vẽ sau:
a) Có bao nhiêu hình chữ nhật trong hình vẽ?   b) Có bao nhiêu hình vuông trong hình vẽ?', 'tu_luan', null, 'anh hinh-de/l5-rId62.png', ngay_bat_dau + 168)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'a) Số hình chữ nhật (kể cả hình vuông): $10 \times 6 = 60$ (hình).; b) Có tất cả: $12 + 6 + 2 = 20$ (hình vuông).', 'Hình vẽ là lưới gồm $3$ hàng, $4$ cột ô vuông; có $5$ đường dọc và $4$ đường ngang.
a) Mỗi hình chữ nhật được xác định bởi $2$ đường dọc và $2$ đường ngang.
Số cách chọn $2$ trong $5$ đường dọc: $4 + 3 + 2 + 1 = 10$ (cách). Số cách chọn $2$ trong $4$ đường ngang: $3 + 2 + 1 = 6$ (cách).
Số hình chữ nhật (kể cả hình vuông): $10 \times 6 = 60$ (hình).
b) Hình vuông $1 \times 1$: $3 \times 4 = 12$ (hình); hình vuông $2 \times 2$: $2 \times 3 = 6$ (hình); hình vuông $3 \times 3$: $1 \times 2 = 2$ (hình).
Có tất cả: $12 + 6 + 2 = 20$ (hình vuông).');
    so_moi := so_moi + 1;
  end if;

  -- Câu 170 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Đếm hình, chu vi và diện tích' and de_bai = 'Cho tam giác $ABC$. Trên cạnh $BC$ lấy $D$ sao cho $BD$ gấp đôi $DC$. Nối $A$ với $D$, lấy $E$ là điểm bất kì trên $AD$. Nối $E$ với $B$ và $C$. Hãy so sánh diện tích hai tam giác $BAE$ và $CAE$.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Đếm hình, chu vi và diện tích', 2, 'Cho tam giác $ABC$. Trên cạnh $BC$ lấy $D$ sao cho $BD$ gấp đôi $DC$. Nối $A$ với $D$, lấy $E$ là điểm bất kì trên $AD$. Nối $E$ với $B$ và $C$. Hãy so sánh diện tích hai tam giác $BAE$ và $CAE$.', 'tu_luan', null, null, ngay_bat_dau + 169)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'diện tích tam giác $BAE$ gấp đôi diện tích tam giác $CAE$.', 'Hai tam giác $ABD$ và $ADC$ có chung chiều cao hạ từ $A$, đáy $BD = 2 \times DC$ nên $S_{ABD} = 2 \times S_{ADC}$.
Hai tam giác $EBD$ và $EDC$ có chung chiều cao hạ từ $E$, đáy $BD = 2 \times DC$ nên $S_{EBD} = 2 \times S_{EDC}$.
Do đó: $S_{BAE} = S_{ABD} - S_{EBD} = 2 \times \left( S_{ADC} - S_{EDC} \right) = 2 \times S_{CAE}$.
Vậy diện tích tam giác $BAE$ gấp đôi diện tích tam giác $CAE$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 171 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Đếm hình, chu vi và diện tích' and de_bai = 'Cho tam giác $ABC$, $D$ là điểm chính giữa cạnh $BC$, $E$ là điểm chính giữa cạnh $AC$, $AD$ và $BE$ cắt nhau ở $I$. Hãy so sánh diện tích hai tam giác $IAE$ và $IBD$.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Đếm hình, chu vi và diện tích', 2, 'Cho tam giác $ABC$, $D$ là điểm chính giữa cạnh $BC$, $E$ là điểm chính giữa cạnh $AC$, $AD$ và $BE$ cắt nhau ở $I$. Hãy so sánh diện tích hai tam giác $IAE$ và $IBD$.', 'tu_luan', null, null, ngay_bat_dau + 170)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'hai tam giác $IAE$ và $IBD$ có diện tích bằng nhau.', '$S_{ABD} = \frac{1}{2}S_{ABC}$ (chung chiều cao hạ từ $A$, đáy $BD = \frac{1}{2}BC$).
$S_{ABE} = \frac{1}{2}S_{ABC}$ (chung chiều cao hạ từ $B$, đáy $AE = \frac{1}{2}AC$).
Suy ra $S_{ABD} = S_{ABE}$. Hai tam giác này có phần chung là tam giác $ABI$ nên $S_{IBD} = S_{IAE}$.
Vậy hai tam giác $IAE$ và $IBD$ có diện tích bằng nhau.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 172 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Đếm hình, chu vi và diện tích' and de_bai = 'Cho tam giác $ABC$. Trên cạnh $BC$ lấy điểm $M$, trên cạnh $AB$ lấy điểm $N$ sao cho $BM = MC$, $AN = NB$. Nối $AM$ và $CN$ cắt nhau tại $O$. Cho biết $AM = 24\,\text{cm}$. Tính độ dài đoạn $OA$.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Đếm hình, chu vi và diện tích', 2, 'Cho tam giác $ABC$. Trên cạnh $BC$ lấy điểm $M$, trên cạnh $AB$ lấy điểm $N$ sao cho $BM = MC$, $AN = NB$. Nối $AM$ và $CN$ cắt nhau tại $O$. Cho biết $AM = 24\,\text{cm}$. Tính độ dài đoạn $OA$.', 'tu_luan', null, null, ngay_bat_dau + 171)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$OA = \frac{2}{3}AM = \frac{2}{3} \times 24 = 16\,\left( \text{cm} \right)$.', 'Đặt $S_{ANO} = S_{BNO} = x$ (chung chiều cao hạ từ $O$, $AN = NB$); $S_{BMO} = S_{CMO} = y$ (chung chiều cao hạ từ $O$, $BM = MC$).
- $S_{ABM} = S_{ACM}$ (chung chiều cao hạ từ $A$, $BM = MC$) nên $2 \times x + y = S_{AOC} + y \Rightarrow S_{AOC} = 2 \times x$.
- $S_{CAN} = S_{CBN}$ (chung chiều cao hạ từ $C$, $AN = NB$) nên $x + S_{AOC} = x + 2 \times y \Rightarrow S_{AOC} = 2 \times y$.
Do đó $S_{AOC} = 2 \times S_{MOC}$. Hai tam giác $AOC$ và $MOC$ có chung chiều cao hạ từ $C$ xuống $AM$ nên $OA = 2 \times OM$.
Vậy $OA = \frac{2}{3}AM = \frac{2}{3} \times 24 = 16\,\left( \text{cm} \right)$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 173 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Đếm hình, chu vi và diện tích' and de_bai = 'Tính diện tích phần tô đậm trong hình vẽ sau (Hình a):') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Đếm hình, chu vi và diện tích', 3, 'Tính diện tích phần tô đậm trong hình vẽ sau (Hình a):', 'tu_luan', null, 'anh hinh-de/l5-rId65.png', ngay_bat_dau + 172)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Diện tích phần tô đậm: $\text{50,24} - 32 = \text{18,24}\,\left( \text{cm}^{2} \right)$.', 'Hình a: Bán kính hình tròn là $4\,\text{cm}$. Diện tích hình tròn: $4 \times 4 \times \text{3,14} = \text{50,24}\,\left( \text{cm}^{2} \right)$.
Hình vuông $ABCD$ có hai đường chéo $AC = BD = 8\,\text{cm}$, gồm $4$ tam giác vuông bằng nhau, nên diện tích hình vuông là: $4 \times \frac{4 \times 4}{2} = 32\,\left( \text{cm}^{2} \right)$.
Diện tích phần tô đậm: $\text{50,24} - 32 = \text{18,24}\,\left( \text{cm}^{2} \right)$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 174 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Đếm hình, chu vi và diện tích' and de_bai = 'Tính diện tích phần tô đậm trong hình vẽ sau (Hình b):') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Đếm hình, chu vi và diện tích', 3, 'Tính diện tích phần tô đậm trong hình vẽ sau (Hình b):', 'tu_luan', null, 'anh hinh-de/l5-rId68.png', ngay_bat_dau + 173)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Diện tích phần tô đậm: $64 - \text{50,24} = \text{13,76}\,\left( \text{cm}^{2} \right)$.', 'Hình b: Cạnh hình vuông $ABCD$ là $4 + 4 = 8\,\left( \text{cm} \right)$, diện tích hình vuông là $8 \times 8 = 64\,\left( \text{cm}^{2} \right)$.
Hình tròn có bán kính $4\,\text{cm}$, diện tích là $\text{50,24}\,\text{cm}^{2}$.
Diện tích phần tô đậm: $64 - \text{50,24} = \text{13,76}\,\left( \text{cm}^{2} \right)$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 175 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Đếm hình, chu vi và diện tích' and de_bai = 'Một thửa ruộng hình thang có diện tích là $\text{361,8}\,\text{m}^{2}$, đáy lớn hơn đáy nhỏ là $\text{13,5}\,\text{m}$. Hãy tính độ dài của mỗi đáy. Biết rằng nếu tăng đáy lớn thêm $\text{5,6}\,\text{m}$ thì diện tích thửa ruộng sẽ tăng thêm $\text{33,6}\,\text{m}^{2}$.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Đếm hình, chu vi và diện tích', 3, 'Một thửa ruộng hình thang có diện tích là $\text{361,8}\,\text{m}^{2}$, đáy lớn hơn đáy nhỏ là $\text{13,5}\,\text{m}$. Hãy tính độ dài của mỗi đáy. Biết rằng nếu tăng đáy lớn thêm $\text{5,6}\,\text{m}$ thì diện tích thửa ruộng sẽ tăng thêm $\text{33,6}\,\text{m}^{2}$.', 'tu_luan', null, null, ngay_bat_dau + 174)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Đáy lớn: $\left( \text{60,3} + \text{13,5} \right):2 = \text{36,9}\,\left( \text{m} \right)$; đáy nhỏ: $\text{60,3} - \text{36,9} = \text{23,4}\,\left( \text{m} \right)$.', 'Phần diện tích tăng thêm là một tam giác có đáy $\text{5,6}\,\text{m}$ và chiều cao bằng chiều cao của hình thang.
Chiều cao hình thang: $\text{33,6} \times 2:\text{5,6} = 12\,\left( \text{m} \right)$.
Tổng hai đáy: $\text{361,8} \times 2:12 = \text{60,3}\,\left( \text{m} \right)$.
Đáy lớn: $\left( \text{60,3} + \text{13,5} \right):2 = \text{36,9}\,\left( \text{m} \right)$; đáy nhỏ: $\text{60,3} - \text{36,9} = \text{23,4}\,\left( \text{m} \right)$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 176 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Đếm hình, chu vi và diện tích' and de_bai = 'Cho tam giác $ABC$, $D$ là điểm chính giữa $BC$. Trên $AD$ lấy điểm $E$ sao cho $AE$ gấp đôi $ED$. Nối $B$ với $E$ và kéo dài cắt $AC$ ở $G$. Hãy chứng tỏ $G$ là điểm chính giữa $AC$.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Đếm hình, chu vi và diện tích', 3, 'Cho tam giác $ABC$, $D$ là điểm chính giữa $BC$. Trên $AD$ lấy điểm $E$ sao cho $AE$ gấp đôi $ED$. Nối $B$ với $E$ và kéo dài cắt $AC$ ở $G$. Hãy chứng tỏ $G$ là điểm chính giữa $AC$.', 'tu_luan', null, null, ngay_bat_dau + 175)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$G$ là điểm chính giữa $AC$.', '- $S_{ABE} = 2 \times S_{BED}$ (chung chiều cao hạ từ $B$, $AE = 2 \times ED$).
- $S_{BED} = S_{CED}$ (chung chiều cao hạ từ $E$, $BD = DC$), nên $S_{CBE} = S_{BED} + S_{CED} = 2 \times S_{BED}$.
Suy ra $S_{ABE} = S_{CBE}$. Hai tam giác này có chung đáy $BE$ nên chiều cao hạ từ $A$ và từ $C$ xuống đường thẳng $BG$ bằng nhau.
Do đó $S_{ABG} = S_{CBG}$ (chung đáy $BG$, chiều cao bằng nhau). Hai tam giác này lại có chung chiều cao hạ từ $B$ xuống $AC$ nên $AG = GC$.
Vậy $G$ là điểm chính giữa $AC$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 177 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Đếm hình, chu vi và diện tích' and de_bai = 'Một chiếc bánh chưng hình vuông, dùng lạt buộc như hình vẽ. Hỏi:
a) Có tất cả bao nhiêu hình chữ nhật được tạo thành? Vì sao?
b) Có tất cả bao nhiêu hình vuông được tạo thành? Vì sao?') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Đếm hình, chu vi và diện tích', 2, 'Một chiếc bánh chưng hình vuông, dùng lạt buộc như hình vẽ. Hỏi:
a) Có tất cả bao nhiêu hình chữ nhật được tạo thành? Vì sao?
b) Có tất cả bao nhiêu hình vuông được tạo thành? Vì sao?', 'tu_luan', null, 'anh hinh-de/l5-rId71.png', ngay_bat_dau + 176)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'a) Số cách chọn $2$ đường dọc: $10$; số cách chọn $2$ đường ngang: $10$. Có $10 \times 10 = 100$ hình chữ nhật (kể cả hình vuông), vì mỗi hình chữ nhật được xác định bởi $2$ đường dọc và $2$ đường ngang.; b) Hình vuông $1 \times 1$: $16$; $2 \times 2$: $9$; $3 \times 3$: $4$; $4 \times 4$: $1$. Có $16 + 9 + 4 + 1 = 30$ hình vuông.', 'Hình vẽ là lưới $4$ hàng, $4$ cột ô vuông; có $5$ đường dọc và $5$ đường ngang.
a) Số cách chọn $2$ đường dọc: $10$; số cách chọn $2$ đường ngang: $10$. Có $10 \times 10 = 100$ hình chữ nhật (kể cả hình vuông), vì mỗi hình chữ nhật được xác định bởi $2$ đường dọc và $2$ đường ngang.
b) Hình vuông $1 \times 1$: $16$; $2 \times 2$: $9$; $3 \times 3$: $4$; $4 \times 4$: $1$. Có $16 + 9 + 4 + 1 = 30$ hình vuông.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 178 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Đếm hình, chu vi và diện tích' and de_bai = 'Trong hình vẽ sau, có bao nhiêu tam giác?') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Đếm hình, chu vi và diện tích', 2, 'Trong hình vẽ sau, có bao nhiêu tam giác?', 'tu_luan', null, 'anh hinh-de/l5-rId74.png', ngay_bat_dau + 177)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'có $10$ tam giác.', 'Mỗi tam giác có đỉnh $A$ và đáy là một đoạn thẳng nối hai trong năm điểm $B,M,N,P,C$.
Số đoạn thẳng: $4 + 3 + 2 + 1 = 10$. Vậy có $10$ tam giác.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 179 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Đếm hình, chu vi và diện tích' and de_bai = 'Trong hình vẽ bên, có bao nhiêu tam giác?') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Đếm hình, chu vi và diện tích', 2, 'Trong hình vẽ bên, có bao nhiêu tam giác?', 'tu_luan', null, 'anh hinh-de/l5-rId77.png', ngay_bat_dau + 178)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Số tam giác: $6 \times 3 = 18$ (tam giác).', 'Từ đỉnh có $4$ đoạn thẳng, cắt $3$ đoạn nằm ngang ($2$ đoạn ở trong và cạnh đáy). Mỗi đoạn nằm ngang bị chia thành $3$ đoạn nhỏ và tạo với đỉnh $3 + 2 + 1 = 6$ tam giác.
Số tam giác: $6 \times 3 = 18$ (tam giác).');
    so_moi := so_moi + 1;
  end if;

  -- Câu 180 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Đếm hình, chu vi và diện tích' and de_bai = 'Cho tam giác $ABC$. Hãy vẽ các cách chia tam giác đó thành $3$ hình tam giác có diện tích bằng nhau.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Đếm hình, chu vi và diện tích', 2, 'Cho tam giác $ABC$. Hãy vẽ các cách chia tam giác đó thành $3$ hình tam giác có diện tích bằng nhau.', 'tu_luan', null, null, ngay_bat_dau + 179)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Cách 3: Lấy $M$ là trung điểm $BC$, $G$ trên $AM$ sao cho $AG = 2 \times GM$. Nối $GA$, $GB$, $GC$. Ba tam giác $GAB$, $GBC$, $GCA$ có diện tích bằng nhau.', 'Một số cách chia:
Cách 1: Chia cạnh $BC$ thành $3$ phần bằng nhau bởi các điểm $D$, $E$. Nối $AD$, $AE$, được ba tam giác $ABD$, $ADE$, $AEC$ có diện tích bằng nhau (chung chiều cao hạ từ $A$, đáy bằng nhau).
Cách 2: Lấy $D$ trên $BC$ sao cho $BD = \frac{1}{3}BC$; lấy $E$ là trung điểm $AC$. Nối $AD$, $DE$. Ba tam giác $ABD$, $ADE$, $EDC$ đều có diện tích bằng $\frac{1}{3}S_{ABC}$.
Cách 3: Lấy $M$ là trung điểm $BC$, $G$ trên $AM$ sao cho $AG = 2 \times GM$. Nối $GA$, $GB$, $GC$. Ba tam giác $GAB$, $GBC$, $GCA$ có diện tích bằng nhau.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 181 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Đếm hình, chu vi và diện tích' and de_bai = 'Cho tam giác $MNP$. Bằng một đường thẳng hãy chia tam giác $MNP$ thành hai hình sao cho diện tích hình này gấp $8$ lần diện tích hình kia.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Đếm hình, chu vi và diện tích', 2, 'Cho tam giác $MNP$. Bằng một đường thẳng hãy chia tam giác $MNP$ thành hai hình sao cho diện tích hình này gấp $8$ lần diện tích hình kia.', 'tu_luan', null, null, ngay_bat_dau + 180)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Hai tam giác $MND$ và $MDP$ có chung chiều cao hạ từ $M$, đáy $DP = 8 \times ND$ nên $S_{MDP} = 8 \times S_{MND}$.', 'Chia cạnh $NP$ thành $9$ phần bằng nhau, lấy điểm $D$ trên $NP$ sao cho $ND = \frac{1}{9}NP$. Kẻ đường thẳng $MD$.
Hai tam giác $MND$ và $MDP$ có chung chiều cao hạ từ $M$, đáy $DP = 8 \times ND$ nên $S_{MDP} = 8 \times S_{MND}$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 182 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Đếm hình, chu vi và diện tích' and de_bai = 'Tính diện tích phần bị tô đậm trong hình sau (Hình 1):') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Đếm hình, chu vi và diện tích', 2, 'Tính diện tích phần bị tô đậm trong hình sau (Hình 1):', 'tu_luan', null, 'anh hinh-de/l5-rId80.png', ngay_bat_dau + 181)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Diện tích phần gạch chéo: $400 - 314 = 86\,\left( \text{cm}^{2} \right)$.', 'Hình 1: Diện tích hình vuông: $20 \times 20 = 400\,\left( \text{cm}^{2} \right)$. Hai nửa hình tròn đường kính $20\,\text{cm}$ ghép lại thành một hình tròn bán kính $10\,\text{cm}$, diện tích: $10 \times 10 \times \text{3,14} = 314\,\left( \text{cm}^{2} \right)$.
Diện tích phần gạch chéo: $400 - 314 = 86\,\left( \text{cm}^{2} \right)$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 183 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Đếm hình, chu vi và diện tích' and de_bai = 'Tính diện tích phần bị tô đậm trong hình sau (Hình 2):') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Đếm hình, chu vi và diện tích', 2, 'Tính diện tích phần bị tô đậm trong hình sau (Hình 2):', 'tu_luan', null, 'anh hinh-de/l5-rId83.png', ngay_bat_dau + 182)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Diện tích phần tô đỏ $=$ tổng hai nửa hình tròn nhỏ $-$ $2 \times$ hình lá $= \text{7,065} - 2 \times \text{1,2825} = \text{4,5}\,\left( \text{cm}^{2} \right)$.', 'Hình 2: Gọi bán kính hai nửa hình tròn nhỏ là $r = \text{1,5}\,\text{cm}$. Diện tích một phần tư hình tròn lớn (bán kính $3\,\text{cm}$): $3 \times 3 \times \text{3,14}:4 = \text{7,065}\,\left( \text{cm}^{2} \right)$.
Diện tích mỗi nửa hình tròn nhỏ: $\text{1,5} \times \text{1,5} \times \text{3,14}:2 = \text{3,5325}\,\left( \text{cm}^{2} \right)$, hai nửa hình tròn nhỏ có tổng diện tích bằng $\text{7,065}\,\text{cm}^{2}$, đúng bằng diện tích một phần tư hình tròn lớn.
Phần chung (hình lá màu trắng) của hai nửa hình tròn gồm hai hình viên phân, mỗi hình viên phân bằng một phần tư hình tròn nhỏ trừ đi tam giác vuông cân cạnh $\text{1,5}\,\text{cm}$:
Diện tích hình lá: $2 \times \left( \text{1,5} \times \text{1,5} \times \text{3,14}:4 - \text{1,5} \times \text{1,5}:2 \right) = 2 \times \left( \text{1,76625} - \text{1,125} \right) = \text{1,2825}\,\left( \text{cm}^{2} \right)$.
Diện tích phần tô đỏ $=$ tổng hai nửa hình tròn nhỏ $-$ $2 \times$ hình lá $= \text{7,065} - 2 \times \text{1,2825} = \text{4,5}\,\left( \text{cm}^{2} \right)$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 184 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Đếm hình, chu vi và diện tích' and de_bai = 'Tính diện tích phần bị tô đậm trong hình sau (Hình 3):') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Đếm hình, chu vi và diện tích', 2, 'Tính diện tích phần bị tô đậm trong hình sau (Hình 3):', 'tu_luan', null, 'anh hinh-de/l5-rId86.png', ngay_bat_dau + 183)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Diện tích phần tô đậm ($A,B,C,D$): $\text{78,5} - \text{30,5} = 48\,\left( \text{cm}^{2} \right)$ (bằng diện tích hình chữ nhật).', 'Hình 3: Hình chữ nhật có hai cạnh $8\,\text{cm}$, $6\,\text{cm}$, đường chéo $10\,\text{cm}$ là đường kính của hình tròn lớn.
Tổng diện tích bốn nửa hình tròn dựng trên bốn cạnh: $2 \times \frac{4 \times 4 \times \text{3,14}}{2} + 2 \times \frac{3 \times 3 \times \text{3,14}}{2} = \text{50,24} + \text{28,26} = \text{78,5}\,\left( \text{cm}^{2} \right)$.
Diện tích hình tròn lớn (bán kính $5\,\text{cm}$): $5 \times 5 \times \text{3,14} = \text{78,5}\,\left( \text{cm}^{2} \right)$. Diện tích hình chữ nhật: $8 \times 6 = 48\,\left( \text{cm}^{2} \right)$.
Tổng diện tích bốn phần $1,2,3,4$: $\text{78,5} - 48 = \text{30,5}\,\left( \text{cm}^{2} \right)$.
Diện tích phần tô đậm ($A,B,C,D$): $\text{78,5} - \text{30,5} = 48\,\left( \text{cm}^{2} \right)$ (bằng diện tích hình chữ nhật).');
    so_moi := so_moi + 1;
  end if;

  -- Câu 185 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Đếm hình, chu vi và diện tích' and de_bai = 'Tính diện tích phần bị tô đậm trong hình sau (Hình 4):') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Đếm hình, chu vi và diện tích', 2, 'Tính diện tích phần bị tô đậm trong hình sau (Hình 4):', 'tu_luan', null, 'anh hinh-de/l5-rId89.png', ngay_bat_dau + 184)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Diện tích phần tô đậm: $S_{1} + S_{3} + S_{4} = \text{9,12} + \text{9,12} = \text{18,24}\,\left( \text{cm}^{2} \right)$.', 'Hình 4: Hình vuông có cạnh $4 \times 2 = 8\,\left( \text{cm} \right)$. Cung lớn là một phần tư đường tròn tâm ở góc dưới bên trái, bán kính $8\,\text{cm}$; các cung nhỏ là một phần tư đường tròn bán kính $4\,\text{cm}$.
Diện tích một phần tư hình tròn lớn: $8 \times 8 \times \text{3,14}:4 = \text{50,24}\,\left( \text{cm}^{2} \right)$.
Phần nằm dưới hai cung nhỏ gồm hình vuông cạnh $4\,\text{cm}$ và hai phần tư hình tròn bán kính $4\,\text{cm}$: $4 \times 4 + 2 \times \frac{4 \times 4 \times \text{3,14}}{4} = 16 + \text{25,12} = \text{41,12}\,\left( \text{cm}^{2} \right)$.
$S_{1} = \text{50,24} - \text{41,12} = \text{9,12}\,\left( \text{cm}^{2} \right)$.
Hình lá $S_{3} + S_{4}$ gồm hai hình viên phân, mỗi hình viên phân bằng một phần tư hình tròn bán kính $4\,\text{cm}$ trừ đi tam giác vuông cân cạnh $4\,\text{cm}$:
$S_{3} + S_{4} = 2 \times \left( \frac{4 \times 4 \times \text{3,14}}{4} - \frac{4 \times 4}{2} \right) = 2 \times \left( \text{12,56} - 8 \right) = \text{9,12}\,\left( \text{cm}^{2} \right)$.
Diện tích phần tô đậm: $S_{1} + S_{3} + S_{4} = \text{9,12} + \text{9,12} = \text{18,24}\,\left( \text{cm}^{2} \right)$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 186 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Đếm hình, chu vi và diện tích' and de_bai = 'Tính diện tích phần bị tô đậm trong hình sau (Hình 5):') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Đếm hình, chu vi và diện tích', 2, 'Tính diện tích phần bị tô đậm trong hình sau (Hình 5):', 'tu_luan', null, 'anh hinh-de/l5-rId92.png', ngay_bat_dau + 185)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Diện tích phần tô màu: $10 \times 10 \times \text{3,14} = 314\,\left( \text{cm}^{2} \right)$.', 'Hình 5: Phần tô màu gồm $4$ phần tư hình tròn bán kính $10\,\text{cm}$ (tâm ở bốn đỉnh hình vuông), ghép lại thành một hình tròn bán kính $10\,\text{cm}$.
Diện tích phần tô màu: $10 \times 10 \times \text{3,14} = 314\,\left( \text{cm}^{2} \right)$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 187 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Đếm hình, chu vi và diện tích' and de_bai = 'Tính diện tích phần bị tô đậm trong hình sau (Hình 6):') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Đếm hình, chu vi và diện tích', 2, 'Tính diện tích phần bị tô đậm trong hình sau (Hình 6):', 'tu_luan', null, 'anh hinh-de/l5-rId95.png', ngay_bat_dau + 186)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$2 \times \left( \frac{4 \times 4 \times \text{3,14}}{4} - \frac{4 \times 4}{2} \right) = 2 \times \left( \text{12,56} - 8 \right) = \text{9,12}\,\left( \text{cm}^{2} \right)$.', 'Hình 6: $ABCD$ là hình vuông cạnh $4\,\text{cm}$. Phần tô màu gồm hai hình viên phân bằng nhau, mỗi hình viên phân bằng một phần tư hình tròn bán kính $4\,\text{cm}$ trừ đi tam giác vuông cân cạnh $4\,\text{cm}$:
$2 \times \left( \frac{4 \times 4 \times \text{3,14}}{4} - \frac{4 \times 4}{2} \right) = 2 \times \left( \text{12,56} - 8 \right) = \text{9,12}\,\left( \text{cm}^{2} \right)$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 188 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Đếm hình, chu vi và diện tích' and de_bai = 'Cho hình thang vuông $ABCD$, có đáy nhỏ $AB$ là $40\,\text{m}$, đáy lớn $CD$ là $60\,\text{m}$, đường cao $AD$ là $40\,\text{m}$. Lấy $E$ trên $AD$, $G$ trên $BC$ sao cho $EG$ chia hình thang $ABCD$ làm hai hình thang có đường cao $AE$ là $30\,\text{m}$ và $ED$ là $10\,\text{m}$. Tính diện tích hình thang $ABGE$ và $EGCD$.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Đếm hình, chu vi và diện tích', 2, 'Cho hình thang vuông $ABCD$, có đáy nhỏ $AB$ là $40\,\text{m}$, đáy lớn $CD$ là $60\,\text{m}$, đường cao $AD$ là $40\,\text{m}$. Lấy $E$ trên $AD$, $G$ trên $BC$ sao cho $EG$ chia hình thang $ABCD$ làm hai hình thang có đường cao $AE$ là $30\,\text{m}$ và $ED$ là $10\,\text{m}$. Tính diện tích hình thang $ABGE$ và $EGCD$.', 'tu_luan', null, null, ngay_bat_dau + 187)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Diện tích hình thang $EGCD$: $(55 + 60) \times 10:2 = 575\,\left( \text{m}^{2} \right)$.', 'Diện tích hình thang $ABCD$: $(40 + 60) \times 40:2 = 2000\,\left( \text{m}^{2} \right)$.
Ta có $S_{ABGE} + S_{EGCD} = 2000$, tức là $(40 + EG) \times 30:2 + (EG + 60) \times 10:2 = 2000$.
$\Rightarrow 600 + 15 \times EG + 5 \times EG + 300 = 2000 \Rightarrow 20 \times EG = 1100 \Rightarrow EG = 55\,\left( \text{m} \right)$.
Diện tích hình thang $ABGE$: $(40 + 55) \times 30:2 = 1425\,\left( \text{m}^{2} \right)$.
Diện tích hình thang $EGCD$: $(55 + 60) \times 10:2 = 575\,\left( \text{m}^{2} \right)$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 189 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Đếm hình, chu vi và diện tích' and de_bai = 'Cho tam giác $ABC$, $D$ và $G$ lần lượt là điểm chính giữa của $BC$ và $AC$, $BG$ cắt $AD$ ở $E$. Hãy chứng tỏ rằng $AE$ gấp đôi $ED$.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Đếm hình, chu vi và diện tích', 2, 'Cho tam giác $ABC$, $D$ và $G$ lần lượt là điểm chính giữa của $BC$ và $AC$, $BG$ cắt $AD$ ở $E$. Hãy chứng tỏ rằng $AE$ gấp đôi $ED$.', 'tu_luan', null, null, ngay_bat_dau + 188)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Suy ra $S_{ABE} = 2 \times S_{DBE}$. Hai tam giác này có chung chiều cao hạ từ $B$ xuống $AD$ nên $AE = 2 \times ED$.', '- $S_{ABG} = S_{CBG}$ (chung chiều cao hạ từ $B$, $AG = GC$) và $S_{AEG} = S_{CEG}$ (chung chiều cao hạ từ $E$, $AG = GC$).
Trừ vế với vế: $S_{ABE} = S_{CBE}$.
- $S_{BED} = S_{CED}$ (chung chiều cao hạ từ $E$, $BD = DC$) nên $S_{CBE} = 2 \times S_{BED}$.
Suy ra $S_{ABE} = 2 \times S_{DBE}$. Hai tam giác này có chung chiều cao hạ từ $B$ xuống $AD$ nên $AE = 2 \times ED$.');
    so_moi := so_moi + 1;
  end if;

  -- ================= PHƯƠNG PHÁP KHỬ, GIẢ THIẾT TẠM, TÍNH NGƯỢC =================

  -- Câu 190 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Phương pháp khử, giả thiết tạm, tính ngược' and de_bai = '$3$ lọ mực đỏ và $2$ lọ mực xanh giá $23\, 000$ đồng, $2$ lọ mực đỏ và $3$ lọ mực xanh giá $22\, 000$ đồng. Tìm giá tiền một lọ mực mỗi loại.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Phương pháp khử, giả thiết tạm, tính ngược', 3, '$3$ lọ mực đỏ và $2$ lọ mực xanh giá $23\, 000$ đồng, $2$ lọ mực đỏ và $3$ lọ mực xanh giá $22\, 000$ đồng. Tìm giá tiền một lọ mực mỗi loại.', 'tu_luan', null, null, ngay_bat_dau + 189)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Giá $1$ lọ mực đỏ: $(9000 + 1000):2 = 5000$ (đồng); giá $1$ lọ mực xanh: $9000 - 5000 = 4000$ (đồng).', 'Ta có:
$3$ lọ đỏ $+ \, 2$ lọ xanh $= 23\, 000$ đồng
$2$ lọ đỏ $+ \, 3$ lọ xanh $= 22\, 000$ đồng
Cộng lại: $5$ lọ đỏ $+ \, 5$ lọ xanh $= 45\, 000$ đồng, nên $1$ lọ đỏ $+ \, 1$ lọ xanh $= 9000$ đồng.
Trừ đi: $1$ lọ đỏ $- \, 1$ lọ xanh $= 23\, 000 - 22\, 000 = 1000$ đồng.
Giá $1$ lọ mực đỏ: $(9000 + 1000):2 = 5000$ (đồng); giá $1$ lọ mực xanh: $9000 - 5000 = 4000$ (đồng).');
    so_moi := so_moi + 1;
  end if;

  -- Câu 191 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Phương pháp khử, giả thiết tạm, tính ngược' and de_bai = '$5$ bút chì màu và $3$ bút chì đen giá $5100$ đồng. Biết giá tiền $5$ bút chì màu đắt hơn $2$ bút chì đen là $1600$ đồng. Tìm giá tiền một bút chì mỗi loại.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Phương pháp khử, giả thiết tạm, tính ngược', 3, '$5$ bút chì màu và $3$ bút chì đen giá $5100$ đồng. Biết giá tiền $5$ bút chì màu đắt hơn $2$ bút chì đen là $1600$ đồng. Tìm giá tiền một bút chì mỗi loại.', 'tu_luan', null, null, ngay_bat_dau + 190)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$5$ bút màu giá: $1600 + 2 \times 700 = 3000$ (đồng), nên $1$ bút chì màu giá $3000:5 = 600$ (đồng).', 'Ta có:
$5$ bút màu $+ \, 3$ bút đen $= 5100$ đồng
$5$ bút màu $- \, 2$ bút đen $= 1600$ đồng
Trừ theo vế: $5$ bút đen $= 5100 - 1600 = 3500$ đồng, nên $1$ bút chì đen giá $3500:5 = 700$ (đồng).
$5$ bút màu giá: $1600 + 2 \times 700 = 3000$ (đồng), nên $1$ bút chì màu giá $3000:5 = 600$ (đồng).');
    so_moi := so_moi + 1;
  end if;

  -- Câu 192 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Phương pháp khử, giả thiết tạm, tính ngược' and de_bai = 'Bài toán cổ:
Vừa gà vừa chó
Bó lại cho tròn
Ba mươi sáu con
Một trăm chân chẵn.
Hỏi số gà, số chó?') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Phương pháp khử, giả thiết tạm, tính ngược', 3, 'Bài toán cổ:
Vừa gà vừa chó
Bó lại cho tròn
Ba mươi sáu con
Một trăm chân chẵn.
Hỏi số gà, số chó?', 'tu_luan', null, null, ngay_bat_dau + 191)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Số chó: $28:2 = 14$ (con); số gà: $36 - 14 = 22$ (con).', 'Giả sử cả $36$ con đều là gà thì có số chân: $36 \times 2 = 72$ (chân).
Số chân bị thiếu: $100 - 72 = 28$ (chân). Mỗi con chó hơn mỗi con gà $4 - 2 = 2$ (chân).
Số chó: $28:2 = 14$ (con); số gà: $36 - 14 = 22$ (con).');
    so_moi := so_moi + 1;
  end if;

  -- Câu 193 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Phương pháp khử, giả thiết tạm, tính ngược' and de_bai = 'Có $10$ xe chở gạo gồm $2$ loại. Mỗi xe loại I chở được $45$ tạ và mỗi xe loại II chở được $32$ tạ. Tất cả đã chở được $39$ tấn $8$ tạ gạo. Hỏi có bao nhiêu xe mỗi loại?') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Phương pháp khử, giả thiết tạm, tính ngược', 3, 'Có $10$ xe chở gạo gồm $2$ loại. Mỗi xe loại I chở được $45$ tạ và mỗi xe loại II chở được $32$ tạ. Tất cả đã chở được $39$ tấn $8$ tạ gạo. Hỏi có bao nhiêu xe mỗi loại?', 'tu_luan', null, null, ngay_bat_dau + 192)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Số xe loại I: $78:13 = 6$ (xe); số xe loại II: $10 - 6 = 4$ (xe).', 'Đổi: $39$ tấn $8$ tạ $= 398$ tạ.
Giả sử cả $10$ xe đều là loại II thì chở được: $32 \times 10 = 320$ (tạ), ít hơn thực tế: $398 - 320 = 78$ (tạ).
Mỗi xe loại I chở nhiều hơn xe loại II: $45 - 32 = 13$ (tạ).
Số xe loại I: $78:13 = 6$ (xe); số xe loại II: $10 - 6 = 4$ (xe).');
    so_moi := so_moi + 1;
  end if;

  -- Câu 194 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Phương pháp khử, giả thiết tạm, tính ngược' and de_bai = 'Tìm một số biết rằng lấy số đó gấp lên $2$ lần rồi cộng với $10$, được bao nhiêu chia $4$ thì được kết quả $20$.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Phương pháp khử, giả thiết tạm, tính ngược', 3, 'Tìm một số biết rằng lấy số đó gấp lên $2$ lần rồi cộng với $10$, được bao nhiêu chia $4$ thì được kết quả $20$.', 'tu_luan', null, null, ngay_bat_dau + 193)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Số trước khi chia cho $4$: $20 \times 4 = 80$. Số trước khi cộng $10$: $80 - 10 = 70$. Số cần tìm: $70:2 = 35$.', 'Tính ngược từ cuối lên:
Số trước khi chia cho $4$: $20 \times 4 = 80$. Số trước khi cộng $10$: $80 - 10 = 70$. Số cần tìm: $70:2 = 35$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 195 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Phương pháp khử, giả thiết tạm, tính ngược' and de_bai = 'Một người bán cam, lần thứ nhất người đó bán $\frac{1}{2}$ số cam và $1$ quả. Lần thứ hai người đó bán $\frac{1}{2}$ số cam còn lại và $1$ quả. Lần thứ $3$ người đó bán $\frac{1}{2}$ số cam còn lại và $1$ quả. Cuối cùng còn lại $10$ quả. Hỏi số cam lúc đầu có bao nhiêu quả?') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Phương pháp khử, giả thiết tạm, tính ngược', 3, 'Một người bán cam, lần thứ nhất người đó bán $\frac{1}{2}$ số cam và $1$ quả. Lần thứ hai người đó bán $\frac{1}{2}$ số cam còn lại và $1$ quả. Lần thứ $3$ người đó bán $\frac{1}{2}$ số cam còn lại và $1$ quả. Cuối cùng còn lại $10$ quả. Hỏi số cam lúc đầu có bao nhiêu quả?', 'tu_luan', null, null, ngay_bat_dau + 194)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Lúc đầu: $(46 + 1) \times 2 = 94$ (quả).', 'Tính ngược từ cuối lên. Nếu sau khi bán còn lại $a$ quả thì trước khi bán có $(a + 1) \times 2$ quả.
Trước lần bán thứ ba: $(10 + 1) \times 2 = 22$ (quả).
Trước lần bán thứ hai: $(22 + 1) \times 2 = 46$ (quả).
Lúc đầu: $(46 + 1) \times 2 = 94$ (quả).');
    so_moi := so_moi + 1;
  end if;

  -- Câu 196 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Phương pháp khử, giả thiết tạm, tính ngược' and de_bai = 'Một người bán dưa, bán lần thứ nhất $\frac{1}{2}$ số dưa cộng với $\frac{1}{2}$ quả, lần thứ hai bán $\frac{1}{2}$ số dưa còn lại cộng với $\frac{1}{2}$ quả, lần thứ ba, lần thứ tư, lần thứ $5$ đều bán như vậy, bán đến lần thứ sáu thì hết số dưa. Hỏi người đó đã bán bao nhiêu quả dưa?') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Phương pháp khử, giả thiết tạm, tính ngược', 3, 'Một người bán dưa, bán lần thứ nhất $\frac{1}{2}$ số dưa cộng với $\frac{1}{2}$ quả, lần thứ hai bán $\frac{1}{2}$ số dưa còn lại cộng với $\frac{1}{2}$ quả, lần thứ ba, lần thứ tư, lần thứ $5$ đều bán như vậy, bán đến lần thứ sáu thì hết số dưa. Hỏi người đó đã bán bao nhiêu quả dưa?', 'tu_luan', null, null, ngay_bat_dau + 195)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'người đó đã bán $63$ quả dưa.', 'Nếu sau một lần bán còn lại $a$ quả thì trước lần bán đó có $a \times 2 + 1$ quả (vì bán $\frac{1}{2}$ số dưa và $\frac{1}{2}$ quả thì còn lại $\frac{1}{2}$ số dưa bớt $\frac{1}{2}$ quả).
Bán đến lần thứ sáu thì hết nên sau lần thứ sáu còn $0$ quả.
Trước lần $6$: $0 \times 2 + 1 = 1$; trước lần $5$: $1 \times 2 + 1 = 3$; trước lần $4$: $3 \times 2 + 1 = 7$;
trước lần $3$: $7 \times 2 + 1 = 15$; trước lần $2$: $15 \times 2 + 1 = 31$; lúc đầu: $31 \times 2 + 1 = 63$.
Vậy người đó đã bán $63$ quả dưa.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 197 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Phương pháp khử, giả thiết tạm, tính ngược' and de_bai = 'Mua $3\,\text{kg}$ gạo tẻ và $5\,\text{kg}$ gạo nếp hết tất cả $132\, 000$ đồng. Mua $6\,\text{kg}$ gạo tẻ và $7\,\text{kg}$ gạo nếp hết tất cả $210\, 000$ đồng. Tính giá tiền của $1\,\text{kg}$ gạo mỗi loại.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Phương pháp khử, giả thiết tạm, tính ngược', 3, 'Mua $3\,\text{kg}$ gạo tẻ và $5\,\text{kg}$ gạo nếp hết tất cả $132\, 000$ đồng. Mua $6\,\text{kg}$ gạo tẻ và $7\,\text{kg}$ gạo nếp hết tất cả $210\, 000$ đồng. Tính giá tiền của $1\,\text{kg}$ gạo mỗi loại.', 'tu_luan', null, null, ngay_bat_dau + 196)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Giá $3\,\text{kg}$ gạo tẻ: $132\, 000 - 5 \times 18\, 000 = 42\, 000$ (đồng), nên giá $1\,\text{kg}$ gạo tẻ: $14\, 000$ (đồng).', 'Gấp đôi lần mua thứ nhất: $6\,\text{kg}$ gạo tẻ và $10\,\text{kg}$ gạo nếp hết $264\, 000$ đồng.
So với lần mua thứ hai, nhiều hơn $3\,\text{kg}$ gạo nếp và nhiều hơn $264\, 000 - 210\, 000 = 54\, 000$ đồng.
Giá $1\,\text{kg}$ gạo nếp: $54\, 000:3 = 18\, 000$ (đồng).
Giá $3\,\text{kg}$ gạo tẻ: $132\, 000 - 5 \times 18\, 000 = 42\, 000$ (đồng), nên giá $1\,\text{kg}$ gạo tẻ: $14\, 000$ (đồng).');
    so_moi := so_moi + 1;
  end if;

  -- Câu 198 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Phương pháp khử, giả thiết tạm, tính ngược' and de_bai = '$4$ con gà và $3$ con vịt nặng $\text{12,5}\,\text{kg}$. $1$ con gà nặng hơn $1$ con vịt $\text{0,5}\,\text{kg}$. Hỏi mỗi con gà, mỗi con vịt nặng bao nhiêu ki-lô-gam?') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Phương pháp khử, giả thiết tạm, tính ngược', 3, '$4$ con gà và $3$ con vịt nặng $\text{12,5}\,\text{kg}$. $1$ con gà nặng hơn $1$ con vịt $\text{0,5}\,\text{kg}$. Hỏi mỗi con gà, mỗi con vịt nặng bao nhiêu ki-lô-gam?', 'tu_luan', null, null, ngay_bat_dau + 197)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Mỗi con gà nặng: $\text{1,5} + \text{0,5} = 2\,\left( \text{kg} \right)$.', 'Nếu thay $4$ con gà bằng $4$ con vịt thì khối lượng giảm $4 \times \text{0,5} = 2\,\left( \text{kg} \right)$.
Khối lượng $7$ con vịt: $\text{12,5} - 2 = \text{10,5}\,\left( \text{kg} \right)$. Mỗi con vịt nặng: $\text{10,5}:7 = \text{1,5}\,\left( \text{kg} \right)$.
Mỗi con gà nặng: $\text{1,5} + \text{0,5} = 2\,\left( \text{kg} \right)$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 199 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Phương pháp khử, giả thiết tạm, tính ngược' and de_bai = 'Lớp 5A có $5$ tổ đi trồng cây, số người mỗi tổ đều bằng nhau. Mỗi bạn trồng được $4$ hoặc $6$ cây. Cả lớp trồng được tất cả $220$ cây. Hỏi có bao nhiêu bạn trồng được $4$ cây? Bao nhiêu bạn trồng được $6$ cây? Biết số học sinh ít hơn $50$, nhiều hơn $40$.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Phương pháp khử, giả thiết tạm, tính ngược', 3, 'Lớp 5A có $5$ tổ đi trồng cây, số người mỗi tổ đều bằng nhau. Mỗi bạn trồng được $4$ hoặc $6$ cây. Cả lớp trồng được tất cả $220$ cây. Hỏi có bao nhiêu bạn trồng được $4$ cây? Bao nhiêu bạn trồng được $6$ cây? Biết số học sinh ít hơn $50$, nhiều hơn $40$.', 'tu_luan', null, null, ngay_bat_dau + 198)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Số bạn trồng $4$ cây: $45 - 20 = 25$ (bạn).', 'Lớp có $5$ tổ, số người mỗi tổ bằng nhau nên số học sinh chia hết cho $5$. Mà số học sinh lớn hơn $40$ và nhỏ hơn $50$ nên lớp có $45$ học sinh.
Giả sử cả $45$ bạn đều trồng $4$ cây thì trồng được $45 \times 4 = 180$ (cây), ít hơn thực tế $220 - 180 = 40$ (cây).
Mỗi bạn trồng $6$ cây hơn bạn trồng $4$ cây là $2$ cây. Số bạn trồng $6$ cây: $40:2 = 20$ (bạn).
Số bạn trồng $4$ cây: $45 - 20 = 25$ (bạn).');
    so_moi := so_moi + 1;
  end if;

  -- Câu 200 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Phương pháp khử, giả thiết tạm, tính ngược' and de_bai = 'Có $15$ ô tô gồm $3$ loại: loại $4$ bánh chở được $5$ tấn, loại $6$ bánh chở được $10$ tấn và loại $6$ bánh chở được $8$ tấn. $15$ xe đó chở được tất cả $121$ tấn hàng, và có tất cả $84$ bánh xe. Hỏi mỗi loại có bao nhiêu xe?') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Phương pháp khử, giả thiết tạm, tính ngược', 3, 'Có $15$ ô tô gồm $3$ loại: loại $4$ bánh chở được $5$ tấn, loại $6$ bánh chở được $10$ tấn và loại $6$ bánh chở được $8$ tấn. $15$ xe đó chở được tất cả $121$ tấn hàng, và có tất cả $84$ bánh xe. Hỏi mỗi loại có bao nhiêu xe?', 'tu_luan', null, null, ngay_bat_dau + 199)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'có $3$ xe $4$ bánh, $5$ xe $6$ bánh chở $10$ tấn và $7$ xe $6$ bánh chở $8$ tấn.', 'Giả sử cả $15$ xe đều có $6$ bánh thì có $15 \times 6 = 90$ (bánh), nhiều hơn thực tế $90 - 84 = 6$ (bánh).
Mỗi xe $4$ bánh ít hơn xe $6$ bánh $2$ bánh. Số xe $4$ bánh: $6:2 = 3$ (xe). Số xe $6$ bánh: $15 - 3 = 12$ (xe).
$3$ xe $4$ bánh chở được $3 \times 5 = 15$ (tấn), nên $12$ xe $6$ bánh chở được $121 - 15 = 106$ (tấn).
Giả sử cả $12$ xe $6$ bánh đều chở $8$ tấn thì chở được $96$ tấn, ít hơn thực tế $106 - 96 = 10$ (tấn).
Số xe $6$ bánh chở $10$ tấn: $10:(10 - 8) = 5$ (xe); số xe $6$ bánh chở $8$ tấn: $12 - 5 = 7$ (xe).
Vậy có $3$ xe $4$ bánh, $5$ xe $6$ bánh chở $10$ tấn và $7$ xe $6$ bánh chở $8$ tấn.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 201 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Phương pháp khử, giả thiết tạm, tính ngược' and de_bai = 'Tìm một số, biết lấy số đó cộng với $6$ rồi chia cho $5$, lấy thương tìm được trừ đi $2$ được bao nhiêu nhân với $8$ thì kết quả cuối cùng là $32$.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Phương pháp khử, giả thiết tạm, tính ngược', 3, 'Tìm một số, biết lấy số đó cộng với $6$ rồi chia cho $5$, lấy thương tìm được trừ đi $2$ được bao nhiêu nhân với $8$ thì kết quả cuối cùng là $32$.', 'tu_luan', null, null, ngay_bat_dau + 200)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'số cần tìm là $24$.', 'Tính ngược từ cuối lên: $32:8 = 4$; $4 + 2 = 6$; $6 \times 5 = 30$; $30 - 6 = 24$.
Vậy số cần tìm là $24$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 202 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Phương pháp khử, giả thiết tạm, tính ngược' and de_bai = 'Lớp 5A tham gia học may, ngày thứ nhất có $\frac{1}{6}$ số học sinh của lớp và $2$ em tham gia, ngày thứ hai có $\frac{1}{4}$ số còn lại và $1$ em tham gia, ngày thứ ba có $\frac{2}{5}$ số còn lại sau hai ngày và $3$ em tham gia, ngày thứ tư có $\frac{1}{3}$ số còn lại sau $3$ ngày và $1$ em tham gia. Cuối cùng còn lại $5$ em chưa tham gia. Hỏi lớp 5A có bao nhiêu học sinh?') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Phương pháp khử, giả thiết tạm, tính ngược', 3, 'Lớp 5A tham gia học may, ngày thứ nhất có $\frac{1}{6}$ số học sinh của lớp và $2$ em tham gia, ngày thứ hai có $\frac{1}{4}$ số còn lại và $1$ em tham gia, ngày thứ ba có $\frac{2}{5}$ số còn lại sau hai ngày và $3$ em tham gia, ngày thứ tư có $\frac{1}{3}$ số còn lại sau $3$ ngày và $1$ em tham gia. Cuối cùng còn lại $5$ em chưa tham gia. Hỏi lớp 5A có bao nhiêu học sinh?', 'tu_luan', null, null, ngay_bat_dau + 201)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Ngày thứ nhất: $28$ em ứng với $1 - \frac{1}{6} = \frac{5}{6}$ số học sinh của lớp bớt $2$ em. Số học sinh lớp 5A: $(28 + 2):\frac{5}{6} = 36$ (học sinh).', 'Tính ngược từ cuối lên.
Ngày thứ tư: $5$ em còn lại ứng với $1 - \frac{1}{3} = \frac{2}{3}$ số còn lại sau $3$ ngày bớt $1$ em. Số em còn lại sau $3$ ngày: $(5 + 1):\frac{2}{3} = 9$ (em).
Ngày thứ ba: $9$ em ứng với $1 - \frac{2}{5} = \frac{3}{5}$ số còn lại sau hai ngày bớt $3$ em. Số em còn lại sau $2$ ngày: $(9 + 3):\frac{3}{5} = 20$ (em).
Ngày thứ hai: $20$ em ứng với $1 - \frac{1}{4} = \frac{3}{4}$ số còn lại sau ngày đầu bớt $1$ em. Số em còn lại sau ngày đầu: $(20 + 1):\frac{3}{4} = 28$ (em).
Ngày thứ nhất: $28$ em ứng với $1 - \frac{1}{6} = \frac{5}{6}$ số học sinh của lớp bớt $2$ em. Số học sinh lớp 5A: $(28 + 2):\frac{5}{6} = 36$ (học sinh).');
    so_moi := so_moi + 1;
  end if;

  -- Câu 203 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Phương pháp khử, giả thiết tạm, tính ngược' and de_bai = 'Một học sinh đọc $1$ quyển truyện trong $3$ ngày. Ngày đầu em đọc được $\frac{1}{5}$ số trang và $16$ trang. Ngày thứ hai đọc được $\frac{3}{10}$ số trang còn lại và $20$ trang. Ngày thứ ba đọc được $\frac{3}{4}$ số trang còn lại và $30$ trang cuối cùng. Hỏi quyển sách đó có bao nhiêu trang?') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Phương pháp khử, giả thiết tạm, tính ngược', 3, 'Một học sinh đọc $1$ quyển truyện trong $3$ ngày. Ngày đầu em đọc được $\frac{1}{5}$ số trang và $16$ trang. Ngày thứ hai đọc được $\frac{3}{10}$ số trang còn lại và $20$ trang. Ngày thứ ba đọc được $\frac{3}{4}$ số trang còn lại và $30$ trang cuối cùng. Hỏi quyển sách đó có bao nhiêu trang?', 'tu_luan', null, null, ngay_bat_dau + 202)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Ngày đầu: $200$ trang ứng với $1 - \frac{1}{5} = \frac{4}{5}$ số trang của quyển sách bớt $16$ trang. Số trang của quyển sách: $(200 + 16):\frac{4}{5} = 270$ (trang).', 'Tính ngược từ cuối lên.
Ngày thứ ba: $30$ trang cuối ứng với $1 - \frac{3}{4} = \frac{1}{4}$ số trang còn lại sau hai ngày. Số trang còn lại sau hai ngày: $30:\frac{1}{4} = 120$ (trang).
Ngày thứ hai: $120$ trang ứng với $1 - \frac{3}{10} = \frac{7}{10}$ số trang còn lại sau ngày đầu bớt $20$ trang. Số trang còn lại sau ngày đầu: $(120 + 20):\frac{7}{10} = 200$ (trang).
Ngày đầu: $200$ trang ứng với $1 - \frac{1}{5} = \frac{4}{5}$ số trang của quyển sách bớt $16$ trang. Số trang của quyển sách: $(200 + 16):\frac{4}{5} = 270$ (trang).');
    so_moi := so_moi + 1;
  end if;

  -- ================= TỈ SỐ PHẦN TRĂM =================

  -- Câu 204 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Tỉ số phần trăm' and de_bai = 'Một lớp học có $28$ em, trong đó có $7$ em học giỏi toán. Hãy tìm tỉ số phần trăm học sinh giỏi toán so với sĩ số của lớp.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Tỉ số phần trăm', 2, 'Một lớp học có $28$ em, trong đó có $7$ em học giỏi toán. Hãy tìm tỉ số phần trăm học sinh giỏi toán so với sĩ số của lớp.', 'tu_luan', null, null, ngay_bat_dau + 203)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Tỉ số phần trăm học sinh giỏi toán so với sĩ số lớp: $7:28 = \text{0,25} = 25\%$.', 'Tỉ số phần trăm học sinh giỏi toán so với sĩ số lớp: $7:28 = \text{0,25} = 25\%$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 205 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Tỉ số phần trăm' and de_bai = 'Một người bỏ ra $42\, 000$ đồng tiền vốn để mua rau. Sau khi bán hết số rau, người đó thu được $52\, 500$ đồng.
a) Tiền bán rau bằng bao nhiêu phần trăm tiền vốn?
b) Người đó thu lãi bao nhiêu phần trăm?') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Tỉ số phần trăm', 2, 'Một người bỏ ra $42\, 000$ đồng tiền vốn để mua rau. Sau khi bán hết số rau, người đó thu được $52\, 500$ đồng.
a) Tiền bán rau bằng bao nhiêu phần trăm tiền vốn?
b) Người đó thu lãi bao nhiêu phần trăm?', 'tu_luan', null, null, ngay_bat_dau + 204)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'a) Tiền bán rau so với tiền vốn: $52\, 500:42\, 000 = \text{1,25} = 125\%$.; b) Người đó thu lãi: $125\% - 100\% = 25\%$ (tiền vốn).', 'a) Tiền bán rau so với tiền vốn: $52\, 500:42\, 000 = \text{1,25} = 125\%$.
b) Người đó thu lãi: $125\% - 100\% = 25\%$ (tiền vốn).');
    so_moi := so_moi + 1;
  end if;

  -- Câu 206 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Tỉ số phần trăm' and de_bai = 'Vòi nước thứ nhất mỗi giờ chảy vào được $\frac{1}{6}$ thể tích của bể, vòi nước thứ hai mỗi giờ chảy vào được $\frac{1}{3}$ thể tích của bể. Hỏi cả hai vòi nước cùng chảy vào bể trong một giờ thì được bao nhiêu phần trăm thể tích của bể?') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Tỉ số phần trăm', 2, 'Vòi nước thứ nhất mỗi giờ chảy vào được $\frac{1}{6}$ thể tích của bể, vòi nước thứ hai mỗi giờ chảy vào được $\frac{1}{3}$ thể tích của bể. Hỏi cả hai vòi nước cùng chảy vào bể trong một giờ thì được bao nhiêu phần trăm thể tích của bể?', 'tu_luan', null, null, ngay_bat_dau + 205)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Trong một giờ cả hai vòi chảy được: $\frac{1}{6} + \frac{1}{3} = \frac{1}{2}$ (thể tích bể) $= 50\%$ thể tích bể.', 'Trong một giờ cả hai vòi chảy được: $\frac{1}{6} + \frac{1}{3} = \frac{1}{2}$ (thể tích bể) $= 50\%$ thể tích bể.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 207 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Tỉ số phần trăm' and de_bai = 'Chiếc xe đã đi được $40\%$ chiều dài của con đường dài $250\,\text{km}$. Tính phần còn lại của con đường mà xe còn phải đi.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Tỉ số phần trăm', 2, 'Chiếc xe đã đi được $40\%$ chiều dài của con đường dài $250\,\text{km}$. Tính phần còn lại của con đường mà xe còn phải đi.', 'tu_luan', null, null, ngay_bat_dau + 206)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Quãng đường xe còn phải đi: $250 \times 60\% = 150\,\left( \text{km} \right)$.', 'Phần đường còn lại chiếm: $100\% - 40\% = 60\%$.
Quãng đường xe còn phải đi: $250 \times 60\% = 150\,\left( \text{km} \right)$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 208 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Tỉ số phần trăm' and de_bai = 'Một cái xe đạp giá $400\, 000$ đồng, nay hạ giá $15\%$. Hỏi giá cái xe đạp bây giờ là bao nhiêu?') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Tỉ số phần trăm', 3, 'Một cái xe đạp giá $400\, 000$ đồng, nay hạ giá $15\%$. Hỏi giá cái xe đạp bây giờ là bao nhiêu?', 'tu_luan', null, null, ngay_bat_dau + 207)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Giá xe đạp bây giờ bằng $100\% - 15\% = 85\%$ giá cũ: $400\, 000 \times 85\% = 340\, 000$ (đồng).', 'Giá xe đạp bây giờ bằng $100\% - 15\% = 85\%$ giá cũ: $400\, 000 \times 85\% = 340\, 000$ (đồng).');
    so_moi := so_moi + 1;
  end if;

  -- Câu 209 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Tỉ số phần trăm' and de_bai = 'Một thư viện có $6000$ quyển sách. Cứ sau mỗi năm số sách thư viện lại tăng thêm $20\%$ (so với năm trước). Hỏi sau hai năm thư viện có tất cả bao nhiêu quyển sách?') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Tỉ số phần trăm', 3, 'Một thư viện có $6000$ quyển sách. Cứ sau mỗi năm số sách thư viện lại tăng thêm $20\%$ (so với năm trước). Hỏi sau hai năm thư viện có tất cả bao nhiêu quyển sách?', 'tu_luan', null, null, ngay_bat_dau + 208)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Sau năm thứ hai, số sách là: $7200 \times 120\% = 8640$ (quyển).', 'Sau năm thứ nhất, số sách là: $6000 \times 120\% = 7200$ (quyển).
Sau năm thứ hai, số sách là: $7200 \times 120\% = 8640$ (quyển).');
    so_moi := so_moi + 1;
  end if;

  -- Câu 210 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Tỉ số phần trăm' and de_bai = 'Người ta phơi $400\,\text{kg}$ hạt tươi, sau khi phơi thì khối lượng giảm đi $60\,\text{kg}$. Tính tỉ số phần trăm giữa lượng nước và lượng thuần hạt có trong hạt đã phơi khô. Biết rằng trong hạt tươi lượng nước chiếm tỉ lệ là $20\%$.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Tỉ số phần trăm', 3, 'Người ta phơi $400\,\text{kg}$ hạt tươi, sau khi phơi thì khối lượng giảm đi $60\,\text{kg}$. Tính tỉ số phần trăm giữa lượng nước và lượng thuần hạt có trong hạt đã phơi khô. Biết rằng trong hạt tươi lượng nước chiếm tỉ lệ là $20\%$.', 'tu_luan', null, null, ngay_bat_dau + 209)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Tỉ số phần trăm giữa lượng nước và lượng thuần hạt có trong hạt khô: $\frac{20 \times 100}{320}\% = \text{6,25}\%$.', 'Ta có sơ đồ:
Khối lượng nước trong hạt tươi: $400 \times 20\% = 80\,\left( \text{kg} \right)$.
Khối lượng thuần hạt trong hạt tươi và hạt khô bằng nhau và bằng: $400 - 80 = 320\,\left( \text{kg} \right)$.
Sau khi phơi, khối lượng giảm đi $60\,\text{kg}$ là do nước đã bay hơi. Khối lượng nước còn trong hạt khô: $80 - 60 = 20\,\left( \text{kg} \right)$.
Tỉ số phần trăm giữa lượng nước và lượng thuần hạt có trong hạt khô: $\frac{20 \times 100}{320}\% = \text{6,25}\%$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 211 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Tỉ số phần trăm' and de_bai = 'Hạt tươi có tỉ lệ nước là $15\%$, hạt khô có tỉ lệ nước là $10\%$. Để có $340\,\text{kg}$ hạt khô thì cần đem phơi bao nhiêu ki-lô-gam hạt tươi?') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Tỉ số phần trăm', 3, 'Hạt tươi có tỉ lệ nước là $15\%$, hạt khô có tỉ lệ nước là $10\%$. Để có $340\,\text{kg}$ hạt khô thì cần đem phơi bao nhiêu ki-lô-gam hạt tươi?', 'tu_luan', null, null, ngay_bat_dau + 210)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Khối lượng hạt tươi cần đem phơi: $306:85\% = 360\,\left( \text{kg} \right)$.', 'Lượng thuần hạt trong hạt khô chiếm: $100\% - 10\% = 90\%$, bằng: $340 \times 90\% = 306\,\left( \text{kg} \right)$.
Lượng thuần hạt trong hạt tươi cũng là $306\,\text{kg}$ và chiếm $100\% - 15\% = 85\%$.
Khối lượng hạt tươi cần đem phơi: $306:85\% = 360\,\left( \text{kg} \right)$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 212 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Tỉ số phần trăm' and de_bai = 'Lượng nước trong hạt tươi chiếm tỉ lệ $19\%$, trong hạt khô chiếm tỉ lệ $10\%$. Hỏi phơi $500\,\text{kg}$ hạt tươi sẽ được bao nhiêu ki-lô-gam hạt khô?') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Tỉ số phần trăm', 3, 'Lượng nước trong hạt tươi chiếm tỉ lệ $19\%$, trong hạt khô chiếm tỉ lệ $10\%$. Hỏi phơi $500\,\text{kg}$ hạt tươi sẽ được bao nhiêu ki-lô-gam hạt khô?', 'tu_luan', null, null, ngay_bat_dau + 211)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Khối lượng hạt khô thu được: $405:90\% = 450\,\left( \text{kg} \right)$.', 'Lượng thuần hạt trong $500\,\text{kg}$ hạt tươi: $500 \times (100\% - 19\%) = 500 \times 81\% = 405\,\left( \text{kg} \right)$.
Lượng thuần hạt chiếm $100\% - 10\% = 90\%$ khối lượng hạt khô.
Khối lượng hạt khô thu được: $405:90\% = 450\,\left( \text{kg} \right)$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 213 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Tỉ số phần trăm' and de_bai = 'Rơm tươi chứa $55\%$ nước, rơm khô chứa $4\%$ nước. Hỏi phơi $1$ tấn rơm tươi thu được bao nhiêu ki-lô-gam rơm khô? (Biết rằng trong quá trình phơi không có sự hao hụt nào khác ngoài nước.)') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Tỉ số phần trăm', 3, 'Rơm tươi chứa $55\%$ nước, rơm khô chứa $4\%$ nước. Hỏi phơi $1$ tấn rơm tươi thu được bao nhiêu ki-lô-gam rơm khô? (Biết rằng trong quá trình phơi không có sự hao hụt nào khác ngoài nước.)', 'tu_luan', null, null, ngay_bat_dau + 212)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Khối lượng rơm khô thu được: $450:96\% = \text{468,75}\,\left( \text{kg} \right)$.', 'Đổi: $1$ tấn $= 1000\,\text{kg}$.
Lượng rơm thuần (không chứa nước) trong rơm tươi: $1000 \times (100\% - 55\%) = 450\,\left( \text{kg} \right)$.
Lượng rơm thuần chiếm $100\% - 4\% = 96\%$ khối lượng rơm khô.
Khối lượng rơm khô thu được: $450:96\% = \text{468,75}\,\left( \text{kg} \right)$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 214 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Tỉ số phần trăm' and de_bai = 'Một người gửi $10\, 000\, 000$ đồng vào ngân hàng với lãi suất $7\%$ một năm. Sau $2$ năm người ấy mới rút hết tiền ra. Hỏi người đó nhận được bao nhiêu tiền? (Biết tiền lãi năm thứ nhất được nhập vào tiền gốc để tính lãi năm thứ hai.)') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Tỉ số phần trăm', 2, 'Một người gửi $10\, 000\, 000$ đồng vào ngân hàng với lãi suất $7\%$ một năm. Sau $2$ năm người ấy mới rút hết tiền ra. Hỏi người đó nhận được bao nhiêu tiền? (Biết tiền lãi năm thứ nhất được nhập vào tiền gốc để tính lãi năm thứ hai.)', 'tu_luan', null, null, ngay_bat_dau + 213)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'người đó nhận được $11\, 449\, 000$ đồng.', 'Sau năm thứ nhất người đó có: $10\, 000\, 000 \times 107\% = 10\, 700\, 000$ (đồng).
Sau năm thứ hai người đó có: $10\, 700\, 000 \times 107\% = 11\, 449\, 000$ (đồng).
Vậy người đó nhận được $11\, 449\, 000$ đồng.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 215 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Tỉ số phần trăm' and de_bai = 'Một ô tô du lịch ngày thứ nhất đi được $28\%$, ngày thứ hai đi được $32\%$ toàn bộ quãng đường dự định, ngày thứ ba đi nốt $240\,\text{km}$ còn lại. Hỏi trong ba ngày ô tô đó đã đi được quãng đường dài bao nhiêu?') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Tỉ số phần trăm', 2, 'Một ô tô du lịch ngày thứ nhất đi được $28\%$, ngày thứ hai đi được $32\%$ toàn bộ quãng đường dự định, ngày thứ ba đi nốt $240\,\text{km}$ còn lại. Hỏi trong ba ngày ô tô đó đã đi được quãng đường dài bao nhiêu?', 'tu_luan', null, null, ngay_bat_dau + 214)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Quãng đường ô tô đã đi trong ba ngày: $240:40\% = 600\,\left( \text{km} \right)$.', 'Ngày thứ ba ô tô đi được: $100\% - 28\% - 32\% = 40\%$ (quãng đường).
Quãng đường ô tô đã đi trong ba ngày: $240:40\% = 600\,\left( \text{km} \right)$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 216 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Tỉ số phần trăm' and de_bai = 'Một mảnh đất hình chữ nhật, nếu tăng chiều rộng thêm $\text{6,4}\,\text{m}$, đồng thời giảm chiều dài của nó đi $15\%$ thì diện tích của hình chữ nhật tăng thêm $2\%$. Tính chiều rộng mảnh đất ban đầu.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Tỉ số phần trăm', 2, 'Một mảnh đất hình chữ nhật, nếu tăng chiều rộng thêm $\text{6,4}\,\text{m}$, đồng thời giảm chiều dài của nó đi $15\%$ thì diện tích của hình chữ nhật tăng thêm $2\%$. Tính chiều rộng mảnh đất ban đầu.', 'tu_luan', null, null, ngay_bat_dau + 215)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'chiều rộng mảnh đất ban đầu là $32\,\text{m}$.', 'Coi diện tích ban đầu là $100\%$. Chiều dài mới bằng $85\%$ chiều dài cũ, diện tích mới bằng $102\%$ diện tích cũ.
Nếu chỉ giảm chiều dài đi $15\%$ (giữ nguyên chiều rộng) thì diện tích còn $85\%$ diện tích cũ.
Phần diện tích tăng thêm do tăng chiều rộng $\text{6,4}\,\text{m}$ (tính với chiều dài mới) là: $102\% - 85\% = 17\%$ diện tích cũ.
Phần diện tích đó bằng $\text{6,4} \times$ chiều dài mới $= \text{6,4} \times 85\% \times$ chiều dài cũ.
Mà $17\%$ diện tích cũ $= 17\% \times$ chiều rộng cũ $\times$ chiều dài cũ. Do đó:
$17\% \times$ chiều rộng cũ $= \text{6,4} \times 85\% \Rightarrow$ chiều rộng cũ $= \text{6,4} \times 85:17 = 32\,\left( \text{m} \right)$.
Vậy chiều rộng mảnh đất ban đầu là $32\,\text{m}$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 217 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Tỉ số phần trăm' and de_bai = 'Tỉ lệ nước trong hạt cà phê tươi là $22\%$. Có một tấn cà phê tươi đem phơi khô. Hỏi lượng nước cần bay hơi đi là bao nhiêu để lượng cà phê khô thu được chỉ có tỉ lệ nước là $4\%$?') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Tỉ số phần trăm', 2, 'Tỉ lệ nước trong hạt cà phê tươi là $22\%$. Có một tấn cà phê tươi đem phơi khô. Hỏi lượng nước cần bay hơi đi là bao nhiêu để lượng cà phê khô thu được chỉ có tỉ lệ nước là $4\%$?', 'tu_luan', null, null, ngay_bat_dau + 216)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Lượng nước cần bay hơi: $1000 - \text{812,5} = \text{187,5}\,\left( \text{kg} \right)$.', 'Đổi: $1$ tấn $= 1000\,\text{kg}$.
Lượng cà phê thuần trong cà phê tươi: $1000 \times (100\% - 22\%) = 780\,\left( \text{kg} \right)$.
Lượng cà phê thuần chiếm $100\% - 4\% = 96\%$ cà phê khô, nên khối lượng cà phê khô: $780:96\% = \text{812,5}\,\left( \text{kg} \right)$.
Lượng nước cần bay hơi: $1000 - \text{812,5} = \text{187,5}\,\left( \text{kg} \right)$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 218 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Tỉ số phần trăm' and de_bai = 'Người ta phơi $800\,\text{kg}$ thóc tươi, sau khi phơi thì khối lượng thóc giảm $120\,\text{kg}$. Tính tỉ số phần trăm giữa lượng nước và lượng thuần hạt có trong thóc đã phơi. Biết rằng trong thóc tươi nước chiếm $20\%$ và trong quá trình phơi không có sự hao hụt nào khác ngoài nước.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Tỉ số phần trăm', 2, 'Người ta phơi $800\,\text{kg}$ thóc tươi, sau khi phơi thì khối lượng thóc giảm $120\,\text{kg}$. Tính tỉ số phần trăm giữa lượng nước và lượng thuần hạt có trong thóc đã phơi. Biết rằng trong thóc tươi nước chiếm $20\%$ và trong quá trình phơi không có sự hao hụt nào khác ngoài nước.', 'tu_luan', null, null, ngay_bat_dau + 217)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Tỉ số phần trăm giữa lượng nước và lượng thuần hạt trong thóc đã phơi: $\frac{40 \times 100}{640}\% = \text{6,25}\%$.', 'Lượng nước trong thóc tươi: $800 \times 20\% = 160\,\left( \text{kg} \right)$; lượng thuần hạt: $800 - 160 = 640\,\left( \text{kg} \right)$.
Khối lượng giảm $120\,\text{kg}$ là do nước bay hơi, nên lượng nước còn trong thóc đã phơi: $160 - 120 = 40\,\left( \text{kg} \right)$.
Tỉ số phần trăm giữa lượng nước và lượng thuần hạt trong thóc đã phơi: $\frac{40 \times 100}{640}\% = \text{6,25}\%$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 219 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Tỉ số phần trăm' and de_bai = 'Khi gỗ tươi vừa hạ nước chiếm $25\%$. Sau khi phơi sấy khô để đóng đồ nước còn $4\%$. Hỏi lượng nước đã bay hơi là bao nhiêu ki-lô-gam trong quá trình phơi sấy $2$ tấn gỗ tươi để lấy gỗ khô đóng đồ? (Biết rằng trong quá trình phơi sấy không có sự hao hụt nào khác ngoài nước.)') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Tỉ số phần trăm', 2, 'Khi gỗ tươi vừa hạ nước chiếm $25\%$. Sau khi phơi sấy khô để đóng đồ nước còn $4\%$. Hỏi lượng nước đã bay hơi là bao nhiêu ki-lô-gam trong quá trình phơi sấy $2$ tấn gỗ tươi để lấy gỗ khô đóng đồ? (Biết rằng trong quá trình phơi sấy không có sự hao hụt nào khác ngoài nước.)', 'tu_luan', null, null, ngay_bat_dau + 218)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Lượng nước đã bay hơi: $2000 - \text{1562,5} = \text{437,5}\,\left( \text{kg} \right)$.', 'Đổi: $2$ tấn $= 2000\,\text{kg}$.
Lượng gỗ thuần trong gỗ tươi: $2000 \times (100\% - 25\%) = 1500\,\left( \text{kg} \right)$.
Lượng gỗ thuần chiếm $100\% - 4\% = 96\%$ khối lượng gỗ khô, nên khối lượng gỗ khô: $1500:96\% = \text{1562,5}\,\left( \text{kg} \right)$.
Lượng nước đã bay hơi: $2000 - \text{1562,5} = \text{437,5}\,\left( \text{kg} \right)$.');
    so_moi := so_moi + 1;
  end if;

  -- ================= CHUYỂN ĐỘNG ĐỀU =================

  -- Câu 220 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Chuyển động đều' and de_bai = 'Một người đi xe đạp quãng đường $\text{18,3}\,\text{km}$ hết $\text{1,5}$ giờ. Hỏi cứ đi với vận tốc như vậy thì người đi quãng đường $\text{30,5}\,\text{km}$ hết bao nhiêu thời gian?') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Chuyển động đều', 2, 'Một người đi xe đạp quãng đường $\text{18,3}\,\text{km}$ hết $\text{1,5}$ giờ. Hỏi cứ đi với vận tốc như vậy thì người đi quãng đường $\text{30,5}\,\text{km}$ hết bao nhiêu thời gian?', 'tu_luan', null, null, ngay_bat_dau + 219)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Thời gian đi quãng đường $\text{30,5}\,\text{km}$: $\text{30,5}:\text{12,2} = \text{2,5}$ (giờ) $= 2$ giờ $30$ phút.', 'Vận tốc của người đi xe đạp: $\text{18,3}:\text{1,5} = \text{12,2}\,\left( \text{km/h} \right)$.
Thời gian đi quãng đường $\text{30,5}\,\text{km}$: $\text{30,5}:\text{12,2} = \text{2,5}$ (giờ) $= 2$ giờ $30$ phút.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 221 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Chuyển động đều' and de_bai = 'Một xe máy chạy qua chiếc cầu dài $250\,\text{m}$ hết $20$ giây. Hỏi với vận tốc đó xe máy đi quãng đường dài $120\,\text{km}$ hết bao nhiêu thời gian?') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Chuyển động đều', 2, 'Một xe máy chạy qua chiếc cầu dài $250\,\text{m}$ hết $20$ giây. Hỏi với vận tốc đó xe máy đi quãng đường dài $120\,\text{km}$ hết bao nhiêu thời gian?', 'tu_luan', null, null, ngay_bat_dau + 220)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Thời gian đi quãng đường $120\,\text{km}$: $120:45 = \frac{8}{3}$ (giờ) $= 2$ giờ $40$ phút.', 'Vận tốc của xe máy: $250:20 = \text{12,5}\,\left( \text{m/s} \right)$.
Đổi: $\text{12,5}\,\text{m/s} = \text{12,5} \times 3600:1000 = 45\,\text{km/h}$.
Thời gian đi quãng đường $120\,\text{km}$: $120:45 = \frac{8}{3}$ (giờ) $= 2$ giờ $40$ phút.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 222 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Chuyển động đều' and de_bai = 'Hai thành phố cách nhau $\text{208,5}\,\text{km}$, một xe máy đi từ thành phố A đến thành phố B với vận tốc là $\text{38,6}\,\text{km/h}$. Một ô tô khởi hành cùng một lúc với xe máy đi từ thành phố B đến thành phố A với vận tốc $\text{44,8}\,\text{km/h}$. Hỏi sau mấy giờ xe máy và ô tô gặp nhau?') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Chuyển động đều', 2, 'Hai thành phố cách nhau $\text{208,5}\,\text{km}$, một xe máy đi từ thành phố A đến thành phố B với vận tốc là $\text{38,6}\,\text{km/h}$. Một ô tô khởi hành cùng một lúc với xe máy đi từ thành phố B đến thành phố A với vận tốc $\text{44,8}\,\text{km/h}$. Hỏi sau mấy giờ xe máy và ô tô gặp nhau?', 'tu_luan', null, null, ngay_bat_dau + 221)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Thời gian để hai xe gặp nhau: $\text{208,5}:\text{83,4} = \text{2,5}$ (giờ) $= 2$ giờ $30$ phút.', 'Tổng vận tốc hai xe: $\text{38,6} + \text{44,8} = \text{83,4}\,\left( \text{km/h} \right)$.
Thời gian để hai xe gặp nhau: $\text{208,5}:\text{83,4} = \text{2,5}$ (giờ) $= 2$ giờ $30$ phút.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 223 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Chuyển động đều' and de_bai = 'Một ô tô đi từ A đến B với vận tốc $54\,\text{km/h}$ cùng lúc đó một xe máy đi từ B đến A với vận tốc $36\,\text{km/h}$. Sau $2$ giờ ô tô và xe máy gặp nhau. Tính quãng đường $AB$.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Chuyển động đều', 2, 'Một ô tô đi từ A đến B với vận tốc $54\,\text{km/h}$ cùng lúc đó một xe máy đi từ B đến A với vận tốc $36\,\text{km/h}$. Sau $2$ giờ ô tô và xe máy gặp nhau. Tính quãng đường $AB$.', 'tu_luan', null, null, ngay_bat_dau + 222)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Quãng đường $AB$: $90 \times 2 = 180\,\left( \text{km} \right)$.', 'Tổng vận tốc hai xe: $54 + 36 = 90\,\left( \text{km/h} \right)$.
Quãng đường $AB$: $90 \times 2 = 180\,\left( \text{km} \right)$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 224 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Chuyển động đều' and de_bai = 'Hai ô tô ở A và B cách nhau $60\,\text{km}$ cùng khởi hành một lúc và đi cùng chiều về phía C. Sau $\text{2,5}$ giờ thì ô tô đi từ A đuổi kịp ô tô đi từ B.
a) Tìm vận tốc mỗi ô tô biết rằng tổng hai vận tốc là $76\,\text{km/h}$.
b) Tính quãng đường đi từ A đến lúc xe từ A đuổi kịp xe đi từ B.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Chuyển động đều', 3, 'Hai ô tô ở A và B cách nhau $60\,\text{km}$ cùng khởi hành một lúc và đi cùng chiều về phía C. Sau $\text{2,5}$ giờ thì ô tô đi từ A đuổi kịp ô tô đi từ B.
a) Tìm vận tốc mỗi ô tô biết rằng tổng hai vận tốc là $76\,\text{km/h}$.
b) Tính quãng đường đi từ A đến lúc xe từ A đuổi kịp xe đi từ B.', 'tu_luan', null, null, ngay_bat_dau + 223)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'a) Vận tốc ô tô đi từ A: $(76 + 24):2 = 50\,\left( \text{km/h} \right)$; vận tốc ô tô đi từ B: $76 - 50 = 26\,\left( \text{km/h} \right)$.; b) Quãng đường ô tô từ A đã đi đến lúc đuổi kịp: $50 \times \text{2,5} = 125\,\left( \text{km} \right)$.', 'a) Hiệu vận tốc hai ô tô: $60:\text{2,5} = 24\,\left( \text{km/h} \right)$.
Vận tốc ô tô đi từ A: $(76 + 24):2 = 50\,\left( \text{km/h} \right)$; vận tốc ô tô đi từ B: $76 - 50 = 26\,\left( \text{km/h} \right)$.
b) Quãng đường ô tô từ A đã đi đến lúc đuổi kịp: $50 \times \text{2,5} = 125\,\left( \text{km} \right)$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 225 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Chuyển động đều' and de_bai = 'Một người đi xe đạp khởi hành từ A đến B với vận tốc $12\,\text{km/h}$. Sau $3$ giờ một xe máy cũng đi từ A đến B với vận tốc $36\,\text{km/h}$. Hỏi kể từ lúc xe máy bắt đầu đi thì sau bao lâu xe máy đuổi kịp xe đạp?') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Chuyển động đều', 3, 'Một người đi xe đạp khởi hành từ A đến B với vận tốc $12\,\text{km/h}$. Sau $3$ giờ một xe máy cũng đi từ A đến B với vận tốc $36\,\text{km/h}$. Hỏi kể từ lúc xe máy bắt đầu đi thì sau bao lâu xe máy đuổi kịp xe đạp?', 'tu_luan', null, null, ngay_bat_dau + 224)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Thời gian xe máy đuổi kịp xe đạp: $36:24 = \text{1,5}$ (giờ) $= 1$ giờ $30$ phút.', 'Khi xe máy bắt đầu đi, xe đạp đã đi được: $12 \times 3 = 36\,\left( \text{km} \right)$.
Hiệu vận tốc: $36 - 12 = 24\,\left( \text{km/h} \right)$.
Thời gian xe máy đuổi kịp xe đạp: $36:24 = \text{1,5}$ (giờ) $= 1$ giờ $30$ phút.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 226 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Chuyển động đều' and de_bai = 'Một ca nô khi ngược dòng từ A đến B mỗi giờ đi được $10\,\text{km}$. Sau $8$ giờ $24$ phút thì đến B. Biết vận tốc dòng chảy là $2\,\text{km}$/giờ. Hỏi ca nô đó đi xuôi dòng từ B đến A thì hết bao nhiêu thời gian?') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Chuyển động đều', 3, 'Một ca nô khi ngược dòng từ A đến B mỗi giờ đi được $10\,\text{km}$. Sau $8$ giờ $24$ phút thì đến B. Biết vận tốc dòng chảy là $2\,\text{km}$/giờ. Hỏi ca nô đó đi xuôi dòng từ B đến A thì hết bao nhiêu thời gian?', 'tu_luan', null, null, ngay_bat_dau + 225)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Thời gian đi xuôi dòng từ B đến A: $84:14 = 6$ (giờ).', 'Đổi: $8$ giờ $24$ phút $= \text{8,4}$ giờ.
Quãng đường $AB$: $10 \times \text{8,4} = 84\,\left( \text{km} \right)$.
Vận tốc thực của ca nô: $10 + 2 = 12\,\left( \text{km/h} \right)$. Vận tốc xuôi dòng: $12 + 2 = 14\,\left( \text{km/h} \right)$.
Thời gian đi xuôi dòng từ B đến A: $84:14 = 6$ (giờ).');
    so_moi := so_moi + 1;
  end if;

  -- Câu 227 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Chuyển động đều' and de_bai = 'Một xe máy đi từ A với vận tốc $30\,\text{km}$/giờ và sau $1\frac{1}{2}$ giờ thì đến B. Hỏi một người đi xe đạp với vận tốc bằng $\frac{3}{5}$ vận tốc của xe máy thì phải mất mấy giờ thì mới đi được quãng đường $AB$?') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Chuyển động đều', 2, 'Một xe máy đi từ A với vận tốc $30\,\text{km}$/giờ và sau $1\frac{1}{2}$ giờ thì đến B. Hỏi một người đi xe đạp với vận tốc bằng $\frac{3}{5}$ vận tốc của xe máy thì phải mất mấy giờ thì mới đi được quãng đường $AB$?', 'tu_luan', null, null, ngay_bat_dau + 226)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Thời gian người đi xe đạp đi hết quãng đường $AB$: $45:18 = \text{2,5}$ (giờ) $= 2$ giờ $30$ phút.', 'Quãng đường $AB$: $30 \times \text{1,5} = 45\,\left( \text{km} \right)$.
Vận tốc người đi xe đạp: $30 \times \frac{3}{5} = 18\,\left( \text{km/h} \right)$.
Thời gian người đi xe đạp đi hết quãng đường $AB$: $45:18 = \text{2,5}$ (giờ) $= 2$ giờ $30$ phút.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 228 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Chuyển động đều' and de_bai = 'Tại hai đầu của một quãng đường dài $\text{17,25}\,\text{km}$ một người đi bộ và một người chạy xuất phát cùng một lúc và ngược chiều nhau. Vận tốc người đi bộ bằng $\text{4,2}\,\text{km/h}$, vận tốc người chạy bằng $\text{9,6}\,\text{km/h}$. Tính thời gian để hai người gặp nhau.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Chuyển động đều', 2, 'Tại hai đầu của một quãng đường dài $\text{17,25}\,\text{km}$ một người đi bộ và một người chạy xuất phát cùng một lúc và ngược chiều nhau. Vận tốc người đi bộ bằng $\text{4,2}\,\text{km/h}$, vận tốc người chạy bằng $\text{9,6}\,\text{km/h}$. Tính thời gian để hai người gặp nhau.', 'tu_luan', null, null, ngay_bat_dau + 227)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Thời gian để hai người gặp nhau: $\text{17,25}:\text{13,8} = \text{1,25}$ (giờ) $= 1$ giờ $15$ phút.', 'Tổng vận tốc hai người: $\text{4,2} + \text{9,6} = \text{13,8}\,\left( \text{km/h} \right)$.
Thời gian để hai người gặp nhau: $\text{17,25}:\text{13,8} = \text{1,25}$ (giờ) $= 1$ giờ $15$ phút.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 229 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Chuyển động đều' and de_bai = 'Hai ô tô ở A và B cách nhau $45\,\text{km}$ cùng khởi hành một lúc và đi cùng chiều về phía C. Sau $3$ giờ ô tô đi từ A đuổi kịp ô tô đi từ B và gặp nhau tại C.
a) Tìm vận tốc của mỗi ô tô, biết tỉ số vận tốc của hai ô tô là $2$.
b) Tính quãng đường $BC$.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Chuyển động đều', 2, 'Hai ô tô ở A và B cách nhau $45\,\text{km}$ cùng khởi hành một lúc và đi cùng chiều về phía C. Sau $3$ giờ ô tô đi từ A đuổi kịp ô tô đi từ B và gặp nhau tại C.
a) Tìm vận tốc của mỗi ô tô, biết tỉ số vận tốc của hai ô tô là $2$.
b) Tính quãng đường $BC$.', 'tu_luan', null, null, ngay_bat_dau + 228)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'a) Vận tốc ô tô đi từ B: $15\,\text{km/h}$; vận tốc ô tô đi từ A: $15 \times 2 = 30\,\left( \text{km/h} \right)$.; b) Quãng đường $BC$: $15 \times 3 = 45\,\left( \text{km} \right)$.', 'a) Hiệu vận tốc hai ô tô: $45:3 = 15\,\left( \text{km/h} \right)$.
Vận tốc ô tô đi từ A gấp $2$ lần vận tốc ô tô đi từ B, nên hiệu số phần là $2 - 1 = 1$ (phần), ứng với $15\,\text{km/h}$.
Vận tốc ô tô đi từ B: $15\,\text{km/h}$; vận tốc ô tô đi từ A: $15 \times 2 = 30\,\left( \text{km/h} \right)$.
b) Quãng đường $BC$: $15 \times 3 = 45\,\left( \text{km} \right)$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 230 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Chuyển động đều' and de_bai = 'Một ca nô chạy trên một khúc sông từ bến A đến bến B, khi đi xuôi dòng thì mất $5$ giờ, khi đi ngược dòng thì mất $6$ giờ. Tính khoảng cách từ bến A đến bến B, biết vận tốc của ca nô khi đi xuôi dòng hơn vận tốc của ca nô khi đi ngược dòng là $6\,\text{km}$/giờ.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Chuyển động đều', 2, 'Một ca nô chạy trên một khúc sông từ bến A đến bến B, khi đi xuôi dòng thì mất $5$ giờ, khi đi ngược dòng thì mất $6$ giờ. Tính khoảng cách từ bến A đến bến B, biết vận tốc của ca nô khi đi xuôi dòng hơn vận tốc của ca nô khi đi ngược dòng là $6\,\text{km}$/giờ.', 'tu_luan', null, null, ngay_bat_dau + 229)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Khoảng cách từ bến A đến bến B: $36 \times 5 = 180\,\left( \text{km} \right)$.', 'Trên cùng quãng đường, vận tốc và thời gian tỉ lệ nghịch. Tỉ số thời gian xuôi dòng và ngược dòng là $\frac{5}{6}$ nên tỉ số vận tốc xuôi dòng và ngược dòng là $\frac{6}{5}$.
Coi vận tốc xuôi dòng là $6$ phần thì vận tốc ngược dòng là $5$ phần. Hiệu số phần: $1$ (phần) ứng với $6\,\text{km/h}$.
Vận tốc xuôi dòng: $6 \times 6 = 36\,\left( \text{km/h} \right)$.
Khoảng cách từ bến A đến bến B: $36 \times 5 = 180\,\left( \text{km} \right)$.');
    so_moi := so_moi + 1;
  end if;

  -- ================= DIỆN TÍCH TAM GIÁC, TỨ GIÁC, HÌNH TRÒN =================

  -- Câu 231 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Diện tích tam giác, tứ giác, hình tròn' and de_bai = 'Cho tam giác $ABC$, cạnh $BC$ có độ dài bằng $8\,\text{cm}$, điểm $M$ là điểm chính giữa cạnh $BC$. Chiều cao $AH$ của tam giác $ABC$ dài $5\,\text{cm}$.
a) Tính diện tích các tam giác $ABM$ và $ACM$.
b) So sánh diện tích tam giác $ABM$ và diện tích tam giác $ACM$.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Diện tích tam giác, tứ giác, hình tròn', 2, 'Cho tam giác $ABC$, cạnh $BC$ có độ dài bằng $8\,\text{cm}$, điểm $M$ là điểm chính giữa cạnh $BC$. Chiều cao $AH$ của tam giác $ABC$ dài $5\,\text{cm}$.
a) Tính diện tích các tam giác $ABM$ và $ACM$.
b) So sánh diện tích tam giác $ABM$ và diện tích tam giác $ACM$.', 'tu_luan', null, 'anh hinh-de/l5-rId114.png', ngay_bat_dau + 230)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'a) $S_{ABM} = \frac{4 \times 5}{2} = 10\,\left( \text{cm}^{2} \right)$; $S_{ACM} = \frac{4 \times 5}{2} = 10\,\left( \text{cm}^{2} \right)$.; b) Diện tích tam giác $ABM$ bằng diện tích tam giác $ACM$.', '$BM = MC = 8:2 = 4\,\left( \text{cm} \right)$. Hai tam giác $ABM$ và $ACM$ đều có chiều cao $AH = 5\,\text{cm}$.
a) $S_{ABM} = \frac{4 \times 5}{2} = 10\,\left( \text{cm}^{2} \right)$; $S_{ACM} = \frac{4 \times 5}{2} = 10\,\left( \text{cm}^{2} \right)$.
b) Diện tích tam giác $ABM$ bằng diện tích tam giác $ACM$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 232 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Diện tích tam giác, tứ giác, hình tròn' and de_bai = 'Một mảnh vườn hình chữ nhật có chiều dài là $30\,\text{m}$ và chiều rộng là $20\,\text{m}$. Tính chu vi và diện tích của mảnh vườn đó.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Diện tích tam giác, tứ giác, hình tròn', 3, 'Một mảnh vườn hình chữ nhật có chiều dài là $30\,\text{m}$ và chiều rộng là $20\,\text{m}$. Tính chu vi và diện tích của mảnh vườn đó.', 'tu_luan', null, null, ngay_bat_dau + 231)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Chu vi mảnh vườn: $(30 + 20) \times 2 = 100\,\left( \text{m} \right)$. Diện tích mảnh vườn: $30 \times 20 = 600\,\left( \text{m}^{2} \right)$.', 'Chu vi mảnh vườn: $(30 + 20) \times 2 = 100\,\left( \text{m} \right)$. Diện tích mảnh vườn: $30 \times 20 = 600\,\left( \text{m}^{2} \right)$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 233 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Diện tích tam giác, tứ giác, hình tròn' and de_bai = 'Một mảnh đất hình chữ nhật có chiều dài gấp $2$ lần chiều rộng. Biết chu vi mảnh đất đó là $120\,\text{m}$. Tính diện tích mảnh đất đó.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Diện tích tam giác, tứ giác, hình tròn', 3, 'Một mảnh đất hình chữ nhật có chiều dài gấp $2$ lần chiều rộng. Biết chu vi mảnh đất đó là $120\,\text{m}$. Tính diện tích mảnh đất đó.', 'tu_luan', null, null, ngay_bat_dau + 232)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Chiều rộng: $60:3 = 20\,\left( \text{m} \right)$; chiều dài: $20 \times 2 = 40\,\left( \text{m} \right)$. Diện tích: $40 \times 20 = 800\,\left( \text{m}^{2} \right)$.', 'Nửa chu vi: $120:2 = 60\,\left( \text{m} \right)$. Coi chiều rộng là $1$ phần thì chiều dài là $2$ phần, tổng $3$ phần.
Chiều rộng: $60:3 = 20\,\left( \text{m} \right)$; chiều dài: $20 \times 2 = 40\,\left( \text{m} \right)$. Diện tích: $40 \times 20 = 800\,\left( \text{m}^{2} \right)$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 234 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Diện tích tam giác, tứ giác, hình tròn' and de_bai = 'Một hình chữ nhật, biết nếu tăng chiều dài lên $2\,\text{m}$ thì diện tích hình chữ nhật đó tăng $20\,\text{m}^{2}$, còn nếu giảm chiều rộng đi $2\,\text{m}$ thì diện tích hình chữ nhật đó giảm đi $30\,\text{m}^{2}$. Tính chu vi và diện tích hình chữ nhật đó.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Diện tích tam giác, tứ giác, hình tròn', 3, 'Một hình chữ nhật, biết nếu tăng chiều dài lên $2\,\text{m}$ thì diện tích hình chữ nhật đó tăng $20\,\text{m}^{2}$, còn nếu giảm chiều rộng đi $2\,\text{m}$ thì diện tích hình chữ nhật đó giảm đi $30\,\text{m}^{2}$. Tính chu vi và diện tích hình chữ nhật đó.', 'tu_luan', null, null, ngay_bat_dau + 233)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Chu vi: $(15 + 10) \times 2 = 50\,\left( \text{m} \right)$. Diện tích: $15 \times 10 = 150\,\left( \text{m}^{2} \right)$.', 'Tăng chiều dài $2\,\text{m}$ thì phần diện tích tăng thêm là hình chữ nhật có một cạnh $2\,\text{m}$, cạnh kia bằng chiều rộng. Chiều rộng: $20:2 = 10\,\left( \text{m} \right)$.
Giảm chiều rộng $2\,\text{m}$ thì phần diện tích giảm đi là hình chữ nhật có một cạnh $2\,\text{m}$, cạnh kia bằng chiều dài. Chiều dài: $30:2 = 15\,\left( \text{m} \right)$.
Chu vi: $(15 + 10) \times 2 = 50\,\left( \text{m} \right)$. Diện tích: $15 \times 10 = 150\,\left( \text{m}^{2} \right)$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 235 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Diện tích tam giác, tứ giác, hình tròn' and de_bai = 'Biết hình thoi $ABCD$ là một tứ giác có $4$ cạnh bằng nhau, có hai đường chéo $AC$ và $BD$ vuông góc với nhau tại $O$. Chứng tỏ rằng diện tích của hình thoi $ABCD$ bằng $\frac{AC \times BD}{2}$.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Diện tích tam giác, tứ giác, hình tròn', 3, 'Biết hình thoi $ABCD$ là một tứ giác có $4$ cạnh bằng nhau, có hai đường chéo $AC$ và $BD$ vuông góc với nhau tại $O$. Chứng tỏ rằng diện tích của hình thoi $ABCD$ bằng $\frac{AC \times BD}{2}$.', 'tu_luan', null, 'anh hinh-de/l5-rId121.png', ngay_bat_dau + 234)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$S_{ABCD} = S_{ABC} + S_{ADC} = \frac{AC \times OB}{2} + \frac{AC \times OD}{2} = \frac{AC \times (OB + OD)}{2} = \frac{AC \times BD}{2}$.', 'Đường chéo $AC$ chia hình thoi thành hai tam giác $ABC$ và $ADC$. Vì $BD\bot AC$ tại $O$ nên $OB$ là chiều cao của tam giác $ABC$, $OD$ là chiều cao của tam giác $ADC$ (ứng với đáy $AC$).
$S_{ABCD} = S_{ABC} + S_{ADC} = \frac{AC \times OB}{2} + \frac{AC \times OD}{2} = \frac{AC \times (OB + OD)}{2} = \frac{AC \times BD}{2}$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 236 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Diện tích tam giác, tứ giác, hình tròn' and de_bai = 'Biết hình bình hành $ABCD$ là một tứ giác có các cặp cạnh đối song song với nhau. Đáy $AB$ có độ dài bằng $a$ (đơn vị đo) và chiều cao $AH$ bằng $h$ (đơn vị đo).
a) Chứng tỏ rằng: Diện tích hình bình hành $ABCD$ bằng $a \times h$ (đơn vị diện tích).
b) Tính diện tích hình bình hành $ABCD$, biết $a = 10\,\text{cm}$, $h = 6\,\text{cm}$.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Diện tích tam giác, tứ giác, hình tròn', 3, 'Biết hình bình hành $ABCD$ là một tứ giác có các cặp cạnh đối song song với nhau. Đáy $AB$ có độ dài bằng $a$ (đơn vị đo) và chiều cao $AH$ bằng $h$ (đơn vị đo).
a) Chứng tỏ rằng: Diện tích hình bình hành $ABCD$ bằng $a \times h$ (đơn vị diện tích).
b) Tính diện tích hình bình hành $ABCD$, biết $a = 10\,\text{cm}$, $h = 6\,\text{cm}$.', 'tu_luan', null, 'anh hinh-de/l5-rId124.png', ngay_bat_dau + 235)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'a) $S_{ABCD} = \frac{a \times h}{2} + \frac{a \times h}{2} = a \times h$ (đơn vị diện tích).; b) $S_{ABCD} = 10 \times 6 = 60\,\left( \text{cm}^{2} \right)$.', 'a) Đường chéo $AC$ chia hình bình hành thành hai tam giác $ABC$ và $CDA$.
Tam giác $ABC$ có đáy $AB = a$, chiều cao ứng với đáy $AB$ bằng khoảng cách giữa hai cạnh song song $AB$ và $DC$, tức là bằng $AH = h$. Do đó $S_{ABC} = \frac{a \times h}{2}$.
Tam giác $CDA$ có đáy $DC = AB = a$, chiều cao $AH = h$. Do đó $S_{CDA} = \frac{a \times h}{2}$.
Vậy $S_{ABCD} = \frac{a \times h}{2} + \frac{a \times h}{2} = a \times h$ (đơn vị diện tích).
b) $S_{ABCD} = 10 \times 6 = 60\,\left( \text{cm}^{2} \right)$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 237 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Diện tích tam giác, tứ giác, hình tròn' and de_bai = 'Một khu đất hình vuông, biết nếu tăng độ dài mỗi cạnh của hình vuông lên $2\,\text{m}$ thì diện tích hình vuông tăng lên $64\,\text{m}^{2}$. Tính chu vi và diện tích của khu đất khi chưa tăng độ dài cạnh.') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Diện tích tam giác, tứ giác, hình tròn', 2, 'Một khu đất hình vuông, biết nếu tăng độ dài mỗi cạnh của hình vuông lên $2\,\text{m}$ thì diện tích hình vuông tăng lên $64\,\text{m}^{2}$. Tính chu vi và diện tích của khu đất khi chưa tăng độ dài cạnh.', 'tu_luan', null, null, ngay_bat_dau + 236)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Chu vi khu đất: $15 \times 4 = 60\,\left( \text{m} \right)$. Diện tích khu đất: $15 \times 15 = 225\,\left( \text{m}^{2} \right)$.', 'Gọi cạnh khu đất ban đầu là $a$. Khi tăng mỗi cạnh $2\,\text{m}$, phần diện tích tăng thêm gồm hai hình chữ nhật có các cạnh $a$ và $2\,\text{m}$, cùng một hình vuông cạnh $2\,\text{m}$.
$2 \times (a \times 2) + 2 \times 2 = 64 \Rightarrow 4 \times a = 60 \Rightarrow a = 15\,\left( \text{m} \right)$.
Chu vi khu đất: $15 \times 4 = 60\,\left( \text{m} \right)$. Diện tích khu đất: $15 \times 15 = 225\,\left( \text{m}^{2} \right)$.');
    so_moi := so_moi + 1;
  end if;

  -- Câu 238 (tu_luan)
  if not exists (select 1 from public.problems where khoi_lop = 5 and chu_de = 'Diện tích tam giác, tứ giác, hình tròn' and de_bai = 'Một hình chữ nhật, biết nếu cùng tăng chiều dài và chiều rộng hình chữ nhật đó lên $3\,\text{cm}$ thì diện tích tăng thêm $57\,\text{cm}^{2}$. Hỏi chu vi hình chữ nhật đó bằng bao nhiêu xăng-ti-mét?') then
    insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
    values (5, 'Diện tích tam giác, tứ giác, hình tròn', 2, 'Một hình chữ nhật, biết nếu cùng tăng chiều dài và chiều rộng hình chữ nhật đó lên $3\,\text{cm}$ thì diện tích tăng thêm $57\,\text{cm}^{2}$. Hỏi chu vi hình chữ nhật đó bằng bao nhiêu xăng-ti-mét?', 'tu_luan', null, null, ngay_bat_dau + 237)
    returning id into p_id;
    insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Chu vi hình chữ nhật: $16 \times 2 = 32\,\left( \text{cm} \right)$.', 'Phần diện tích tăng thêm gồm: hình chữ nhật có các cạnh là chiều dài và $3\,\text{cm}$, hình chữ nhật có các cạnh là chiều rộng và $3\,\text{cm}$, và hình vuông cạnh $3\,\text{cm}$.
$3 \times ($chiều dài $+$ chiều rộng$) + 3 \times 3 = 57 \Rightarrow$ chiều dài $+$ chiều rộng $= (57 - 9):3 = 16\,\left( \text{cm} \right)$.
Chu vi hình chữ nhật: $16 \times 2 = 32\,\left( \text{cm} \right)$.');
    so_moi := so_moi + 1;
  end if;

  raise notice 'Đã thêm % câu mới (câu đã có thì bỏ qua).', so_moi;
end $$;

-- Kiểm tra: số câu lớp 5 theo từng chủ đề
select chu_de as "Chủ đề", count(*) as "Số câu", min(ngay_dang) as "Từ ngày", max(ngay_dang) as "Đến ngày"
from public.problems where khoi_lop = 5 and ngay_dang is not null
group by chu_de order by min(ngay_dang);
