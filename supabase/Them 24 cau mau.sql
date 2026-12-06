-- =====================================================================
-- HỌC TOÁN MỖI NGÀY · 24 câu mẫu lớp 6-9 (trắc nghiệm, đúng/sai, trả lời ngắn)
-- File này CÓ ĐÁP ÁN: chỉ dán vào Supabase > SQL Editor > Run.
-- KHÔNG để file này trong thư mục dự án / GitHub.
-- Chạy SAU file 08a-chi-them-dang-cau.sql. Chạy lại không bị trùng câu.
-- Mỗi ngày 1 câu, bắt đầu từ ngày 06/12/2026 (sửa ngày ở cột ngay_dang nếu muốn).
-- =====================================================================

-- Câu 1: Lớp 6 · Ước và bội · TN
with p as (
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  select 6, 'Ước và bội', 1, '$\text{ƯCLN}(18, 24)$ bằng', 'trac_nghiem', '["$6$", "$3$", "$12$", "$72$"]'::jsonb, null, '2026-12-06'
  where not exists (select 1 from public.problems where de_bai = '$\text{ƯCLN}(18, 24)$ bằng' and khoi_lop = 6)
  returning id
)
insert into public.problem_answers (problem_id, dap_an, loi_giai_mau)
select id, 'A', '$18 = 2 \cdot 3^2$, $24 = 2^3 \cdot 3$ nên $\text{ƯCLN}(18, 24) = 2 \cdot 3 = 6$.' from p;

-- Câu 2: Lớp 6 · Phân số · TN
with p as (
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  select 6, 'Phân số', 1, 'Kết quả của phép tính $\dfrac{1}{2} + \dfrac{1}{3}$ là', 'trac_nghiem', '["$\\dfrac{2}{5}$", "$\\dfrac{5}{6}$", "$\\dfrac{1}{6}$", "$\\dfrac{2}{6}$"]'::jsonb, null, '2026-12-07'
  where not exists (select 1 from public.problems where de_bai = 'Kết quả của phép tính $\dfrac{1}{2} + \dfrac{1}{3}$ là' and khoi_lop = 6)
  returning id
)
insert into public.problem_answers (problem_id, dap_an, loi_giai_mau)
select id, 'B', '$\dfrac{1}{2} + \dfrac{1}{3} = \dfrac{3}{6} + \dfrac{2}{6} = \dfrac{5}{6}$.' from p;

-- Câu 3: Lớp 6 · Số nguyên · DS
with p as (
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  select 6, 'Số nguyên', 2, 'Xét tính đúng sai của các khẳng định sau:', 'dung_sai', '["$-5 < -3$", "$(-4) \\cdot (-5) = -20$", "$|-7| = 7$", "$-8 + 3 = -11$"]'::jsonb, null, '2026-12-08'
  where not exists (select 1 from public.problems where de_bai = 'Xét tính đúng sai của các khẳng định sau:' and khoi_lop = 6)
  returning id
)
insert into public.problem_answers (problem_id, dap_an, loi_giai_mau)
select id, 'DSDS', 'a) Đúng. b) Tích hai số âm là số dương: $(-4) \cdot (-5) = 20$. c) Đúng. d) $-8 + 3 = -5$.' from p;

-- Câu 4: Lớp 6 · Dấu hiệu chia hết · DS
with p as (
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  select 6, 'Dấu hiệu chia hết', 1, 'Xét tính đúng sai của khẳng định sau:', 'dung_sai', '["Số $2025$ chia hết cho $9$."]'::jsonb, null, '2026-12-09'
  where not exists (select 1 from public.problems where de_bai = 'Xét tính đúng sai của khẳng định sau:' and khoi_lop = 6)
  returning id
)
insert into public.problem_answers (problem_id, dap_an, loi_giai_mau)
select id, 'D', 'Tổng các chữ số $2 + 0 + 2 + 5 = 9$ chia hết cho $9$ nên $2025$ chia hết cho $9$.' from p;

-- Câu 5: Lớp 6 · Chu vi và diện tích · TLN
with p as (
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  select 6, 'Chu vi và diện tích', 1, 'Một mảnh vườn hình chữ nhật có chiều dài $12$ m, chiều rộng $8$ m. Tính diện tích mảnh vườn (đơn vị $\text{m}^2$).', 'tra_loi_ngan', null, 'hinhchunhat ABCD AB=12m BC=8m', '2026-12-10'
  where not exists (select 1 from public.problems where de_bai = 'Một mảnh vườn hình chữ nhật có chiều dài $12$ m, chiều rộng $8$ m. Tính diện tích mảnh vườn (đơn vị $\text{m}^2$).' and khoi_lop = 6)
  returning id
)
insert into public.problem_answers (problem_id, dap_an, loi_giai_mau)
select id, '96', 'Diện tích: $12 \cdot 8 = 96$ ($\text{m}^2$).' from p;

-- Câu 6: Lớp 6 · Tỉ số phần trăm · TLN
with p as (
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  select 6, 'Tỉ số phần trăm', 2, 'Một lớp có $40$ học sinh, trong đó $15\%$ là học sinh giỏi. Lớp có bao nhiêu học sinh giỏi?', 'tra_loi_ngan', null, null, '2026-12-11'
  where not exists (select 1 from public.problems where de_bai = 'Một lớp có $40$ học sinh, trong đó $15\%$ là học sinh giỏi. Lớp có bao nhiêu học sinh giỏi?' and khoi_lop = 6)
  returning id
)
insert into public.problem_answers (problem_id, dap_an, loi_giai_mau)
select id, '6', 'Số học sinh giỏi: $40 \cdot 15\% = 40 \cdot \dfrac{15}{100} = 6$.' from p;

-- Câu 7: Lớp 7 · Số thực · TN
with p as (
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  select 7, 'Số thực', 1, 'Số nào sau đây là số vô tỉ?', 'trac_nghiem', '["$\\sqrt{9}$", "$\\dfrac{3}{4}$", "$\\sqrt{2}$", "$-0{,}5$"]'::jsonb, null, '2026-12-12'
  where not exists (select 1 from public.problems where de_bai = 'Số nào sau đây là số vô tỉ?' and khoi_lop = 7)
  returning id
)
insert into public.problem_answers (problem_id, dap_an, loi_giai_mau)
select id, 'C', '$\sqrt{9} = 3$; $\dfrac{3}{4}$ và $-0{,}5$ là số hữu tỉ. $\sqrt{2}$ là số thập phân vô hạn không tuần hoàn nên là số vô tỉ.' from p;

-- Câu 8: Lớp 7 · Tổng ba góc trong tam giác · TN
with p as (
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  select 7, 'Tổng ba góc trong tam giác', 1, 'Tam giác $ABC$ có $\widehat{A} = 70^\circ$, $\widehat{B} = 50^\circ$. Số đo $\widehat{C}$ là', 'trac_nghiem', '["$50^\\circ$", "$60^\\circ$", "$70^\\circ$", "$120^\\circ$"]'::jsonb, 'tamgiac ABC AB=5 A=70 B=50', '2026-12-13'
  where not exists (select 1 from public.problems where de_bai = 'Tam giác $ABC$ có $\widehat{A} = 70^\circ$, $\widehat{B} = 50^\circ$. Số đo $\widehat{C}$ là' and khoi_lop = 7)
  returning id
)
insert into public.problem_answers (problem_id, dap_an, loi_giai_mau)
select id, 'B', '$\widehat{C} = 180^\circ - 70^\circ - 50^\circ = 60^\circ$.' from p;

-- Câu 9: Lớp 7 · Đại lượng tỉ lệ thuận · DS
with p as (
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  select 7, 'Đại lượng tỉ lệ thuận', 2, 'Cho biết $y$ tỉ lệ thuận với $x$ và khi $x = 2$ thì $y = 6$. Xét tính đúng sai:', 'dung_sai', '["Hệ số tỉ lệ của $y$ đối với $x$ là $3$.", "Khi $x = 5$ thì $y = 15$.", "Khi $y = 12$ thì $x = 3$.", "$x$ tỉ lệ thuận với $y$ theo hệ số tỉ lệ $3$."]'::jsonb, null, '2026-12-14'
  where not exists (select 1 from public.problems where de_bai = 'Cho biết $y$ tỉ lệ thuận với $x$ và khi $x = 2$ thì $y = 6$. Xét tính đúng sai:' and khoi_lop = 7)
  returning id
)
insert into public.problem_answers (problem_id, dap_an, loi_giai_mau)
select id, 'DDSS', '$y = 3x$. a) Đúng. b) $y = 3 \cdot 5 = 15$. c) $x = 12 : 3 = 4$. d) $x = \dfrac{1}{3}y$ nên hệ số là $\dfrac{1}{3}$.' from p;

-- Câu 10: Lớp 7 · Đa thức một biến · DS
with p as (
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  select 7, 'Đa thức một biến', 1, 'Xét tính đúng sai của khẳng định sau:', 'dung_sai', '["Đa thức $P(x) = x^2 - 4$ có nghiệm $x = 2$."]'::jsonb, null, '2026-12-15'
  where not exists (select 1 from public.problems where de_bai = 'Xét tính đúng sai của khẳng định sau:' and khoi_lop = 7)
  returning id
)
insert into public.problem_answers (problem_id, dap_an, loi_giai_mau)
select id, 'D', '$P(2) = 2^2 - 4 = 0$ nên $x = 2$ là nghiệm của $P(x)$.' from p;

-- Câu 11: Lớp 7 · Biểu thức đại số · TLN
with p as (
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  select 7, 'Biểu thức đại số', 1, 'Tính giá trị của biểu thức $A = 2x^2 - 3x + 1$ tại $x = -1$.', 'tra_loi_ngan', null, null, '2026-12-16'
  where not exists (select 1 from public.problems where de_bai = 'Tính giá trị của biểu thức $A = 2x^2 - 3x + 1$ tại $x = -1$.' and khoi_lop = 7)
  returning id
)
insert into public.problem_answers (problem_id, dap_an, loi_giai_mau)
select id, '6', '$A = 2 \cdot (-1)^2 - 3 \cdot (-1) + 1 = 2 + 3 + 1 = 6$.' from p;

-- Câu 12: Lớp 7 · Tỉ lệ thức · TLN
with p as (
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  select 7, 'Tỉ lệ thức', 2, 'Tìm $x$, biết $\dfrac{x}{4} = \dfrac{15}{6}$.', 'tra_loi_ngan', null, null, '2026-12-17'
  where not exists (select 1 from public.problems where de_bai = 'Tìm $x$, biết $\dfrac{x}{4} = \dfrac{15}{6}$.' and khoi_lop = 7)
  returning id
)
insert into public.problem_answers (problem_id, dap_an, loi_giai_mau)
select id, '10', '$x = \dfrac{4 \cdot 15}{6} = \dfrac{60}{6} = 10$.' from p;

-- Câu 13: Lớp 8 · Hằng đẳng thức · TN
with p as (
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  select 8, 'Hằng đẳng thức', 1, 'Khai triển $(x - 3)^2$ ta được', 'trac_nghiem', '["$x^2 - 9$", "$x^2 - 6x + 9$", "$x^2 + 6x + 9$", "$x^2 - 3x + 9$"]'::jsonb, null, '2026-12-18'
  where not exists (select 1 from public.problems where de_bai = 'Khai triển $(x - 3)^2$ ta được' and khoi_lop = 8)
  returning id
)
insert into public.problem_answers (problem_id, dap_an, loi_giai_mau)
select id, 'B', '$(x - 3)^2 = x^2 - 2 \cdot x \cdot 3 + 3^2 = x^2 - 6x + 9$.' from p;

-- Câu 14: Lớp 8 · Định lí Pythagore · TN
with p as (
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  select 8, 'Định lí Pythagore', 1, 'Tam giác $ABC$ vuông tại $A$ có $AB = 5$ cm, $AC = 12$ cm. Độ dài cạnh $BC$ là', 'trac_nghiem', '["$13$ cm", "$17$ cm", "$7$ cm", "$\\sqrt{119}$ cm"]'::jsonb, 'tamgiac ABC vuong A AB=5cm AC=12cm', '2026-12-19'
  where not exists (select 1 from public.problems where de_bai = 'Tam giác $ABC$ vuông tại $A$ có $AB = 5$ cm, $AC = 12$ cm. Độ dài cạnh $BC$ là' and khoi_lop = 8)
  returning id
)
insert into public.problem_answers (problem_id, dap_an, loi_giai_mau)
select id, 'A', '$BC^2 = AB^2 + AC^2 = 25 + 144 = 169$ nên $BC = 13$ cm.' from p;

-- Câu 15: Lớp 8 · Hàm số bậc nhất · DS
with p as (
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  select 8, 'Hàm số bậc nhất', 2, 'Cho hàm số $y = 2x - 1$. Xét tính đúng sai:', 'dung_sai', '["Đồ thị hàm số đi qua điểm $(1; 1)$.", "Hệ số góc của đường thẳng là $-1$.", "Đồ thị cắt trục tung tại điểm $(0; -1)$.", "Đồ thị song song với đường thẳng $y = 2x + 3$."]'::jsonb, 'truc luoi
dothi y = 2x - 1 tu -1 den 3', '2026-12-20'
  where not exists (select 1 from public.problems where de_bai = 'Cho hàm số $y = 2x - 1$. Xét tính đúng sai:' and khoi_lop = 8)
  returning id
)
insert into public.problem_answers (problem_id, dap_an, loi_giai_mau)
select id, 'DSDD', 'a) $2 \cdot 1 - 1 = 1$. b) Hệ số góc là $2$. c) $x = 0$ thì $y = -1$. d) Cùng hệ số góc $2$, khác tung độ gốc nên song song.' from p;

-- Câu 16: Lớp 8 · Tứ giác · DS
with p as (
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  select 8, 'Tứ giác', 1, 'Xét tính đúng sai của khẳng định sau:', 'dung_sai', '["Hình bình hành có hai đường chéo bằng nhau là hình chữ nhật."]'::jsonb, null, '2026-12-21'
  where not exists (select 1 from public.problems where de_bai = 'Xét tính đúng sai của khẳng định sau:' and khoi_lop = 8)
  returning id
)
insert into public.problem_answers (problem_id, dap_an, loi_giai_mau)
select id, 'D', 'Đây là một dấu hiệu nhận biết hình chữ nhật.' from p;

-- Câu 17: Lớp 8 · Phương trình bậc nhất · TLN
with p as (
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  select 8, 'Phương trình bậc nhất', 1, 'Giải phương trình $3x - 7 = 2x + 5$. Nghiệm $x$ bằng bao nhiêu?', 'tra_loi_ngan', null, null, '2026-12-22'
  where not exists (select 1 from public.problems where de_bai = 'Giải phương trình $3x - 7 = 2x + 5$. Nghiệm $x$ bằng bao nhiêu?' and khoi_lop = 8)
  returning id
)
insert into public.problem_answers (problem_id, dap_an, loi_giai_mau)
select id, '12', '$3x - 2x = 5 + 7 \Rightarrow x = 12$.' from p;

-- Câu 18: Lớp 8 · Phân thức đại số · TLN
with p as (
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  select 8, 'Phân thức đại số', 2, 'Tính giá trị của phân thức $\dfrac{x^2 - 1}{x + 1}$ tại $x = 2{,}5$.', 'tra_loi_ngan', null, null, '2026-12-23'
  where not exists (select 1 from public.problems where de_bai = 'Tính giá trị của phân thức $\dfrac{x^2 - 1}{x + 1}$ tại $x = 2{,}5$.' and khoi_lop = 8)
  returning id
)
insert into public.problem_answers (problem_id, dap_an, loi_giai_mau)
select id, '1.5', 'Với $x \ne -1$: $\dfrac{x^2 - 1}{x + 1} = \dfrac{(x - 1)(x + 1)}{x + 1} = x - 1$. Tại $x = 2{,}5$ giá trị là $1{,}5$.' from p;

-- Câu 19: Lớp 9 · Căn bậc hai · TN
with p as (
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  select 9, 'Căn bậc hai', 1, 'Giá trị của $\sqrt{16} + \sqrt{9}$ là', 'trac_nghiem', '["$5$", "$7$", "$25$", "$12$"]'::jsonb, null, '2026-12-24'
  where not exists (select 1 from public.problems where de_bai = 'Giá trị của $\sqrt{16} + \sqrt{9}$ là' and khoi_lop = 9)
  returning id
)
insert into public.problem_answers (problem_id, dap_an, loi_giai_mau)
select id, 'B', '$\sqrt{16} + \sqrt{9} = 4 + 3 = 7$.' from p;

-- Câu 20: Lớp 9 · Định lí Viète · TN
with p as (
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  select 9, 'Định lí Viète', 1, 'Phương trình $x^2 - 5x + 4 = 0$ có hai nghiệm $x_1, x_2$. Tổng $x_1 + x_2$ bằng', 'trac_nghiem', '["$-5$", "$4$", "$5$", "$-4$"]'::jsonb, null, '2026-12-25'
  where not exists (select 1 from public.problems where de_bai = 'Phương trình $x^2 - 5x + 4 = 0$ có hai nghiệm $x_1, x_2$. Tổng $x_1 + x_2$ bằng' and khoi_lop = 9)
  returning id
)
insert into public.problem_answers (problem_id, dap_an, loi_giai_mau)
select id, 'C', 'Theo định lí Viète: $x_1 + x_2 = -\dfrac{b}{a} = 5$.' from p;

-- Câu 21: Lớp 9 · Tỉ số lượng giác · DS
with p as (
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  select 9, 'Tỉ số lượng giác', 2, 'Cho tam giác $ABC$ vuông tại $A$ có $AB = 3$, $AC = 4$. Xét tính đúng sai:', 'dung_sai', '["$BC = 5$", "$\\sin B = \\dfrac{3}{5}$", "$\\tan C = \\dfrac{3}{4}$", "$\\cos B = \\dfrac{4}{5}$"]'::jsonb, 'tamgiac ABC vuong A AB=3 AC=4', '2026-12-26'
  where not exists (select 1 from public.problems where de_bai = 'Cho tam giác $ABC$ vuông tại $A$ có $AB = 3$, $AC = 4$. Xét tính đúng sai:' and khoi_lop = 9)
  returning id
)
insert into public.problem_answers (problem_id, dap_an, loi_giai_mau)
select id, 'DSDS', '$BC = \sqrt{9 + 16} = 5$. $\sin B = \dfrac{AC}{BC} = \dfrac{4}{5}$; $\tan C = \dfrac{AB}{AC} = \dfrac{3}{4}$; $\cos B = \dfrac{AB}{BC} = \dfrac{3}{5}$.' from p;

-- Câu 22: Lớp 9 · Góc nội tiếp · DS
with p as (
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  select 9, 'Góc nội tiếp', 1, 'Xét tính đúng sai của khẳng định sau:', 'dung_sai', '["Góc nội tiếp chắn nửa đường tròn là góc vuông."]'::jsonb, 'diem A(-2.5;0)
diem B(2.5;0)
duongtron duongkinh AB O
diem C(1.5;2)
doan AB AC BC
gocvuong ACB', '2026-12-27'
  where not exists (select 1 from public.problems where de_bai = 'Xét tính đúng sai của khẳng định sau:' and khoi_lop = 9)
  returning id
)
insert into public.problem_answers (problem_id, dap_an, loi_giai_mau)
select id, 'D', 'Góc nội tiếp chắn nửa đường tròn có số đo bằng nửa số đo cung $180^\circ$, tức là $90^\circ$.' from p;

-- Câu 23: Lớp 9 · Hệ phương trình · TLN
with p as (
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  select 9, 'Hệ phương trình', 2, 'Giải hệ phương trình $\begin{cases} x + y = 7 \\ x - y = 3 \end{cases}$ rồi tính giá trị của $x \cdot y$.', 'tra_loi_ngan', null, null, '2026-12-28'
  where not exists (select 1 from public.problems where de_bai = 'Giải hệ phương trình $\begin{cases} x + y = 7 \\ x - y = 3 \end{cases}$ rồi tính giá trị của $x \cdot y$.' and khoi_lop = 9)
  returning id
)
insert into public.problem_answers (problem_id, dap_an, loi_giai_mau)
select id, '10', 'Cộng hai phương trình: $2x = 10 \Rightarrow x = 5$, $y = 2$. Vậy $x \cdot y = 10$.' from p;

-- Câu 24: Lớp 9 · Phương trình bậc hai · TLN
with p as (
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  select 9, 'Phương trình bậc hai', 2, 'Tìm nghiệm dương của phương trình $x^2 + 2x - 15 = 0$.', 'tra_loi_ngan', null, null, '2026-12-29'
  where not exists (select 1 from public.problems where de_bai = 'Tìm nghiệm dương của phương trình $x^2 + 2x - 15 = 0$.' and khoi_lop = 9)
  returning id
)
insert into public.problem_answers (problem_id, dap_an, loi_giai_mau)
select id, '3', '$x^2 + 2x - 15 = (x - 3)(x + 5) = 0$ nên $x = 3$ hoặc $x = -5$. Nghiệm dương là $x = 3$.' from p;

-- Xem lại các câu vừa thêm
select p.id, p.ngay_dang, p.khoi_lop, p.loai, p.chu_de, a.dap_an
from public.problems p join public.problem_answers a on a.problem_id = p.id
where p.loai <> 'tu_luan' order by p.ngay_dang;
