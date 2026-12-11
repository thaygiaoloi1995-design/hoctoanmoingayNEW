-- =====================================================================
-- HỌC TOÁN MỖI NGÀY · 10 đề ôn tập cuối kì I – Toán 9 (năm học 2026 – 2027)
-- Mỗi đề: 12 câu tự luận (Câu I – V tách theo từng ý), tổng 10 điểm, 90 phút.
-- File này CÓ ĐÁP ÁN: chỉ dán vào Supabase > SQL Editor > Run, KHÔNG đưa lên GitHub.
-- Trước khi chạy: đưa 10 ảnh cki-9-*.png vào thư mục hinh-de trên GitHub.
-- Chạy lại không bị trùng đề (đề đã có cùng tên sẽ được bỏ qua).
-- =====================================================================

do $kiem_tra$ begin
  if not exists (select 1 from information_schema.columns where table_schema = 'public' and table_name = 'de_thi' and column_name = 'danh_muc') then
    raise exception 'Chưa chạy file 10-danh-muc-de-thi.sql';
  end if;
end $kiem_tra$;

-- ---------------------------------------------------------------------
-- Đề ôn tập cuối kì I – Toán 9 – Đề 01
-- ---------------------------------------------------------------------
do $de$
declare de_id bigint; p_id bigint;
begin
  if exists (select 1 from public.de_thi where ten = 'Đề ôn tập cuối kì I – Toán 9 – Đề 01') then
    raise notice 'Bỏ qua (đã có): %', 'Đề ôn tập cuối kì I – Toán 9 – Đề 01';
    return;
  end if;
  insert into public.de_thi (ten, mo_ta, khoi_lop, thoi_gian_phut, danh_muc)
  values ('Đề ôn tập cuối kì I – Toán 9 – Đề 01', '12 ý tự luận (Câu I – V): rút gọn biểu thức, phương trình – hệ phương trình, hệ thức lượng, đường tròn, bài toán thực tế. Điểm mỗi ý theo hướng dẫn chấm.', 9, 90, 'cuoi_ki_1') returning id into de_id;

  -- 1. Câu I.1 (0.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (9, 'Ôn tập cuối kì I', 1, 'Câu I. Cho hai biểu thức $A = \frac{\sqrt{x} + 3}{\sqrt{x} - 1}$ và $B = \frac{1}{\sqrt{x} + 1} + \frac{\sqrt{x} + 3}{x - 1}$ với $x \geq 0,\ x \neq 1$.
1) Tính giá trị của biểu thức $A$ khi $x = 16$.', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$A = \frac{7}{3}$ khi $x = 16$.', 'Với $x = 16$ (thỏa mãn điều kiện) ta có $\sqrt{x} = 4$. (0,25 đ)
$A = \frac{4 + 3}{4 - 1} = \frac{7}{3}$. Vậy $A = \frac{7}{3}$ khi $x = 16$. (0,25 đ)');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 1, 0.5);

  -- 2. Câu I.2 (1.0 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (9, 'Ôn tập cuối kì I', 2, 'Câu I. Cho hai biểu thức $A = \frac{\sqrt{x} + 3}{\sqrt{x} - 1}$ và $B = \frac{1}{\sqrt{x} + 1} + \frac{\sqrt{x} + 3}{x - 1}$ với $x \geq 0,\ x \neq 1$.
2) Chứng minh $B = \frac{2}{\sqrt{x} - 1}$.', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$B = \frac{2}{\sqrt{x} - 1}$ (điều phải chứng minh).', 'Với $x \geq 0,\ x \neq 1$: $x - 1 = \left( \sqrt{x} - 1 \right)\left( \sqrt{x} + 1 \right)$. (0,25 đ)
$B = \frac{\sqrt{x} - 1 + \sqrt{x} + 3}{\left( \sqrt{x} - 1 \right)\left( \sqrt{x} + 1 \right)}$ (0,25 đ)
$B = \frac{2\sqrt{x} + 2}{\left( \sqrt{x} - 1 \right)\left( \sqrt{x} + 1 \right)} = \frac{2\left( \sqrt{x} + 1 \right)}{\left( \sqrt{x} - 1 \right)\left( \sqrt{x} + 1 \right)}$ (0,25 đ)
$B = \frac{2}{\sqrt{x} - 1}$ (điều phải chứng minh). (0,25 đ)');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 2, 1.0);

  -- 3. Câu I.3 (0.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (9, 'Ôn tập cuối kì I', 3, 'Câu I. Cho hai biểu thức $A = \frac{\sqrt{x} + 3}{\sqrt{x} - 1}$ và $B = \frac{1}{\sqrt{x} + 1} + \frac{\sqrt{x} + 3}{x - 1}$ với $x \geq 0,\ x \neq 1$.
3) Tìm tất cả các giá trị của $x$ để $A < B$.', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Vì $\sqrt{x} + 1 > 0$ nên $A < B \Leftrightarrow \sqrt{x} - 1 < 0 \Leftrightarrow x < 1$. Kết hợp điều kiện: $0 \leq x < 1$.', '$A - B = \frac{\sqrt{x} + 3 - 2}{\sqrt{x} - 1} = \frac{\sqrt{x} + 1}{\sqrt{x} - 1}$. (0,25 đ)
Vì $\sqrt{x} + 1 > 0$ nên $A < B \Leftrightarrow \sqrt{x} - 1 < 0 \Leftrightarrow x < 1$. Kết hợp điều kiện: $0 \leq x < 1$. (0,25 đ)');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 3, 0.5);

  -- 4. Câu II.1a (0.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (9, 'Ôn tập cuối kì I', 2, 'Câu II. 1a) Giải phương trình: $(2x - 1)(x + 3) = x^{2} - 9$', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'phương trình có hai nghiệm $x = - 3;\ x = - 2$.', '$(2x - 1)(x + 3) - (x - 3)(x + 3) = 0 \Leftrightarrow (x + 3)(x + 2) = 0$ (0,25 đ)
$\Leftrightarrow x = - 3$ hoặc $x = - 2$. Vậy phương trình có hai nghiệm $x = - 3;\ x = - 2$. (0,25 đ)');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 4, 0.5);

  -- 5. Câu II.1b (0.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (9, 'Ôn tập cuối kì I', 1, 'Câu II. 1b) Giải bất phương trình: $3x - \frac{x - 2}{4} > \frac{5x + 1}{2}$.', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'nghiệm của bất phương trình là $x > 0$.', '$3x - \frac{x - 2}{4} > \frac{5x + 1}{2} \Leftrightarrow 12x - (x - 2) > 2(5x + 1)$ (0,25 đ)
$\Leftrightarrow 11x + 2 > 10x + 2 \Leftrightarrow x > 0$. Vậy nghiệm của bất phương trình là $x > 0$. (0,25 đ)');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 5, 0.5);

  -- 6. Câu II.2 (1.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (9, 'Ôn tập cuối kì I', 2, 'Câu II. 2) Giải bài toán sau bằng cách lập hệ phương trình:
Một đoàn gồm $40$ người (học sinh và giáo viên) đi tham quan Hoàng thành Thăng Long. Giá vé dành cho học sinh là $15\, 000$ đồng/vé, giá vé dành cho giáo viên là $30\, 000$ đồng/vé. Tổng số tiền mua vé của cả đoàn là $690\, 000$ đồng. Hỏi đoàn có bao nhiêu học sinh, bao nhiêu giáo viên?', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'đoàn có $34$ học sinh và $6$ giáo viên.', 'Gọi số học sinh và số giáo viên của đoàn lần lượt là $x$ và $y$ (người; $x,y \in \mathbb{N}^{*}$; $x,y < 40$). (0,25 đ)
Đoàn có $40$ người nên $x + y = 40\quad(1)$. (0,25 đ)
Tổng tiền vé là $690\, 000$ đồng nên $15x + 30y = 690$ (nghìn đồng) $\quad(2)$. (0,25 đ)
Từ (1), (2) ta có hệ $\left\{ \begin{matrix} x + y = 40 \\ 15x + 30y = 690 \end{matrix} \right.$. Từ (1): $x = 40 - y$, thế vào (2): $600 - 15y + 30y = 690 \Leftrightarrow y = 6$. (0,25 đ)
Suy ra $x = 34$. Đối chiếu điều kiện: thỏa mãn. (0,25 đ)
Vậy đoàn có $34$ học sinh và $6$ giáo viên. (0,25 đ)');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 6, 1.5);

  -- 7. Câu III.1 (0.75 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (9, 'Ôn tập cuối kì I', 2, 'Câu III. Vào một buổi sáng, bóng của cột cờ trên sân trường in trên mặt đất dài $9\ \text{m}$, khi đó tia nắng mặt trời tạo với mặt đất một góc $50^{\circ}$ (Hình 1).
1) Tính chiều cao $h$ của cột cờ (làm tròn kết quả đến hàng phần mười của mét).', 'tu_luan', null, 'anh hinh-de/cki-9-01-cau3.png', null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'cột cờ cao khoảng $10{,}7\ \text{m}$.', 'Gọi chân cột cờ là $A$, đỉnh cột cờ là $C$, đỉnh bóng là $B$. $\Delta ABC$ vuông tại $A$, $AB = 9\ \text{m}$, $\widehat{ABC} = 50^{\circ}$. (0,25 đ)
$h = AC = AB \cdot \tan 50^{\circ} = 9\tan 50^{\circ}$ (0,25 đ)
$\approx 10{,}7\ \left( \text{m} \right)$. Vậy cột cờ cao khoảng $10{,}7\ \text{m}$. (0,25 đ)');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 7, 0.75);

  -- 8. Câu III.2 (0.75 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (9, 'Ôn tập cuối kì I', 2, 'Câu III. Vào một buổi sáng, bóng của cột cờ trên sân trường in trên mặt đất dài $9\ \text{m}$, khi đó tia nắng mặt trời tạo với mặt đất một góc $50^{\circ}$ (Hình 1).
2) Vào buổi chiều, tia nắng tạo với mặt đất một góc $35^{\circ}$. Bạn Nam cao $1{,}6\ \text{m}$ đứng trên đường thẳng chứa bóng cột cờ, quay lưng về phía cột cờ. Hỏi Nam phải đứng cách chân cột cờ bao nhiêu mét để đỉnh bóng của Nam trùng với đỉnh bóng của cột cờ (làm tròn kết quả đến hàng phần mười)?', 'tu_luan', null, 'anh hinh-de/cki-9-01-cau3.png', null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Nam phải đứng cách chân cột cờ khoảng $15{,}32 - 2{,}29 \approx 13{,}0\ \left( \text{m} \right)$.', 'Buổi chiều, bóng cột cờ dài $AB^{\prime} = \frac{AC}{\tan 35^{\circ}} = \frac{9\tan 50^{\circ}}{\tan 35^{\circ}} \approx 15{,}32\ \left( \text{m} \right)$. (0,25 đ)
Bóng của Nam dài $\frac{1{,}6}{\tan 35^{\circ}} \approx 2{,}29\ \left( \text{m} \right)$ (hai tia nắng song song nên cùng tạo với mặt đất góc $35^{\circ}$). (0,25 đ)
Nam phải đứng cách chân cột cờ khoảng $15{,}32 - 2{,}29 \approx 13{,}0\ \left( \text{m} \right)$. (0,25 đ)');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 8, 0.75);

  -- 9. Câu IV.1 (1.0 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (9, 'Ôn tập cuối kì I', 2, 'Câu IV. Cho nửa đường tròn $(O;R)$ đường kính $AB$. Kẻ các tiếp tuyến $Ax,\ By$ với nửa đường tròn ($Ax,\ By$ và nửa đường tròn cùng thuộc một nửa mặt phẳng bờ $AB$). Lấy điểm $M$ trên nửa đường tròn ($M$ khác $A$ và $B$). Tiếp tuyến tại $M$ của nửa đường tròn cắt $Ax,\ By$ lần lượt tại $C$ và $D$.
1) Chứng minh bốn điểm $A,\ C,\ M,\ O$ cùng thuộc một đường tròn.', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Chứng minh được: bốn điểm $A,\ C,\ M,\ O$ cùng thuộc một đường tròn', 'Vẽ hình đúng đến ý 1. (0,25 đ)
$Ax$ là tiếp tuyến tại $A$ nên $\widehat{CAO} = 90^{\circ}$; $CD$ là tiếp tuyến tại $M$ nên $\widehat{CMO} = 90^{\circ}$. (0,25 đ)
Gọi $I$ là trung điểm của $OC$. $\Delta CAO$ vuông tại $A$ nên $IA = IC = IO = \frac{OC}{2}$. (0,25 đ)
$\Delta CMO$ vuông tại $M$ nên $IM = IC = IO = \frac{OC}{2}$. Vậy $A,\ C,\ M,\ O$ cùng thuộc đường tròn $\left( I;\frac{OC}{2} \right)$. (0,25 đ)');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 9, 1.0);

  -- 10. Câu IV.2 (1.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (9, 'Ôn tập cuối kì I', 2, 'Câu IV. Cho nửa đường tròn $(O;R)$ đường kính $AB$. Kẻ các tiếp tuyến $Ax,\ By$ với nửa đường tròn ($Ax,\ By$ và nửa đường tròn cùng thuộc một nửa mặt phẳng bờ $AB$). Lấy điểm $M$ trên nửa đường tròn ($M$ khác $A$ và $B$). Tiếp tuyến tại $M$ của nửa đường tròn cắt $Ax,\ By$ lần lượt tại $C$ và $D$.
2) Chứng minh $CD = AC + BD$ và $\widehat{COD} = 90^{\circ}$. Từ đó chứng minh $AC \cdot BD = R^{2}$.', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Chứng minh được: $CD = AC + BD$ và $\widehat{COD} = 90^{\circ}$. Từ đó chứng minh $AC \cdot BD = R^{2}$', 'Theo tính chất hai tiếp tuyến cắt nhau: $CA = CM$, $DB = DM$. (0,25 đ)
Do đó $CD = CM + MD = AC + BD$. (0,25 đ)
$OC$ là tia phân giác của $\widehat{AOM}$, $OD$ là tia phân giác của $\widehat{BOM}$. (0,25 đ)
Mà $\widehat{AOM} + \widehat{BOM} = 180^{\circ}$ nên $\widehat{COD} = \frac{180^{\circ}}{2} = 90^{\circ}$. (0,25 đ)
$\Delta COD$ vuông tại $O$ có $OM\bot CD$ nên $OM^{2} = MC \cdot MD$ (hệ thức lượng). (0,25 đ)
Mà $OM = R$, $MC = AC$, $MD = BD$ nên $AC \cdot BD = R^{2}$. (0,25 đ)');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 10, 1.5);

  -- 11. Câu IV.3 (1.0 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (9, 'Ôn tập cuối kì I', 3, 'Câu IV. Cho nửa đường tròn $(O;R)$ đường kính $AB$. Kẻ các tiếp tuyến $Ax,\ By$ với nửa đường tròn ($Ax,\ By$ và nửa đường tròn cùng thuộc một nửa mặt phẳng bờ $AB$). Lấy điểm $M$ trên nửa đường tròn ($M$ khác $A$ và $B$). Tiếp tuyến tại $M$ của nửa đường tròn cắt $Ax,\ By$ lần lượt tại $C$ và $D$.
3) Gọi $N$ là giao điểm của $AD$ và $BC$. Chứng minh $MN\bot AB$.', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Chứng minh được: $MN\bot AB$', '$AC\bot AB$, $BD\bot AB$ nên $AC \parallel BD$. (0,25 đ)
Do $AC \parallel BD$ nên $\Delta NAC \backsim \Delta NDB$, suy ra $\frac{NC}{NB} = \frac{AC}{BD}$. (0,25 đ)
Mà $AC = MC$, $BD = MD$ nên $\frac{NC}{NB} = \frac{MC}{MD}$. (0,25 đ)
Trong $\Delta CBD$, theo định lí Thalès đảo: $MN \parallel BD$. Mà $BD\bot AB$ nên $MN\bot AB$. (0,25 đ)');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 11, 1.0);

  -- 12. Câu V (0.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (9, 'Ôn tập cuối kì I', 3, 'Câu V. (Homestay mùa du lịch) Một homestay ở Ba Vì có $30$ phòng. Nếu giá thuê là $550$ nghìn đồng/phòng/đêm thì homestay kín phòng. Khảo sát cho thấy: cứ tăng giá thuê thêm $20$ nghìn đồng thì có thêm $1$ phòng bị bỏ trống (giá thuê chỉ thay đổi theo từng mức $20$ nghìn đồng). Mỗi phòng có khách, chủ homestay phải chi $50$ nghìn đồng/đêm cho dọn dẹp, điện nước. Hỏi chủ homestay nên đặt giá thuê bao nhiêu để lợi nhuận mỗi đêm là lớn nhất? Biết rằng nếu có nhiều mức giá cho cùng lợi nhuận lớn nhất thì chủ homestay chọn mức giá phục vụ được nhiều khách hơn.', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'nên đặt giá $590$ nghìn đồng/phòng/đêm, lợi nhuận lớn nhất là $15{,}12$ triệu đồng/đêm.', 'Gọi $x$ là số lần tăng giá ($x \in \mathbb{N},\ x \leq 30$). Khi đó giá thuê là $550 + 20x$ (nghìn đồng), số phòng có khách là $30 - x$.
Lợi nhuận mỗi đêm: $L = (30 - x)(550 + 20x - 50) = (30 - x)(500 + 20x) = 15\, 120 - 20(x - 2)(x - 3)$ (nghìn đồng). (0,25 đ)
Vì $x \in \mathbb{N}$ và giữa $2$ và $3$ không có số nguyên nào nên $(x - 2)(x - 3) \geq 0$, suy ra $L \leq 15\, 120$; dấu “=” khi $x = 2$ hoặc $x = 3$.
Với $x = 2$ có $28$ phòng có khách, với $x = 3$ có $27$ phòng có khách; chọn $x = 2$. Vậy nên đặt giá $590$ nghìn đồng/phòng/đêm, lợi nhuận lớn nhất là $15{,}12$ triệu đồng/đêm. (0,25 đ)');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 12, 0.5);

end $de$;

-- ---------------------------------------------------------------------
-- Đề ôn tập cuối kì I – Toán 9 – Đề 02
-- ---------------------------------------------------------------------
do $de$
declare de_id bigint; p_id bigint;
begin
  if exists (select 1 from public.de_thi where ten = 'Đề ôn tập cuối kì I – Toán 9 – Đề 02') then
    raise notice 'Bỏ qua (đã có): %', 'Đề ôn tập cuối kì I – Toán 9 – Đề 02';
    return;
  end if;
  insert into public.de_thi (ten, mo_ta, khoi_lop, thoi_gian_phut, danh_muc)
  values ('Đề ôn tập cuối kì I – Toán 9 – Đề 02', '12 ý tự luận (Câu I – V): rút gọn biểu thức, phương trình – hệ phương trình, hệ thức lượng, đường tròn, bài toán thực tế. Điểm mỗi ý theo hướng dẫn chấm.', 9, 90, 'cuoi_ki_1') returning id into de_id;

  -- 1. Câu I.1 (0.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (9, 'Ôn tập cuối kì I', 1, 'Câu I. Cho hai biểu thức $A = \frac{x + 9}{\sqrt{x} + 2}$ và $B = \frac{\sqrt{x}}{\sqrt{x} - 2} - \frac{4\sqrt{x}}{x - 4}$ với $x \geq 0,\ x \neq 4$.
1) Tính giá trị của biểu thức $A$ khi $x = 16$.', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$A = \frac{16 + 9}{4 + 2} = \frac{25}{6}$.', 'Với $x = 16$ (thỏa mãn điều kiện) ta có $\sqrt{x} = 4$. (0,25 đ)
$A = \frac{16 + 9}{4 + 2} = \frac{25}{6}$. (0,25 đ)');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 1, 0.5);

  -- 2. Câu I.2 (1.0 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (9, 'Ôn tập cuối kì I', 2, 'Câu I. Cho hai biểu thức $A = \frac{x + 9}{\sqrt{x} + 2}$ và $B = \frac{\sqrt{x}}{\sqrt{x} - 2} - \frac{4\sqrt{x}}{x - 4}$ với $x \geq 0,\ x \neq 4$.
2) Chứng minh $B = \frac{\sqrt{x}}{\sqrt{x} + 2}$.', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$B = \frac{\sqrt{x}}{\sqrt{x} + 2}$ (điều phải chứng minh).', '$x - 4 = \left( \sqrt{x} - 2 \right)\left( \sqrt{x} + 2 \right)$, $B = \frac{\sqrt{x}\left( \sqrt{x} + 2 \right) - 4\sqrt{x}}{\left( \sqrt{x} - 2 \right)\left( \sqrt{x} + 2 \right)}$ (0,25 đ)
$B = \frac{x - 2\sqrt{x}}{\left( \sqrt{x} - 2 \right)\left( \sqrt{x} + 2 \right)}$ (0,25 đ)
$B = \frac{\sqrt{x}\left( \sqrt{x} - 2 \right)}{\left( \sqrt{x} - 2 \right)\left( \sqrt{x} + 2 \right)}$ (0,25 đ)
$B = \frac{\sqrt{x}}{\sqrt{x} + 2}$ (điều phải chứng minh). (0,25 đ)');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 2, 1.0);

  -- 3. Câu I.3 (0.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (9, 'Ôn tập cuối kì I', 3, 'Câu I. Cho hai biểu thức $A = \frac{x + 9}{\sqrt{x} + 2}$ và $B = \frac{\sqrt{x}}{\sqrt{x} - 2} - \frac{4\sqrt{x}}{x - 4}$ với $x \geq 0,\ x \neq 4$.
3) Với $x > 0,\ x \neq 4$, đặt $P = A:B$. Tìm giá trị nhỏ nhất của $P$.', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$\min P = 6$ khi $x = 9$.', '$P = A:B = \frac{x + 9}{\sqrt{x} + 2} \cdot \frac{\sqrt{x} + 2}{\sqrt{x}} = \frac{x + 9}{\sqrt{x}} = \sqrt{x} + \frac{9}{\sqrt{x}}$. (0,25 đ)
Vì $\left( \sqrt{x} - 3 \right)^{2} \geq 0 \Rightarrow x + 9 \geq 6\sqrt{x} \Rightarrow P \geq 6$. Dấu “=” khi $x = 9$ (thỏa mãn). Vậy $\min P = 6$ khi $x = 9$. (0,25 đ)');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 3, 0.5);

  -- 4. Câu II.1a (0.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (9, 'Ôn tập cuối kì I', 2, 'Câu II. 1a) Giải phương trình: $\frac{x + 3}{x - 1} - \frac{x - 1}{x + 1} = \frac{4}{x^{2} - 1}$', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'phương trình có nghiệm $x = \frac{1}{3}$.', 'ĐKXĐ: $x \neq \pm 1$. Quy đồng, khử mẫu: $(x + 3)(x + 1) - (x - 1)^{2} = 4$ (0,25 đ)
$\Leftrightarrow 6x + 2 = 4 \Leftrightarrow x = \frac{1}{3}$ (thỏa mãn). Vậy phương trình có nghiệm $x = \frac{1}{3}$. (0,25 đ)');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 4, 0.5);

  -- 5. Câu II.1b (0.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (9, 'Ôn tập cuối kì I', 1, 'Câu II. 1b) Giải bất phương trình: $\frac{x - 2}{3} + 1 \leq \frac{2x + 1}{4}$.', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'nghiệm của bất phương trình là $x \geq \frac{1}{2}$.', '$\Leftrightarrow 4(x - 2) + 12 \leq 3(2x + 1) \Leftrightarrow 4x + 4 \leq 6x + 3$ (0,25 đ)
$\Leftrightarrow 2x \geq 1 \Leftrightarrow x \geq \frac{1}{2}$. Vậy nghiệm của bất phương trình là $x \geq \frac{1}{2}$. (0,25 đ)');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 5, 0.5);

  -- 6. Câu II.2 (1.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (9, 'Ôn tập cuối kì I', 2, 'Câu II. 2) Giải bài toán sau bằng cách lập hệ phương trình:
Một ô tô dự định đi từ $A$ đến $B$ trong một thời gian nhất định. Nếu ô tô tăng vận tốc thêm $10\ \text{km/h}$ thì đến $B$ sớm hơn dự định $30$ phút; nếu ô tô giảm vận tốc đi $10\ \text{km/h}$ thì đến $B$ muộn hơn dự định $45$ phút. Tính vận tốc dự định, thời gian dự định và độ dài quãng đường $AB$.', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'vận tốc dự định là $50\ \text{km/h}$, thời gian dự định là $3$ giờ, quãng đường $AB$ dài $150\ \text{km}$.', 'Gọi vận tốc dự định là $x$ (km/h), thời gian dự định là $y$ (giờ); điều kiện $x > 10,\ y > \frac{1}{2}$. Quãng đường $AB$ là $xy$ (km). (0,25 đ)
Tăng vận tốc: $(x + 10)\left( y - \frac{1}{2} \right) = xy \Leftrightarrow - x + 20y = 10\quad(1)$. (0,25 đ)
Giảm vận tốc: $(x - 10)\left( y + \frac{3}{4} \right) = xy \Leftrightarrow 3x - 40y = 30\quad(2)$. (0,25 đ)
Từ (1), (2) có hệ $\left\{ \begin{matrix} - x + 20y = 10 \\ 3x - 40y = 30 \end{matrix} \right.$. Nhân (1) với $2$ rồi cộng với (2): $x = 50$. (0,25 đ)
Suy ra $y = 3$ (thỏa mãn điều kiện). (0,25 đ)
Vậy vận tốc dự định là $50\ \text{km/h}$, thời gian dự định là $3$ giờ, quãng đường $AB$ dài $150\ \text{km}$. (0,25 đ)');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 6, 1.5);

  -- 7. Câu III.1 (0.75 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (9, 'Ôn tập cuối kì I', 2, 'Câu III. Bạn Hà thả diều trên cánh đồng. Khi dây diều căng thẳng và dài $50\ \text{m}$, dây diều tạo với phương nằm ngang một góc $40^{\circ}$; tay Hà cầm dây cách mặt đất $1{,}2\ \text{m}$ (Hình 1).
1) Tính độ cao của con diều so với mặt đất (làm tròn kết quả đến hàng phần mười của mét).', 'tu_luan', null, 'anh hinh-de/cki-9-02-cau3.png', null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Độ cao của diều: $DK + 1{,}2 \approx 33{,}3\ \left( \text{m} \right)$.', 'Gọi $T$ là vị trí tay cầm dây, $D$ là con diều, $K$ là hình chiếu của $D$ trên đường nằm ngang qua $T$. $\Delta TKD$ vuông tại $K$, $TD = 50\ \text{m}$, $\widehat{DTK} = 40^{\circ}$.
$DK = TD \cdot \sin 40^{\circ} = 50\sin 40^{\circ} \approx 32{,}14\ \left( \text{m} \right)$. (0,25 đ)
Độ cao của diều: $DK + 1{,}2 \approx 33{,}3\ \left( \text{m} \right)$. (0,5 đ)');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 7, 0.75);

  -- 8. Câu III.2 (0.75 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (9, 'Ôn tập cuối kì I', 2, 'Câu III. Bạn Hà thả diều trên cánh đồng. Khi dây diều căng thẳng và dài $50\ \text{m}$, dây diều tạo với phương nằm ngang một góc $40^{\circ}$; tay Hà cầm dây cách mặt đất $1{,}2\ \text{m}$ (Hình 1).
2) Gió mạnh lên, Hà thả thêm $10\ \text{m}$ dây (tay vẫn ở độ cao cũ) và lúc này dây diều tạo với phương nằm ngang góc $45^{\circ}$. Hỏi con diều đã lên cao thêm bao nhiêu mét (làm tròn kết quả đến hàng phần mười)?', 'tu_luan', null, 'anh hinh-de/cki-9-02-cau3.png', null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Diều đã lên cao thêm khoảng $43{,}63 - 33{,}34 \approx 10{,}3\ \left( \text{m} \right)$.', 'Lúc sau: $D^{\prime}K^{\prime} = 60 \cdot \sin 45^{\circ} = 30\sqrt{2} \approx 42{,}43\ \left( \text{m} \right)$. (0,25 đ)
Độ cao của diều lúc sau: $42{,}43 + 1{,}2 \approx 43{,}63\ \left( \text{m} \right)$. (0,25 đ)
Diều đã lên cao thêm khoảng $43{,}63 - 33{,}34 \approx 10{,}3\ \left( \text{m} \right)$. (0,25 đ)');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 8, 0.75);

  -- 9. Câu IV.1 (1.0 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (9, 'Ôn tập cuối kì I', 2, 'Câu IV. Cho tam giác $ABC$ nhọn ($AB < AC$), các đường cao $BE,\ CF$ cắt nhau tại $H$. Gọi $M$ là trung điểm của $BC$.
1) Chứng minh bốn điểm $B,\ C,\ E,\ F$ cùng thuộc một đường tròn.', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Chứng minh được: bốn điểm $B,\ C,\ E,\ F$ cùng thuộc một đường tròn', 'Vẽ hình đúng đến ý 1. (0,25 đ)
$BE\bot AC$, $CF\bot AB$ nên $\widehat{BEC} = \widehat{BFC} = 90^{\circ}$. (0,25 đ)
$\Delta BEC$ vuông tại $E$, $EM$ là trung tuyến nên $ME = MB = MC = \frac{BC}{2}$. (0,25 đ)
Tương tự $MF = MB = MC = \frac{BC}{2}$. Vậy $B,\ C,\ E,\ F$ cùng thuộc đường tròn $\left( M;\frac{BC}{2} \right)$. (0,25 đ)');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 9, 1.0);

  -- 10. Câu IV.2 (1.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (9, 'Ôn tập cuối kì I', 2, 'Câu IV. Cho tam giác $ABC$ nhọn ($AB < AC$), các đường cao $BE,\ CF$ cắt nhau tại $H$. Gọi $M$ là trung điểm của $BC$.
2) Chứng minh $AE \cdot AC = AF \cdot AB$ và $\Delta AEF \backsim \Delta ABC$. Biết $\widehat{BAC} = 60^{\circ}$ và $BC = 6\ \text{cm}$, tính độ dài đoạn thẳng $EF$.', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Do $\Delta AEF \backsim \Delta ABC$ nên $\frac{EF}{BC} = \frac{AE}{AB} = \frac{1}{2} \Rightarrow EF = 3\ \text{cm}$.', 'Xét $\Delta AEB$ và $\Delta AFC$: $\widehat{A}$ chung, $\widehat{AEB} = \widehat{AFC} = 90^{\circ}$ nên $\Delta AEB \backsim \Delta AFC$ (g.g). (0,25 đ)
Suy ra $\frac{AE}{AF} = \frac{AB}{AC}$, hay $AE \cdot AC = AF \cdot AB$. (0,25 đ)
Từ đó $\frac{AE}{AB} = \frac{AF}{AC}$; lại có $\widehat{A}$ chung nên $\Delta AEF \backsim \Delta ABC$ (c.g.c). (0,5 đ)
$\Delta AEB$ vuông tại $E$: $\frac{AE}{AB} = \cos 60^{\circ} = \frac{1}{2}$. (0,25 đ)
Do $\Delta AEF \backsim \Delta ABC$ nên $\frac{EF}{BC} = \frac{AE}{AB} = \frac{1}{2} \Rightarrow EF = 3\ \text{cm}$. (0,25 đ)');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 10, 1.5);

  -- 11. Câu IV.3 (1.0 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (9, 'Ôn tập cuối kì I', 3, 'Câu IV. Cho tam giác $ABC$ nhọn ($AB < AC$), các đường cao $BE,\ CF$ cắt nhau tại $H$. Gọi $M$ là trung điểm của $BC$.
3) Gọi $I$ là trung điểm của $AH$. Chứng minh $MI\bot EF$.', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Chứng minh được: $MI\bot EF$', '$\widehat{AEH} = \widehat{AFH} = 90^{\circ}$ nên $E,\ F$ thuộc đường tròn đường kính $AH$, tâm $I$; suy ra $IE = IF$. (0,25 đ)
Theo ý 1: $ME = MF = \frac{BC}{2}$. (0,25 đ)
Do đó $I$ và $M$ cùng thuộc đường trung trực của đoạn thẳng $EF$. (0,25 đ)
Vậy $MI$ là đường trung trực của $EF$, suy ra $MI\bot EF$. (0,25 đ)');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 11, 1.0);

  -- 12. Câu V (0.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (9, 'Ôn tập cuối kì I', 3, 'Câu V. (Tour du lịch Sa Pa) Một công ty du lịch tổ chức tour Hà Nội – Sa Pa. Nếu đoàn có $40$ khách thì giá vé là $6$ triệu đồng/người. Để khuyến khích đi đông, cứ thêm $1$ khách (ngoài $40$ khách) thì giá vé của mỗi khách trong đoàn giảm $80$ nghìn đồng. Xe của công ty chở được tối đa $50$ khách. Hỏi đoàn có bao nhiêu khách thì doanh thu của công ty từ tour này là lớn nhất? Tính doanh thu lớn nhất đó.', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'đoàn có $50$ khách thì doanh thu lớn nhất là $260$ triệu đồng. (Lưu ý: nếu học sinh bỏ qua giới hạn $50$ chỗ và kết luận $57$ hoặc $58$ khách thì không cho điểm phần này.)', 'Gọi số khách thêm là $x$ ($x \in \mathbb{N},\ 0 \leq x \leq 10$). Doanh thu: $T = (40 + x)(6000 - 80x) = 264\, 480 - 80(x - 17)(x - 18)$ (nghìn đồng). (0,25 đ)
Với $0 \leq x \leq 10$: $17 - x \geq 7$ và $18 - x \geq 8$ nên $(x - 17)(x - 18) = (17 - x)(18 - x) \geq 56$, suy ra $T \leq 264\, 480 - 80 \cdot 56 = 260\, 000$. Dấu “=” khi $x = 10$. Vậy đoàn có $50$ khách thì doanh thu lớn nhất là $260$ triệu đồng. (Lưu ý: nếu học sinh bỏ qua giới hạn $50$ chỗ và kết luận $57$ hoặc $58$ khách thì không cho điểm phần này.) (0,25 đ)');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 12, 0.5);

end $de$;

-- ---------------------------------------------------------------------
-- Đề ôn tập cuối kì I – Toán 9 – Đề 03
-- ---------------------------------------------------------------------
do $de$
declare de_id bigint; p_id bigint;
begin
  if exists (select 1 from public.de_thi where ten = 'Đề ôn tập cuối kì I – Toán 9 – Đề 03') then
    raise notice 'Bỏ qua (đã có): %', 'Đề ôn tập cuối kì I – Toán 9 – Đề 03';
    return;
  end if;
  insert into public.de_thi (ten, mo_ta, khoi_lop, thoi_gian_phut, danh_muc)
  values ('Đề ôn tập cuối kì I – Toán 9 – Đề 03', '12 ý tự luận (Câu I – V): rút gọn biểu thức, phương trình – hệ phương trình, hệ thức lượng, đường tròn, bài toán thực tế. Điểm mỗi ý theo hướng dẫn chấm.', 9, 90, 'cuoi_ki_1') returning id into de_id;

  -- 1. Câu I.1 (0.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (9, 'Ôn tập cuối kì I', 1, 'Câu I. Cho hai biểu thức $A = \frac{\sqrt{x} + 4}{\sqrt{x} + 2}$ và $B = \frac{\sqrt{x}}{\sqrt{x} - 1} - \frac{4\sqrt{x} + 2}{x + 4\sqrt{x} - 5}$ với $x \geq 0,\ x \neq 1$.
1) Tính giá trị của biểu thức $A$ khi $x = \frac{1}{4}$.', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$A = \frac{\frac{1}{2} + 4}{\frac{1}{2} + 2} = \frac{9}{5}$.', 'Với $x = \frac{1}{4}$ (thỏa mãn) ta có $\sqrt{x} = \frac{1}{2}$. (0,25 đ)
$A = \frac{\frac{1}{2} + 4}{\frac{1}{2} + 2} = \frac{9}{5}$. (0,25 đ)');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 1, 0.5);

  -- 2. Câu I.2 (1.0 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (9, 'Ôn tập cuối kì I', 2, 'Câu I. Cho hai biểu thức $A = \frac{\sqrt{x} + 4}{\sqrt{x} + 2}$ và $B = \frac{\sqrt{x}}{\sqrt{x} - 1} - \frac{4\sqrt{x} + 2}{x + 4\sqrt{x} - 5}$ với $x \geq 0,\ x \neq 1$.
2) Chứng minh $B = \frac{\sqrt{x} + 2}{\sqrt{x} + 5}$.', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$B = \frac{\sqrt{x} + 2}{\sqrt{x} + 5}$ (điều phải chứng minh).', '$x + 4\sqrt{x} - 5 = \left( \sqrt{x} - 1 \right)\left( \sqrt{x} + 5 \right)$. (0,25 đ)
$B = \frac{\sqrt{x}\left( \sqrt{x} + 5 \right) - 4\sqrt{x} - 2}{\left( \sqrt{x} - 1 \right)\left( \sqrt{x} + 5 \right)} = \frac{x + \sqrt{x} - 2}{\left( \sqrt{x} - 1 \right)\left( \sqrt{x} + 5 \right)}$ (0,25 đ)
$B = \frac{\left( \sqrt{x} - 1 \right)\left( \sqrt{x} + 2 \right)}{\left( \sqrt{x} - 1 \right)\left( \sqrt{x} + 5 \right)}$ (0,25 đ)
$B = \frac{\sqrt{x} + 2}{\sqrt{x} + 5}$ (điều phải chứng minh). (0,25 đ)');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 2, 1.0);

  -- 3. Câu I.3 (0.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (9, 'Ôn tập cuối kì I', 3, 'Câu I. Cho hai biểu thức $A = \frac{\sqrt{x} + 4}{\sqrt{x} + 2}$ và $B = \frac{\sqrt{x}}{\sqrt{x} - 1} - \frac{4\sqrt{x} + 2}{x + 4\sqrt{x} - 5}$ với $x \geq 0,\ x \neq 1$.
3) Đặt $P = A \cdot B$. So sánh $P$ với $\sqrt{P}$.', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$P < \sqrt{P}$.', '$P = A \cdot B = \frac{\sqrt{x} + 4}{\sqrt{x} + 5}$. Vì $0 < \sqrt{x} + 4 < \sqrt{x} + 5$ nên $0 < P < 1$. (0,25 đ)
Suy ra $0 < \sqrt{P} < 1$ và $P - \sqrt{P} = \sqrt{P}\left( \sqrt{P} - 1 \right) < 0$. Vậy $P < \sqrt{P}$. (0,25 đ)');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 3, 0.5);

  -- 4. Câu II.1a (0.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (9, 'Ôn tập cuối kì I', 2, 'Câu II. 1a) Giải phương trình: $(x - 5)^{2} = (2x + 1)^{2}$', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$\Leftrightarrow x = - 6$ hoặc $x = \frac{4}{3}$.', '$(x - 5)^{2} - (2x + 1)^{2} = 0 \Leftrightarrow (x - 5 - 2x - 1)(x - 5 + 2x + 1) = 0 \Leftrightarrow ( - x - 6)(3x - 4) = 0$ (0,25 đ)
$\Leftrightarrow x = - 6$ hoặc $x = \frac{4}{3}$. (0,25 đ)');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 4, 0.5);

  -- 5. Câu II.1b (0.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (9, 'Ôn tập cuối kì I', 1, 'Câu II. 1b) Giải bất phương trình: $\frac{3x + 1}{2} - \frac{2x - 3}{5} < x + 1$.', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'nghiệm của bất phương trình là $x < - 1$.', '$\Leftrightarrow 5(3x + 1) - 2(2x - 3) < 10(x + 1) \Leftrightarrow 11x + 11 < 10x + 10$ (0,25 đ)
$\Leftrightarrow x < - 1$. Vậy nghiệm của bất phương trình là $x < - 1$. (0,25 đ)');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 5, 0.5);

  -- 6. Câu II.2 (1.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (9, 'Ôn tập cuối kì I', 2, 'Câu II. 2) Giải bài toán sau bằng cách lập hệ phương trình:
Hai vòi nước cùng chảy vào một bể cạn thì sau $4$ giờ $48$ phút đầy bể. Nếu mở vòi thứ nhất trong $3$ giờ và vòi thứ hai trong $4$ giờ thì được $\frac{3}{4}$ bể. Hỏi nếu chảy một mình thì mỗi vòi cần bao lâu để đầy bể?', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'vòi I chảy một mình đầy bể trong $12$ giờ, vòi II trong $8$ giờ.', 'Đổi $4$ giờ $48$ phút $= \frac{24}{5}$ giờ. Gọi thời gian vòi I, vòi II chảy một mình đầy bể lần lượt là $x,\ y$ (giờ; $x,y > \frac{24}{5}$). (0,25 đ)
Một giờ hai vòi chảy được $\frac{5}{24}$ bể nên $\frac{1}{x} + \frac{1}{y} = \frac{5}{24}\quad(1)$. (0,25 đ)
Theo đề: $\frac{3}{x} + \frac{4}{y} = \frac{3}{4}\quad(2)$. (0,25 đ)
Đặt $u = \frac{1}{x},\ v = \frac{1}{y}$: $\left\{ \begin{matrix} u + v = \frac{5}{24} \\ 3u + 4v = \frac{3}{4} \end{matrix} \right.$$\Rightarrow v = \frac{3}{4} - \frac{15}{24} = \frac{1}{8}$, $u = \frac{1}{12}$. (0,25 đ)
Suy ra $x = 12,\ y = 8$ (thỏa mãn). (0,25 đ)
Vậy vòi I chảy một mình đầy bể trong $12$ giờ, vòi II trong $8$ giờ. (0,25 đ)');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 6, 1.5);

  -- 7. Câu III.1 (0.75 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (9, 'Ôn tập cuối kì I', 2, 'Câu III. Lối vào thư viện của một trường học cao hơn mặt sân $0{,}6\ \text{m}$. Nhà trường làm một đường dốc thẳng cho xe lăn từ mặt sân lên lối vào (Hình 1).
1) Nếu đường dốc dài $5\ \text{m}$ thì góc nghiêng $\alpha$ của đường dốc so với mặt sân bằng bao nhiêu độ (làm tròn đến độ)?', 'tu_luan', null, 'anh hinh-de/cki-9-03-cau3.png', null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$\Rightarrow \alpha \approx 7^{\circ}$.', 'Mô hình: $\Delta ABC$ vuông tại $A$, $BC = 5\ \text{m}$ là đường dốc, $AC = 0{,}6\ \text{m}$ là độ cao, $\alpha = \widehat{ABC}$. (0,25 đ)
$\sin\alpha = \frac{AC}{BC} = \frac{0{,}6}{5} = 0{,}12$ (0,25 đ)
$\Rightarrow \alpha \approx 7^{\circ}$. (0,25 đ)');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 7, 0.75);

  -- 8. Câu III.2 (0.75 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (9, 'Ôn tập cuối kì I', 2, 'Câu III. Lối vào thư viện của một trường học cao hơn mặt sân $0{,}6\ \text{m}$. Nhà trường làm một đường dốc thẳng cho xe lăn từ mặt sân lên lối vào (Hình 1).
2) Theo khuyến cáo, đường dốc cho xe lăn có góc nghiêng không vượt quá $5^{\circ}$. Đường dốc ở ý 1 có đạt khuyến cáo không? Đường dốc phải dài ít nhất bao nhiêu mét để đạt khuyến cáo (làm tròn kết quả đến hàng phần mười)?', 'tu_luan', null, 'anh hinh-de/cki-9-03-cau3.png', null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'đường dốc phải dài ít nhất khoảng $6{,}9\ \text{m}$.', 'Vì $7^{\circ} > 5^{\circ}$ nên đường dốc dài $5\ \text{m}$ không đạt khuyến cáo. (0,25 đ)
Để đạt khuyến cáo: $\sin\alpha = \frac{0{,}6}{BC} \leq \sin 5^{\circ} \Leftrightarrow BC \geq \frac{0{,}6}{\sin 5^{\circ}} \approx 6{,}88\ \left( \text{m} \right)$. (0,25 đ)
Vậy đường dốc phải dài ít nhất khoảng $6{,}9\ \text{m}$. (0,25 đ)');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 8, 0.75);

  -- 9. Câu IV.1 (1.0 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (9, 'Ôn tập cuối kì I', 2, 'Câu IV. Cho hai đường tròn $\left( O;9\ \text{cm} \right)$ và $\left( O^{\prime};4\ \text{cm} \right)$ tiếp xúc ngoài tại $A$. Kẻ tiếp tuyến chung ngoài $BC$ ($B \in (O),\ C \in \left( O^{\prime} \right)$). Tiếp tuyến chung trong tại $A$ của hai đường tròn cắt $BC$ tại $M$.
1) Chứng minh bốn điểm $O,\ B,\ M,\ A$ cùng thuộc một đường tròn.', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Chứng minh được: bốn điểm $O,\ B,\ M,\ A$ cùng thuộc một đường tròn', 'Vẽ hình đúng đến ý 1. (0,25 đ)
$MB$ là tiếp tuyến của $(O)$ tại $B$ nên $\widehat{OBM} = 90^{\circ}$; $MA$ là tiếp tuyến của $(O)$ tại $A$ nên $\widehat{OAM} = 90^{\circ}$. (0,25 đ)
Gọi $K$ là trung điểm $OM$. Hai tam giác vuông $OBM,\ OAM$ có chung cạnh huyền $OM$ nên $KO = KB = KM = KA = \frac{OM}{2}$. (0,25 đ)
Vậy $O,\ B,\ M,\ A$ cùng thuộc đường tròn $\left( K;\frac{OM}{2} \right)$. (0,25 đ)');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 9, 1.0);

  -- 10. Câu IV.2 (1.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (9, 'Ôn tập cuối kì I', 2, 'Câu IV. Cho hai đường tròn $\left( O;9\ \text{cm} \right)$ và $\left( O^{\prime};4\ \text{cm} \right)$ tiếp xúc ngoài tại $A$. Kẻ tiếp tuyến chung ngoài $BC$ ($B \in (O),\ C \in \left( O^{\prime} \right)$). Tiếp tuyến chung trong tại $A$ của hai đường tròn cắt $BC$ tại $M$.
2) Chứng minh $MA = MB = MC$, từ đó suy ra $\widehat{BAC} = 90^{\circ}$. Chứng minh $\widehat{OMO^{\prime}} = 90^{\circ}$ và tính độ dài đoạn thẳng $BC$.', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$BC = 2MA = 12\ \text{cm}$.', 'Theo tính chất hai tiếp tuyến cắt nhau: $MA = MB$ (đối với $(O)$) và $MA = MC$ (đối với $\left( O^{\prime} \right)$). (0,25 đ)
$\Delta ABC$ có trung tuyến $AM = \frac{BC}{2}$ nên vuông tại $A$, tức $\widehat{BAC} = 90^{\circ}$. (0,25 đ)
$MO,\ MO^{\prime}$ là tia phân giác của hai góc kề bù $\widehat{BMA},\ \widehat{AMC}$ nên $\widehat{OMO^{\prime}} = 90^{\circ}$. (0,5 đ)
$\Delta OMO^{\prime}$ vuông tại $M$, $MA\bot OO^{\prime}$ nên $MA^{2} = OA \cdot O^{\prime}A = 9 \cdot 4 = 36 \Rightarrow MA = 6\ \text{cm}$. (0,25 đ)
$BC = 2MA = 12\ \text{cm}$. (0,25 đ)');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 10, 1.5);

  -- 11. Câu IV.3 (1.0 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (9, 'Ôn tập cuối kì I', 3, 'Câu IV. Cho hai đường tròn $\left( O;9\ \text{cm} \right)$ và $\left( O^{\prime};4\ \text{cm} \right)$ tiếp xúc ngoài tại $A$. Kẻ tiếp tuyến chung ngoài $BC$ ($B \in (O),\ C \in \left( O^{\prime} \right)$). Tiếp tuyến chung trong tại $A$ của hai đường tròn cắt $BC$ tại $M$.
3) Gọi $E$ là giao điểm của $OM$ và $AB$, $F$ là giao điểm của $O^{\prime}M$ và $AC$. Chứng minh tứ giác $AEMF$ là hình chữ nhật và $ME \cdot MO = MF \cdot MO^{\prime}$.', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Chứng minh được: tứ giác $AEMF$ là hình chữ nhật và $ME \cdot MO = MF \cdot MO^{\prime}$', '$MA = MB,\ OA = OB$ nên $OM$ là trung trực của $AB \Rightarrow \widehat{MEA} = 90^{\circ}$; tương tự $\widehat{MFA} = 90^{\circ}$. (0,25 đ)
Tứ giác $AEMF$ có $\widehat{MEA} = \widehat{MFA} = \widehat{EMF} = 90^{\circ}$ nên là hình chữ nhật. (0,25 đ)
$\Delta MAO$ vuông tại $A$, đường cao $AE$: $MA^{2} = ME \cdot MO$. (0,25 đ)
$\Delta MAO^{\prime}$ vuông tại $A$, đường cao $AF$: $MA^{2} = MF \cdot MO^{\prime}$. Vậy $ME \cdot MO = MF \cdot MO^{\prime}$. (0,25 đ)');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 11, 1.0);

  -- 12. Câu V (0.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (9, 'Ôn tập cuối kì I', 3, 'Câu V. (Rào vườn trường) Nhà trường muốn rào một khu vườn hình chữ nhật có diện tích $800\ \text{m}^{2}$. Cạnh khu vườn giáp đường đi dùng hàng rào sắt nghệ thuật giá $300$ nghìn đồng/mét, ba cạnh còn lại dùng lưới thép giá $100$ nghìn đồng/mét. Hỏi các kích thước của khu vườn bằng bao nhiêu để chi phí làm hàng rào là nhỏ nhất? Tính chi phí nhỏ nhất đó.', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'khu vườn có cạnh giáp đường $20\ \text{m}$, cạnh kia $40\ \text{m}$; chi phí nhỏ nhất là $16$ triệu đồng.', 'Gọi cạnh giáp đường là $x$ (m), cạnh còn lại là $y$ (m), $x,y > 0$, $xy = 800$. Chi phí: $T = 300x + 100x + 2 \cdot 100y = 400x + 200y$ (nghìn đồng).
Với $a,b > 0$: $\left( \sqrt{a} - \sqrt{b} \right)^{2} \geq 0 \Rightarrow a + b \geq 2\sqrt{ab}$. Do đó $T \geq 2\sqrt{400x \cdot 200y} = 2\sqrt{80\, 000 \cdot 800} = 16\, 000$. (0,25 đ)
Dấu “=” khi $400x = 200y$ và $xy = 800 \Rightarrow x = 20,\ y = 40$. Vậy khu vườn có cạnh giáp đường $20\ \text{m}$, cạnh kia $40\ \text{m}$; chi phí nhỏ nhất là $16$ triệu đồng. (0,25 đ)');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 12, 0.5);

end $de$;

-- ---------------------------------------------------------------------
-- Đề ôn tập cuối kì I – Toán 9 – Đề 04
-- ---------------------------------------------------------------------
do $de$
declare de_id bigint; p_id bigint;
begin
  if exists (select 1 from public.de_thi where ten = 'Đề ôn tập cuối kì I – Toán 9 – Đề 04') then
    raise notice 'Bỏ qua (đã có): %', 'Đề ôn tập cuối kì I – Toán 9 – Đề 04';
    return;
  end if;
  insert into public.de_thi (ten, mo_ta, khoi_lop, thoi_gian_phut, danh_muc)
  values ('Đề ôn tập cuối kì I – Toán 9 – Đề 04', '12 ý tự luận (Câu I – V): rút gọn biểu thức, phương trình – hệ phương trình, hệ thức lượng, đường tròn, bài toán thực tế. Điểm mỗi ý theo hướng dẫn chấm.', 9, 90, 'cuoi_ki_1') returning id into de_id;

  -- 1. Câu I.1 (0.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (9, 'Ôn tập cuối kì I', 1, 'Câu I. Cho hai biểu thức $A = \frac{\sqrt{x} + 5}{\sqrt{x} + 2}$ và $B = \frac{2}{\sqrt{x} + 3} + \frac{x + 3\sqrt{x} + 12}{x - 9}$ với $x \geq 0,\ x \neq 9$.
1) Tính giá trị của biểu thức $A$ khi $x = 49$.', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$A = \frac{7 + 5}{7 + 2} = \frac{4}{3}$.', 'Với $x = 49$ (thỏa mãn) ta có $\sqrt{x} = 7$. (0,25 đ)
$A = \frac{7 + 5}{7 + 2} = \frac{4}{3}$. (0,25 đ)');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 1, 0.5);

  -- 2. Câu I.2 (1.0 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (9, 'Ôn tập cuối kì I', 2, 'Câu I. Cho hai biểu thức $A = \frac{\sqrt{x} + 5}{\sqrt{x} + 2}$ và $B = \frac{2}{\sqrt{x} + 3} + \frac{x + 3\sqrt{x} + 12}{x - 9}$ với $x \geq 0,\ x \neq 9$.
2) Chứng minh $B = \frac{\sqrt{x} + 2}{\sqrt{x} - 3}$.', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$B = \frac{\sqrt{x} + 2}{\sqrt{x} - 3}$ (điều phải chứng minh).', '$x - 9 = \left( \sqrt{x} - 3 \right)\left( \sqrt{x} + 3 \right)$; $B = \frac{2\left( \sqrt{x} - 3 \right) + x + 3\sqrt{x} + 12}{\left( \sqrt{x} - 3 \right)\left( \sqrt{x} + 3 \right)}$ (0,25 đ)
$B = \frac{x + 5\sqrt{x} + 6}{\left( \sqrt{x} - 3 \right)\left( \sqrt{x} + 3 \right)}$ (0,25 đ)
$B = \frac{\left( \sqrt{x} + 2 \right)\left( \sqrt{x} + 3 \right)}{\left( \sqrt{x} - 3 \right)\left( \sqrt{x} + 3 \right)}$ (0,25 đ)
$B = \frac{\sqrt{x} + 2}{\sqrt{x} - 3}$ (điều phải chứng minh). (0,25 đ)');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 2, 1.0);

  -- 3. Câu I.3 (0.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (9, 'Ôn tập cuối kì I', 3, 'Câu I. Cho hai biểu thức $A = \frac{\sqrt{x} + 5}{\sqrt{x} + 2}$ và $B = \frac{2}{\sqrt{x} + 3} + \frac{x + 3\sqrt{x} + 12}{x - 9}$ với $x \geq 0,\ x \neq 9$.
3) Đặt $P = A \cdot B$. Tìm tất cả các số nguyên $x$ để $P$ nhận giá trị nguyên.', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$\sqrt{x} - 3 \in \{ - 2; - 1;1;2;4;8\}$ (loại $- 4; - 8$ vì $\sqrt{x} \geq 0$) $\Rightarrow \sqrt{x} \in \{ 1;2;4;5;7;11\} \Rightarrow x \in \{ 1;4;16;25;49;121\}$ (đều thỏa mãn).', '$P = \frac{\sqrt{x} + 5}{\sqrt{x} - 3} = 1 + \frac{8}{\sqrt{x} - 3}$. Nếu $x$ nguyên mà $\sqrt{x}$ vô tỉ thì $P$ vô tỉ; do đó $x$ là số chính phương, $\sqrt{x} \in \mathbb{N}$ và $\left( \sqrt{x} - 3 \right)$ là ước của $8$. (0,25 đ)
$\sqrt{x} - 3 \in \{ - 2; - 1;1;2;4;8\}$ (loại $- 4; - 8$ vì $\sqrt{x} \geq 0$) $\Rightarrow \sqrt{x} \in \{ 1;2;4;5;7;11\} \Rightarrow x \in \{ 1;4;16;25;49;121\}$ (đều thỏa mãn). (0,25 đ)');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 3, 0.5);

  -- 4. Câu II.1a (0.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (9, 'Ôn tập cuối kì I', 2, 'Câu II. 1a) Giải phương trình: $\frac{x + 1}{x - 3} - \frac{4}{x + 3} = \frac{24}{x^{2} - 9}$', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'phương trình vô nghiệm.', 'ĐKXĐ: $x \neq \pm 3$. Quy đồng, khử mẫu: $(x + 1)(x + 3) - 4(x - 3) = 24 \Leftrightarrow x^{2} + 15 = 24$ (0,25 đ)
$\Leftrightarrow x^{2} = 9 \Leftrightarrow x = \pm 3$, đều không thỏa mãn ĐKXĐ. Vậy phương trình vô nghiệm. (0,25 đ)');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 4, 0.5);

  -- 5. Câu II.1b (0.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (9, 'Ôn tập cuối kì I', 1, 'Câu II. 1b) Giải bất phương trình: $2(x - 1) - 3(2x + 1) \geq x - 15$.', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'nghiệm của bất phương trình là $x \leq 2$.', '$\Leftrightarrow 2x - 2 - 6x - 3 \geq x - 15 \Leftrightarrow - 5x \geq - 10$ (0,25 đ)
$\Leftrightarrow x \leq 2$. Vậy nghiệm của bất phương trình là $x \leq 2$. (0,25 đ)');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 5, 0.5);

  -- 6. Câu II.2 (1.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (9, 'Ôn tập cuối kì I', 2, 'Câu II. 2) Giải bài toán sau bằng cách lập hệ phương trình:
Theo giá niêm yết, bác Hùng mua một chiếc quạt điện và một nồi cơm điện thì phải trả $2{,}1$ triệu đồng. Trong đợt khuyến mãi, quạt điện được giảm $10\%$, nồi cơm điện được giảm $20\%$ so với giá niêm yết nên bác Hùng chỉ phải trả $1{,}8$ triệu đồng. Tính giá niêm yết của mỗi mặt hàng.', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'giá niêm yết của quạt điện là $1{,}2$ triệu đồng, của nồi cơm điện là $900$ nghìn đồng.', 'Gọi giá niêm yết của quạt điện và nồi cơm điện lần lượt là $x,\ y$ (nghìn đồng; $0 < x,y < 2100$). (0,25 đ)
Theo giá niêm yết: $x + y = 2100\quad(1)$. (0,25 đ)
Giá khuyến mãi: $90\% x + 80\% y = 1800 \Leftrightarrow 0{,}9x + 0{,}8y = 1800\quad(2)$. (0,25 đ)
Từ (1), (2): $\left\{ \begin{matrix} x + y = 2100 \\ 0{,}9x + 0{,}8y = 1800 \end{matrix} \right.$$\Rightarrow 0{,}9x + 0{,}8(2100 - x) = 1800 \Leftrightarrow 0{,}1x = 120$. (0,25 đ)
$\Rightarrow x = 1200,\ y = 900$ (thỏa mãn). (0,25 đ)
Vậy giá niêm yết của quạt điện là $1{,}2$ triệu đồng, của nồi cơm điện là $900$ nghìn đồng. (0,25 đ)');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 6, 1.5);

  -- 7. Câu III.1 (0.75 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (9, 'Ôn tập cuối kì I', 2, 'Câu III. Một chiếc xe đạp có bánh xe đường kính $650\ \text{mm}$. Trên vành bánh xe có chiếc van $V$ (Hình 1). Coi xe lăn không trượt trên mặt đường phẳng.
1) Tính quãng đường xe đi được khi bánh xe quay đúng $100$ vòng (làm tròn đến mét). Quãng đường từ nhà bạn Lan đến trường dài $1{,}5\ \text{km}$; hỏi bánh xe phải quay khoảng bao nhiêu vòng (làm tròn đến hàng đơn vị)?', 'tu_luan', null, 'anh hinh-de/cki-9-04-cau3.png', null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Số vòng quay để đi $1500\ \text{m}$: $\frac{1500}{0{,}65\pi} \approx 735$ (vòng).', 'Chu vi bánh xe: $C = \pi d = 0{,}65\pi \approx 2{,}042\ \left( \text{m} \right)$. (0,25 đ)
Quay $100$ vòng, xe đi được $100 \cdot 0{,}65\pi \approx 204\ \left( \text{m} \right)$. (0,25 đ)
Số vòng quay để đi $1500\ \text{m}$: $\frac{1500}{0{,}65\pi} \approx 735$ (vòng). (0,25 đ)');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 7, 0.75);

  -- 8. Câu III.2 (0.75 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (9, 'Ôn tập cuối kì I', 2, 'Câu III. Một chiếc xe đạp có bánh xe đường kính $650\ \text{mm}$. Trên vành bánh xe có chiếc van $V$ (Hình 1). Coi xe lăn không trượt trên mặt đường phẳng.
2) Lúc đầu van $V$ ở vị trí thấp nhất (sát mặt đường). Khi xe lăn được quãng đường bằng $\frac{5}{12}$ chu vi bánh xe thì van $V$ quay được một góc bao nhiêu độ quanh trục bánh xe và khi đó van cách mặt đường bao nhiêu centimét (coi van nằm trên đường tròn ngoài cùng của bánh xe; làm tròn đến hàng đơn vị)?', 'tu_luan', null, 'anh hinh-de/cki-9-04-cau3.png', null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Van cách mặt đường: $32{,}5 + 28{,}1 \approx 61\ \left( \text{cm} \right)$.', 'Xe lăn không trượt nên độ dài cung van quay được bằng quãng đường xe đi: $\frac{5}{12}$ chu vi, ứng với góc ở tâm $\frac{5}{12} \cdot 360^{\circ} = 150^{\circ}$. (0,25 đ)
Khi đó bán kính $OV$ tạo với tia $OT$ hướng thẳng lên ($T$ là điểm cao nhất) góc $180^{\circ} - 150^{\circ} = 30^{\circ}$; gọi $K$ là hình chiếu của $V$ trên $OT$: $OK = OV\cos 30^{\circ} = 32{,}5 \cdot \frac{\sqrt{3}}{2} \approx 28{,}1\ \left( \text{cm} \right)$. (0,25 đ)
Van cách mặt đường: $32{,}5 + 28{,}1 \approx 61\ \left( \text{cm} \right)$. (0,25 đ)');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 8, 0.75);

  -- 9. Câu IV.1 (1.0 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (9, 'Ôn tập cuối kì I', 2, 'Câu IV. Cho đường tròn $(O;R)$ và đường thẳng $d$ không có điểm chung với $(O)$. Kẻ $OH\bot d$ tại $H$. Lấy điểm $M$ di động trên $d$ ($M \neq H$), từ $M$ kẻ các tiếp tuyến $MA,\ MB$ với $(O)$ ($A,\ B$ là các tiếp điểm). Dây $AB$ cắt $OM$ tại $I$ và cắt $OH$ tại $K$.
1) Chứng minh bốn điểm $M,\ A,\ O,\ H$ cùng thuộc một đường tròn.', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Chứng minh được: bốn điểm $M,\ A,\ O,\ H$ cùng thuộc một đường tròn', 'Vẽ hình đúng đến ý 1. (0,25 đ)
$MA$ là tiếp tuyến nên $\widehat{OAM} = 90^{\circ}$; $OH\bot d$ nên $\widehat{OHM} = 90^{\circ}$. (0,25 đ)
Gọi $J$ là trung điểm $OM$; trong hai tam giác vuông $OAM,\ OHM$ ta có $JA = JH = JO = JM = \frac{OM}{2}$. (0,25 đ)
Vậy $M,\ A,\ O,\ H$ cùng thuộc đường tròn $\left( J;\frac{OM}{2} \right)$. (0,25 đ)');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 9, 1.0);

  -- 10. Câu IV.2 (1.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (9, 'Ôn tập cuối kì I', 2, 'Câu IV. Cho đường tròn $(O;R)$ và đường thẳng $d$ không có điểm chung với $(O)$. Kẻ $OH\bot d$ tại $H$. Lấy điểm $M$ di động trên $d$ ($M \neq H$), từ $M$ kẻ các tiếp tuyến $MA,\ MB$ với $(O)$ ($A,\ B$ là các tiếp điểm). Dây $AB$ cắt $OM$ tại $I$ và cắt $OH$ tại $K$.
2) Chứng minh $OM\bot AB$ tại $I$ và $OI \cdot OM = R^{2}$. Chứng minh $OK \cdot OH = OI \cdot OM$.', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Chứng minh được: $OM\bot AB$ tại $I$ và $OI \cdot OM = R^{2}$. Chứng minh $OK \cdot OH = OI \cdot OM$', '$MA = MB$ (tính chất hai tiếp tuyến cắt nhau), $OA = OB = R$ nên $OM$ là trung trực của $AB$. (0,25 đ)
Do đó $OM\bot AB$ tại $I$. (0,25 đ)
$\Delta OAM$ vuông tại $A$, đường cao $AI$ nên $OA^{2} = OI \cdot OM$, tức $OI \cdot OM = R^{2}$. (0,5 đ)
Xét $\Delta OIK$ và $\Delta OHM$: $\widehat{O}$ chung, $\widehat{OIK} = \widehat{OHM} = 90^{\circ}$ nên $\Delta OIK \backsim \Delta OHM$ (g.g). (0,25 đ)
Suy ra $\frac{OI}{OH} = \frac{OK}{OM} \Rightarrow OK \cdot OH = OI \cdot OM$. (0,25 đ)');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 10, 1.5);

  -- 11. Câu IV.3 (1.0 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (9, 'Ôn tập cuối kì I', 3, 'Câu IV. Cho đường tròn $(O;R)$ và đường thẳng $d$ không có điểm chung với $(O)$. Kẻ $OH\bot d$ tại $H$. Lấy điểm $M$ di động trên $d$ ($M \neq H$), từ $M$ kẻ các tiếp tuyến $MA,\ MB$ với $(O)$ ($A,\ B$ là các tiếp điểm). Dây $AB$ cắt $OM$ tại $I$ và cắt $OH$ tại $K$.
3) Chứng minh khi $M$ di động trên $d$ thì đường thẳng $AB$ luôn đi qua một điểm cố định. Xác định vị trí điểm cố định đó khi $R = 6\ \text{cm}$ và $OH = 9\ \text{cm}$.', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'đường thẳng $AB$ luôn đi qua điểm cố định $K$.', 'Từ ý 2: $OK \cdot OH = R^{2} \Rightarrow OK = \frac{R^{2}}{OH}$ không đổi. (0,25 đ)
$K$ thuộc đoạn thẳng $OH$ cố định và $OK$ không đổi nên $K$ là điểm cố định. (0,25 đ)
Vậy đường thẳng $AB$ luôn đi qua điểm cố định $K$. (0,25 đ)
Với $R = 6\ \text{cm},\ OH = 9\ \text{cm}$: $OK = \frac{36}{9} = 4\ \text{cm}$, tức $K$ thuộc đoạn $OH$ và cách $O$ một khoảng $4\ \text{cm}$. (0,25 đ)');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 11, 1.0);

  -- 12. Câu V (0.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (9, 'Ôn tập cuối kì I', 3, 'Câu V. (Xưởng mộc) Một xưởng mộc sản xuất bàn học. Nếu mỗi tháng sản xuất $x$ chiếc bàn ($x$ nguyên dương) thì tổng chi phí là $C = x^{2} + 100x + 2500$ (nghìn đồng). Tháng này, xưởng chỉ có đủ gỗ để làm nhiều nhất $40$ chiếc bàn. Hỏi tháng này xưởng nên sản xuất bao nhiêu chiếc bàn để chi phí trung bình cho mỗi chiếc bàn là thấp nhất? Tính chi phí trung bình thấp nhất đó.', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'xưởng nên làm $40$ chiếc bàn, chi phí trung bình thấp nhất là $f(40) = 202{,}5$ nghìn đồng/chiếc. (Nếu học sinh dùng bất đẳng thức Cô-si được $x = 50$ mà không đối chiếu giới hạn $40$ chiếc thì không cho điểm phần này.)', 'Chi phí trung bình: $f(x) = \frac{C}{x} = x + 100 + \frac{2500}{x}$, với $x \in \mathbb{N}^{*},\ x \leq 40$.
Xét $f(x) - f(40) = x - 40 + \frac{2500}{x} - \frac{2500}{40} = (x - 40) \cdot \frac{40x - 2500}{40x}$. (0,25 đ)
Với $1 \leq x \leq 40$: $x - 40 \leq 0$ và $40x - 2500 < 0$ nên $f(x) - f(40) \geq 0$. Vậy xưởng nên làm $40$ chiếc bàn, chi phí trung bình thấp nhất là $f(40) = 202{,}5$ nghìn đồng/chiếc. (Nếu học sinh dùng bất đẳng thức Cô-si được $x = 50$ mà không đối chiếu giới hạn $40$ chiếc thì không cho điểm phần này.) (0,25 đ)');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 12, 0.5);

end $de$;

-- ---------------------------------------------------------------------
-- Đề ôn tập cuối kì I – Toán 9 – Đề 05
-- ---------------------------------------------------------------------
do $de$
declare de_id bigint; p_id bigint;
begin
  if exists (select 1 from public.de_thi where ten = 'Đề ôn tập cuối kì I – Toán 9 – Đề 05') then
    raise notice 'Bỏ qua (đã có): %', 'Đề ôn tập cuối kì I – Toán 9 – Đề 05';
    return;
  end if;
  insert into public.de_thi (ten, mo_ta, khoi_lop, thoi_gian_phut, danh_muc)
  values ('Đề ôn tập cuối kì I – Toán 9 – Đề 05', '12 ý tự luận (Câu I – V): rút gọn biểu thức, phương trình – hệ phương trình, hệ thức lượng, đường tròn, bài toán thực tế. Điểm mỗi ý theo hướng dẫn chấm.', 9, 90, 'cuoi_ki_1') returning id into de_id;

  -- 1. Câu I.1 (0.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (9, 'Ôn tập cuối kì I', 1, 'Câu I. Cho hai biểu thức $A = \frac{\sqrt{x} - 1}{x + 4}$ và $B = \frac{2\sqrt{x}}{\sqrt{x} + 1} + \frac{2x + 6\sqrt{x}}{x - 1}$ với $x \geq 0,\ x \neq 1$.
1) Tính giá trị của biểu thức $A$ khi $x = 9$.', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$A = \frac{3 - 1}{9 + 4} = \frac{2}{13}$.', 'Với $x = 9$ (thỏa mãn) ta có $\sqrt{x} = 3$. (0,25 đ)
$A = \frac{3 - 1}{9 + 4} = \frac{2}{13}$. (0,25 đ)');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 1, 0.5);

  -- 2. Câu I.2 (1.0 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (9, 'Ôn tập cuối kì I', 2, 'Câu I. Cho hai biểu thức $A = \frac{\sqrt{x} - 1}{x + 4}$ và $B = \frac{2\sqrt{x}}{\sqrt{x} + 1} + \frac{2x + 6\sqrt{x}}{x - 1}$ với $x \geq 0,\ x \neq 1$.
2) Chứng minh $B = \frac{4\sqrt{x}}{\sqrt{x} - 1}$.', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$B = \frac{4\sqrt{x}}{\sqrt{x} - 1}$ (điều phải chứng minh).', '$x - 1 = \left( \sqrt{x} - 1 \right)\left( \sqrt{x} + 1 \right)$; $B = \frac{2\sqrt{x}\left( \sqrt{x} - 1 \right) + 2x + 6\sqrt{x}}{\left( \sqrt{x} - 1 \right)\left( \sqrt{x} + 1 \right)}$ (0,25 đ)
$B = \frac{4x + 4\sqrt{x}}{\left( \sqrt{x} - 1 \right)\left( \sqrt{x} + 1 \right)}$ (0,25 đ)
$B = \frac{4\sqrt{x}\left( \sqrt{x} + 1 \right)}{\left( \sqrt{x} - 1 \right)\left( \sqrt{x} + 1 \right)}$ (0,25 đ)
$B = \frac{4\sqrt{x}}{\sqrt{x} - 1}$ (điều phải chứng minh). (0,25 đ)');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 2, 1.0);

  -- 3. Câu I.3 (0.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (9, 'Ôn tập cuối kì I', 3, 'Câu I. Cho hai biểu thức $A = \frac{\sqrt{x} - 1}{x + 4}$ và $B = \frac{2\sqrt{x}}{\sqrt{x} + 1} + \frac{2x + 6\sqrt{x}}{x - 1}$ với $x \geq 0,\ x \neq 1$.
3) Đặt $P = A \cdot B$. Tìm giá trị lớn nhất của $P$.', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$\max P = 1$ khi $x = 4$.', '$P = A \cdot B = \frac{\sqrt{x} - 1}{x + 4} \cdot \frac{4\sqrt{x}}{\sqrt{x} - 1} = \frac{4\sqrt{x}}{x + 4}$. (0,25 đ)
Vì $\left( \sqrt{x} - 2 \right)^{2} \geq 0 \Rightarrow x + 4 \geq 4\sqrt{x} \Rightarrow P \leq 1$. Dấu “=” khi $x = 4$ (thỏa mãn). Vậy $\max P = 1$ khi $x = 4$. (0,25 đ)');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 3, 0.5);

  -- 4. Câu II.1a (0.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (9, 'Ôn tập cuối kì I', 2, 'Câu II. 1a) Giải phương trình: $\frac{x}{x + 3} + \frac{2}{x - 3} = \frac{18}{x^{2} - 9}$', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'phương trình có nghiệm $x = 4$.', 'ĐKXĐ: $x \neq \pm 3$. Quy đồng, khử mẫu: $x(x - 3) + 2(x + 3) = 18 \Leftrightarrow x^{2} - x - 12 = 0$ (0,25 đ)
$\Leftrightarrow (x - 4)(x + 3) = 0 \Leftrightarrow x = 4$ (thỏa mãn) hoặc $x = - 3$ (loại). Vậy phương trình có nghiệm $x = 4$. (0,25 đ)');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 4, 0.5);

  -- 5. Câu II.1b (0.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (9, 'Ôn tập cuối kì I', 1, 'Câu II. 1b) Giải bất phương trình: $\frac{2x + 3}{4} - \frac{x - 2}{3} > 2$.', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'nghiệm của bất phương trình là $x > \frac{7}{2}$.', '$\Leftrightarrow 3(2x + 3) - 4(x - 2) > 24 \Leftrightarrow 2x + 17 > 24$ (0,25 đ)
$\Leftrightarrow x > \frac{7}{2}$. Vậy nghiệm của bất phương trình là $x > \frac{7}{2}$. (0,25 đ)');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 5, 0.5);

  -- 6. Câu II.2 (1.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (9, 'Ôn tập cuối kì I', 2, 'Câu II. 2) Giải bài toán sau bằng cách lập hệ phương trình:
Một mảnh vườn hình chữ nhật có chu vi $56\ \text{m}$. Nếu giảm chiều dài $4\ \text{m}$ và tăng chiều rộng $4\ \text{m}$ thì diện tích mảnh vườn tăng thêm $8\ \text{m}^{2}$. Tính chiều dài và chiều rộng ban đầu của mảnh vườn.', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'mảnh vườn ban đầu có chiều dài $17\ \text{m}$, chiều rộng $11\ \text{m}$.', 'Gọi chiều dài, chiều rộng ban đầu lần lượt là $x,\ y$ (m; $x > 4$, $0 < y \leq x < 28$). (0,25 đ)
Chu vi $56\ \text{m}$ nên $x + y = 28\quad(1)$. (0,25 đ)
Theo đề: $(x - 4)(y + 4) = xy + 8 \Leftrightarrow 4x - 4y - 16 = 8 \Leftrightarrow x - y = 6\quad(2)$. (0,25 đ)
Từ (1), (2) có hệ $\left\{ \begin{matrix} x + y = 28 \\ x - y = 6 \end{matrix} \right.$. Cộng vế theo vế: $2x = 34$. (0,25 đ)
$\Rightarrow x = 17,\ y = 11$ (thỏa mãn). (0,25 đ)
Vậy mảnh vườn ban đầu có chiều dài $17\ \text{m}$, chiều rộng $11\ \text{m}$. (0,25 đ)');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 6, 1.5);

  -- 7. Câu III.1 (0.75 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (9, 'Ôn tập cuối kì I', 2, 'Câu III. Từ đỉnh một ngọn hải đăng cao $45\ \text{m}$ (so với mực nước biển), người quan sát nhìn thấy một chiếc thuyền với góc hạ $15^{\circ}$ (góc hạ là góc tạo bởi tia nhìn từ mắt đến thuyền và phương nằm ngang), như
1) Tính khoảng cách từ thuyền đến chân hải đăng (làm tròn đến mét).', 'tu_luan', null, 'anh hinh-de/cki-9-05-cau3.png', null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$\approx 168\ \left( \text{m} \right)$.', 'Gọi $T$ là đỉnh hải đăng, $A$ là chân hải đăng, $B$ là vị trí thuyền. $\Delta TAB$ vuông tại $A$, $TA = 45\ \text{m}$; góc hạ $15^{\circ}$ bằng $\widehat{TBA}$ (so le trong). (0,25 đ)
$AB = \frac{TA}{\tan 15^{\circ}} = \frac{45}{\tan 15^{\circ}}$ (0,25 đ)
$\approx 168\ \left( \text{m} \right)$. (0,25 đ)');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 7, 0.75);

  -- 8. Câu III.2 (0.75 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (9, 'Ôn tập cuối kì I', 2, 'Câu III. Từ đỉnh một ngọn hải đăng cao $45\ \text{m}$ (so với mực nước biển), người quan sát nhìn thấy một chiếc thuyền với góc hạ $15^{\circ}$ (góc hạ là góc tạo bởi tia nhìn từ mắt đến thuyền và phương nằm ngang), như
2) Chiếc thuyền chạy thẳng về phía chân hải đăng. Sau $30$ giây, người quan sát nhìn thấy thuyền với góc hạ $25^{\circ}$. Tính quãng đường thuyền đã đi và vận tốc trung bình của thuyền theo đơn vị $\text{km/h}$ (làm tròn kết quả đến hàng phần mười).', 'tu_luan', null, 'anh hinh-de/cki-9-05-cau3.png', null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Vận tốc: $\frac{71{,}4}{30} \approx 2{,}38\ \left( \text{m/s} \right) \approx 8{,}6\ \left( \text{km/h} \right)$.', 'Vị trí sau: $AB^{\prime} = \frac{45}{\tan 25^{\circ}} \approx 96{,}5\ \left( \text{m} \right)$. (0,25 đ)
Quãng đường thuyền đi: $BB^{\prime} \approx 167{,}9 - 96{,}5 = 71{,}4\ \left( \text{m} \right)$. (0,25 đ)
Vận tốc: $\frac{71{,}4}{30} \approx 2{,}38\ \left( \text{m/s} \right) \approx 8{,}6\ \left( \text{km/h} \right)$. (0,25 đ)');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 8, 0.75);

  -- 9. Câu IV.1 (1.0 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (9, 'Ôn tập cuối kì I', 2, 'Câu IV. Cho đường tròn $(O;R)$ đường kính $AB$. Kẻ tiếp tuyến $Ax$ của $(O)$. Lấy điểm $C$ trên đường tròn ($C$ khác $A$ và $B$), tia $BC$ cắt $Ax$ tại $D$. Gọi $H$ là trung điểm của $BC$.
1) Chứng minh bốn điểm $A,\ O,\ H,\ D$ cùng thuộc một đường tròn.', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Chứng minh được: bốn điểm $A,\ O,\ H,\ D$ cùng thuộc một đường tròn', 'Vẽ hình đúng đến ý 1. (0,25 đ)
$Ax$ là tiếp tuyến nên $\widehat{OAD} = 90^{\circ}$. $\Delta OBC$ cân tại $O$ có $OH$ là trung tuyến nên $OH\bot BC$, tức $\widehat{OHD} = 90^{\circ}$. (0,25 đ)
Gọi $J$ là trung điểm $OD$: trong hai tam giác vuông $OAD,\ OHD$ có $JA = JH = JO = JD = \frac{OD}{2}$. (0,25 đ)
Vậy $A,\ O,\ H,\ D$ cùng thuộc đường tròn đường kính $OD$. (0,25 đ)');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 9, 1.0);

  -- 10. Câu IV.2 (1.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (9, 'Ôn tập cuối kì I', 2, 'Câu IV. Cho đường tròn $(O;R)$ đường kính $AB$. Kẻ tiếp tuyến $Ax$ của $(O)$. Lấy điểm $C$ trên đường tròn ($C$ khác $A$ và $B$), tia $BC$ cắt $Ax$ tại $D$. Gọi $H$ là trung điểm của $BC$.
2) Chứng minh $AC\bot BD$ và $BC \cdot BD = 4R^{2}$. Biết $R = 3\ \text{cm}$ và $\widehat{ABC} = 30^{\circ}$, tính độ dài các đoạn thẳng $AD$ và $BD$.', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$BD = \frac{AB}{\cos 30^{\circ}} = \frac{6}{\frac{\sqrt{3}}{2}} = 4\sqrt{3}\ \left( \text{cm} \right)$.', '$\Delta ABC$ có trung tuyến $CO = R = \frac{AB}{2}$ nên vuông tại $C$, suy ra $AC\bot BD$. (0,5 đ)
$\Delta ABD$ vuông tại $A$, đường cao $AC$: $AB^{2} = BC \cdot BD$, tức $BC \cdot BD = 4R^{2}$. (0,5 đ)
$AD = AB \cdot \tan 30^{\circ} = 6 \cdot \frac{\sqrt{3}}{3} = 2\sqrt{3}\ \left( \text{cm} \right)$. (0,25 đ)
$BD = \frac{AB}{\cos 30^{\circ}} = \frac{6}{\frac{\sqrt{3}}{2}} = 4\sqrt{3}\ \left( \text{cm} \right)$. (0,25 đ)');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 10, 1.5);

  -- 11. Câu IV.3 (1.0 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (9, 'Ôn tập cuối kì I', 3, 'Câu IV. Cho đường tròn $(O;R)$ đường kính $AB$. Kẻ tiếp tuyến $Ax$ của $(O)$. Lấy điểm $C$ trên đường tròn ($C$ khác $A$ và $B$), tia $BC$ cắt $Ax$ tại $D$. Gọi $H$ là trung điểm của $BC$.
3) Gọi $E$ là trung điểm của $AD$. Chứng minh $EC$ là tiếp tuyến của đường tròn $(O)$.', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Chứng minh được: $EC$ là tiếp tuyến của đường tròn $(O)$', '$\Delta ACD$ vuông tại $C$, $CE$ là trung tuyến nên $EC = EA = \frac{AD}{2}$. (0,25 đ)
Xét $\Delta OCE$ và $\Delta OAE$: $OC = OA$, $EC = EA$, $OE$ chung nên $\Delta OCE = \Delta OAE$ (c.c.c). (0,25 đ)
Suy ra $\widehat{OCE} = \widehat{OAE} = 90^{\circ}$. (0,25 đ)
$EC\bot OC$ tại $C \in (O)$ nên $EC$ là tiếp tuyến của $(O)$. (0,25 đ)');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 11, 1.0);

  -- 12. Câu V (0.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (9, 'Ôn tập cuối kì I', 3, 'Câu V. (Giải cờ vua giao hữu) Câu lạc bộ cờ vua của trường có $25$ thành viên. Thầy phụ trách chia các bạn thành hai đội (mỗi đội có ít nhất một bạn) để thi đấu giao hữu: mỗi bạn của đội này đấu đúng một ván với mỗi bạn của đội kia. Hỏi thầy nên chia mỗi đội bao nhiêu bạn để số ván đấu là nhiều nhất? Khi đó có bao nhiêu ván đấu?', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Vì $a + b = 25$ lẻ nên $a - b$ lẻ, suy ra $(a - b)^{2} \geq 1$ và $N \leq \frac{624}{4} = 156$. Dấu “=” khi $|a - b| = 1$, tức hai đội có $12$ và $13$ bạn. Khi đó có nhiều nhất $156$ ván đấu.', 'Gọi số bạn của hai đội là $a,\ b$ ($a,b \in \mathbb{N}^{*}$, $a + b = 25$). Số ván đấu: $N = ab = \frac{(a + b)^{2} - (a - b)^{2}}{4} = \frac{625 - (a - b)^{2}}{4}$. (0,25 đ)
Vì $a + b = 25$ lẻ nên $a - b$ lẻ, suy ra $(a - b)^{2} \geq 1$ và $N \leq \frac{624}{4} = 156$. Dấu “=” khi $|a - b| = 1$, tức hai đội có $12$ và $13$ bạn. Khi đó có nhiều nhất $156$ ván đấu. (0,25 đ)');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 12, 0.5);

end $de$;

-- ---------------------------------------------------------------------
-- Đề ôn tập cuối kì I – Toán 9 – Đề 06
-- ---------------------------------------------------------------------
do $de$
declare de_id bigint; p_id bigint;
begin
  if exists (select 1 from public.de_thi where ten = 'Đề ôn tập cuối kì I – Toán 9 – Đề 06') then
    raise notice 'Bỏ qua (đã có): %', 'Đề ôn tập cuối kì I – Toán 9 – Đề 06';
    return;
  end if;
  insert into public.de_thi (ten, mo_ta, khoi_lop, thoi_gian_phut, danh_muc)
  values ('Đề ôn tập cuối kì I – Toán 9 – Đề 06', '12 ý tự luận (Câu I – V): rút gọn biểu thức, phương trình – hệ phương trình, hệ thức lượng, đường tròn, bài toán thực tế. Điểm mỗi ý theo hướng dẫn chấm.', 9, 90, 'cuoi_ki_1') returning id into de_id;

  -- 1. Câu I.1 (0.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (9, 'Ôn tập cuối kì I', 1, 'Câu I. Cho hai biểu thức $A = \frac{\sqrt{x} - 2}{\sqrt{x} + 1}$ và $B = \frac{2}{\sqrt{x} - 3} + \frac{x - 4\sqrt{x} - 9}{x - 9}$ với $x \geq 0,\ x \neq 9$.
1) Tính giá trị của biểu thức $A$ khi $x = 25$.', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$A = \frac{5 - 2}{5 + 1} = \frac{1}{2}$.', 'Với $x = 25$ (thỏa mãn) ta có $\sqrt{x} = 5$. (0,25 đ)
$A = \frac{5 - 2}{5 + 1} = \frac{1}{2}$. (0,25 đ)');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 1, 0.5);

  -- 2. Câu I.2 (1.0 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (9, 'Ôn tập cuối kì I', 2, 'Câu I. Cho hai biểu thức $A = \frac{\sqrt{x} - 2}{\sqrt{x} + 1}$ và $B = \frac{2}{\sqrt{x} - 3} + \frac{x - 4\sqrt{x} - 9}{x - 9}$ với $x \geq 0,\ x \neq 9$.
2) Chứng minh $B = \frac{\sqrt{x} + 1}{\sqrt{x} + 3}$.', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$B = \frac{\sqrt{x} + 1}{\sqrt{x} + 3}$ (điều phải chứng minh).', '$x - 9 = \left( \sqrt{x} - 3 \right)\left( \sqrt{x} + 3 \right)$; $B = \frac{2\left( \sqrt{x} + 3 \right) + x - 4\sqrt{x} - 9}{\left( \sqrt{x} - 3 \right)\left( \sqrt{x} + 3 \right)}$ (0,25 đ)
$B = \frac{x - 2\sqrt{x} - 3}{\left( \sqrt{x} - 3 \right)\left( \sqrt{x} + 3 \right)}$ (0,25 đ)
$B = \frac{\left( \sqrt{x} - 3 \right)\left( \sqrt{x} + 1 \right)}{\left( \sqrt{x} - 3 \right)\left( \sqrt{x} + 3 \right)}$ (0,25 đ)
$B = \frac{\sqrt{x} + 1}{\sqrt{x} + 3}$ (điều phải chứng minh). (0,25 đ)');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 2, 1.0);

  -- 3. Câu I.3 (0.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (9, 'Ôn tập cuối kì I', 3, 'Câu I. Cho hai biểu thức $A = \frac{\sqrt{x} - 2}{\sqrt{x} + 1}$ và $B = \frac{2}{\sqrt{x} - 3} + \frac{x - 4\sqrt{x} - 9}{x - 9}$ với $x \geq 0,\ x \neq 9$.
3) Đặt $P = A \cdot B$. Tìm tất cả các giá trị của $x$ để $P \leq - \frac{1}{3}$.', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$\Leftrightarrow 4\sqrt{x} \leq 3 \Leftrightarrow x \leq \frac{9}{16}$. Kết hợp điều kiện: $0 \leq x \leq \frac{9}{16}$.', '$P = \frac{\sqrt{x} - 2}{\sqrt{x} + 1} \cdot \frac{\sqrt{x} + 1}{\sqrt{x} + 3} = \frac{\sqrt{x} - 2}{\sqrt{x} + 3}$. Vì $\sqrt{x} + 3 > 0$: $P \leq - \frac{1}{3} \Leftrightarrow 3\left( \sqrt{x} - 2 \right) \leq - \left( \sqrt{x} + 3 \right)$ (0,25 đ)
$\Leftrightarrow 4\sqrt{x} \leq 3 \Leftrightarrow x \leq \frac{9}{16}$. Kết hợp điều kiện: $0 \leq x \leq \frac{9}{16}$. (0,25 đ)');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 3, 0.5);

  -- 4. Câu II.1a (0.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (9, 'Ôn tập cuối kì I', 2, 'Câu II. 1a) Giải phương trình: $\frac{x + 1}{x - 2} - \frac{1}{x} = \frac{6}{x(x - 2)}$', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'phương trình có nghiệm $x = - 2$.', 'ĐKXĐ: $x \neq 0,\ x \neq 2$. Quy đồng, khử mẫu: $x(x + 1) - (x - 2) = 6 \Leftrightarrow x^{2} = 4$ (0,25 đ)
$\Leftrightarrow x = 2$ (loại) hoặc $x = - 2$ (thỏa mãn). Vậy phương trình có nghiệm $x = - 2$. (0,25 đ)');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 4, 0.5);

  -- 5. Câu II.1b (0.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (9, 'Ôn tập cuối kì I', 1, 'Câu II. 1b) Giải bất phương trình: $5 - \frac{x - 3}{2} \geq \frac{x + 1}{3}$.', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'nghiệm của bất phương trình là $x \leq \frac{37}{5}$.', '$\Leftrightarrow 30 - 3(x - 3) \geq 2(x + 1) \Leftrightarrow 39 - 3x \geq 2x + 2$ (0,25 đ)
$\Leftrightarrow 5x \leq 37 \Leftrightarrow x \leq \frac{37}{5}$. Vậy nghiệm của bất phương trình là $x \leq \frac{37}{5}$. (0,25 đ)');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 5, 0.5);

  -- 6. Câu II.2 (1.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (9, 'Ôn tập cuối kì I', 2, 'Câu II. 2) Giải bài toán sau bằng cách lập hệ phương trình:
Một ca nô chạy trên sông. Nếu ca nô xuôi dòng $60\ \text{km}$ và ngược dòng $48\ \text{km}$ thì hết $4$ giờ; nếu ca nô xuôi dòng $90\ \text{km}$ và ngược dòng $36\ \text{km}$ thì hết $4$ giờ $30$ phút. Tính vận tốc riêng của ca nô và vận tốc của dòng nước (biết vận tốc riêng của ca nô và vận tốc dòng nước không đổi).', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'vận tốc riêng của ca nô là $27\ \text{km/h}$, vận tốc dòng nước là $3\ \text{km/h}$.', 'Gọi vận tốc riêng của ca nô là $x$, vận tốc dòng nước là $y$ (km/h; $x > y > 0$). Vận tốc xuôi dòng $x + y$, ngược dòng $x - y$. (0,25 đ)
Theo đề: $\frac{60}{x + y} + \frac{48}{x - y} = 4\quad(1)$ và $\frac{90}{x + y} + \frac{36}{x - y} = \frac{9}{2}\quad(2)$. (0,25 đ)
Đặt $u = \frac{1}{x + y},\ v = \frac{1}{x - y}$: $\left\{ \begin{matrix} 60u + 48v = 4 \\ 90u + 36v = \frac{9}{2} \end{matrix} \right.$. (0,25 đ)
Giải được $u = \frac{1}{30},\ v = \frac{1}{24}$, suy ra $\left\{ \begin{matrix} x + y = 30 \\ x - y = 24 \end{matrix} \right.$. (0,25 đ)
$\Rightarrow x = 27,\ y = 3$ (thỏa mãn). (0,25 đ)
Vậy vận tốc riêng của ca nô là $27\ \text{km/h}$, vận tốc dòng nước là $3\ \text{km/h}$. (0,25 đ)');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 6, 1.5);

  -- 7. Câu III.1 (0.75 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (9, 'Ôn tập cuối kì I', 2, 'Câu III. Một cầu trượt ở khu vui chơi có thang leo dài $2\ \text{m}$ nghiêng với mặt đất góc $65^{\circ}$ và máng trượt thẳng dài $4\ \text{m}$; đỉnh thang và đầu trên của máng trượt cùng ở một độ cao $h$ (Hình 1).
1) Tính độ cao $h$ của cầu trượt (làm tròn kết quả đến hàng phần trăm của mét).', 'tu_luan', null, 'anh hinh-de/cki-9-06-cau3.png', null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$\approx 1{,}81\ \left( \text{m} \right)$.', 'Gọi $A$ là chân thang, $T$ là đỉnh, $K$ là hình chiếu của $T$ trên mặt đất. $\Delta AKT$ vuông tại $K$, $AT = 2\ \text{m}$, $\widehat{TAK} = 65^{\circ}$. (0,25 đ)
$h = TK = AT \cdot \sin 65^{\circ} = 2\sin 65^{\circ}$ (0,25 đ)
$\approx 1{,}81\ \left( \text{m} \right)$. (0,25 đ)');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 7, 0.75);

  -- 8. Câu III.2 (0.75 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (9, 'Ôn tập cuối kì I', 2, 'Câu III. Một cầu trượt ở khu vui chơi có thang leo dài $2\ \text{m}$ nghiêng với mặt đất góc $65^{\circ}$ và máng trượt thẳng dài $4\ \text{m}$; đỉnh thang và đầu trên của máng trượt cùng ở một độ cao $h$ (Hình 1).
2) Tính góc $\beta$ tạo bởi máng trượt và mặt đất (làm tròn đến độ) và khoảng cách giữa chân thang leo và chân máng trượt (làm tròn kết quả đến hàng phần trăm của mét).', 'tu_luan', null, 'anh hinh-de/cki-9-06-cau3.png', null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Khoảng cách giữa chân thang và chân máng trượt: $AC = AK + KC \approx 4{,}41\ \left( \text{m} \right)$.', 'Gọi $C$ là chân máng trượt: $\sin\beta = \frac{TK}{TC} = \frac{2\sin 65^{\circ}}{4} \approx 0{,}453 \Rightarrow \beta \approx 27^{\circ}$. (0,25 đ)
$AK = 2\cos 65^{\circ} \approx 0{,}85\ \left( \text{m} \right)$; $KC = \sqrt{TC^{2} - TK^{2}} = \sqrt{16 - \left( 2\sin 65^{\circ} \right)^{2}} \approx 3{,}57\ \left( \text{m} \right)$. (0,25 đ)
Khoảng cách giữa chân thang và chân máng trượt: $AC = AK + KC \approx 4{,}41\ \left( \text{m} \right)$. (0,25 đ)');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 8, 0.75);

  -- 9. Câu IV.1 (1.0 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (9, 'Ôn tập cuối kì I', 2, 'Câu IV. Cho đường tròn $(O)$ đường kính $BC$. Lấy điểm $A$ trên đường tròn ($AB < AC$), kẻ $AH\bot BC$ ($H \in BC$). Gọi $E,\ F$ lần lượt là hình chiếu vuông góc của $H$ trên $AB$ và $AC$.
1) Chứng minh bốn điểm $A,\ E,\ H,\ F$ cùng thuộc một đường tròn.', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Chứng minh được: bốn điểm $A,\ E,\ H,\ F$ cùng thuộc một đường tròn', 'Vẽ hình đúng đến ý 1. (0,25 đ)
$E,\ F$ là hình chiếu của $H$ trên $AB,\ AC$ nên $\widehat{AEH} = \widehat{AFH} = 90^{\circ}$. (0,25 đ)
Gọi $I$ là trung điểm $AH$: trong hai tam giác vuông $AEH,\ AFH$ có $IA = IE = IH = IF = \frac{AH}{2}$. (0,25 đ)
Vậy $A,\ E,\ H,\ F$ cùng thuộc đường tròn đường kính $AH$. (0,25 đ)');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 9, 1.0);

  -- 10. Câu IV.2 (1.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (9, 'Ôn tập cuối kì I', 2, 'Câu IV. Cho đường tròn $(O)$ đường kính $BC$. Lấy điểm $A$ trên đường tròn ($AB < AC$), kẻ $AH\bot BC$ ($H \in BC$). Gọi $E,\ F$ lần lượt là hình chiếu vuông góc của $H$ trên $AB$ và $AC$.
2) Chứng minh $\widehat{BAC} = 90^{\circ}$, tứ giác $AEHF$ là hình chữ nhật và $AE \cdot AB = AF \cdot AC$. Biết $BH = 4\ \text{cm}$, $CH = 9\ \text{cm}$, tính độ dài đoạn thẳng $EF$.', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$AE \cdot AB = AF \cdot AC$.', '$\Delta ABC$ có trung tuyến $AO = \frac{BC}{2}$ nên $\widehat{BAC} = 90^{\circ}$. (0,25 đ)
Tứ giác $AEHF$ có ba góc vuông nên là hình chữ nhật. (0,25 đ)
$\Delta AHB$ vuông tại $H$, đường cao $HE$: $AH^{2} = AE \cdot AB$; tương tự $AH^{2} = AF \cdot AC$. Vậy $AE \cdot AB = AF \cdot AC$. (0,5 đ)
$\Delta ABC$ vuông tại $A$, đường cao $AH$: $AH^{2} = BH \cdot CH = 36 \Rightarrow AH = 6\ \text{cm}$. (0,25 đ)
$AEHF$ là hình chữ nhật nên $EF = AH = 6\ \text{cm}$. (0,25 đ)');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 10, 1.5);

  -- 11. Câu IV.3 (1.0 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (9, 'Ôn tập cuối kì I', 3, 'Câu IV. Cho đường tròn $(O)$ đường kính $BC$. Lấy điểm $A$ trên đường tròn ($AB < AC$), kẻ $AH\bot BC$ ($H \in BC$). Gọi $E,\ F$ lần lượt là hình chiếu vuông góc của $H$ trên $AB$ và $AC$.
3) Chứng minh $OA\bot EF$.', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Chứng minh được: $OA\bot EF$', 'Gọi $K$ là giao điểm của $EF$ và $OA$, $I$ là giao điểm hai đường chéo của hình chữ nhật $AEHF$. Có $IA = IE$ nên $\widehat{AEF} = \widehat{EAH}$, tức $\widehat{AEK} = \widehat{BAH}$. (0,25 đ)
$\widehat{BAH} = \widehat{ACB}$ (cùng phụ với $\widehat{ABC}$). (0,25 đ)
$OA = OC$ nên $\widehat{OAC} = \widehat{OCA} = \widehat{ACB}$. Do đó $\widehat{AEK} = \widehat{OAC}$. (0,25 đ)
$\widehat{AEK} + \widehat{EAK} = \widehat{OAC} + \widehat{BAO} = \widehat{BAC} = 90^{\circ} \Rightarrow \widehat{AKE} = 90^{\circ}$. Vậy $OA\bot EF$. (0,25 đ)');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 11, 1.0);

  -- 12. Câu V (0.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (9, 'Ôn tập cuối kì I', 3, 'Câu V. (Cánh buồm) Một cánh buồm có dạng tam giác vuông, cạnh huyền dài $10\ \text{m}$; một cạnh góc vuông của cánh buồm được buộc dọc theo cột buồm. Vì lí do kĩ thuật, cạnh buộc dọc cột buồm phải dài ít nhất $8\ \text{m}$. Hỏi diện tích cánh buồm lớn nhất bằng bao nhiêu? Khi đó các cạnh góc vuông dài bao nhiêu mét?', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'diện tích lớn nhất là $24\ \text{m}^{2}$, cạnh dọc cột buồm $8\ \text{m}$, cạnh còn lại $6\ \text{m}$. (Nếu học sinh chỉ dùng $ab \leq \frac{a^{2} + b^{2}}{2}$ được $S \leq 25$ mà không xét điều kiện $a \geq 8$ thì không cho điểm phần này.)', 'Gọi cạnh dọc cột buồm là $a$, cạnh góc vuông còn lại là $b$ (m), $8 \leq a < 10$, $a^{2} + b^{2} = 100$. Diện tích $S = \frac{ab}{2}$ và $a^{2}b^{2} = a^{2}\left( 100 - a^{2} \right)$.
$a^{2}\left( 100 - a^{2} \right) - 64 \cdot 36 = - \left( a^{2} - 64 \right)\left( a^{2} - 36 \right) \leq 0$ vì $a^{2} \geq 64 > 36$. (0,25 đ)
Suy ra $a^{2}b^{2} \leq 2304 \Rightarrow ab \leq 48 \Rightarrow S \leq 24$. Dấu “=” khi $a = 8,\ b = 6$. Vậy diện tích lớn nhất là $24\ \text{m}^{2}$, cạnh dọc cột buồm $8\ \text{m}$, cạnh còn lại $6\ \text{m}$. (Nếu học sinh chỉ dùng $ab \leq \frac{a^{2} + b^{2}}{2}$ được $S \leq 25$ mà không xét điều kiện $a \geq 8$ thì không cho điểm phần này.) (0,25 đ)');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 12, 0.5);

end $de$;

-- ---------------------------------------------------------------------
-- Đề ôn tập cuối kì I – Toán 9 – Đề 07
-- ---------------------------------------------------------------------
do $de$
declare de_id bigint; p_id bigint;
begin
  if exists (select 1 from public.de_thi where ten = 'Đề ôn tập cuối kì I – Toán 9 – Đề 07') then
    raise notice 'Bỏ qua (đã có): %', 'Đề ôn tập cuối kì I – Toán 9 – Đề 07';
    return;
  end if;
  insert into public.de_thi (ten, mo_ta, khoi_lop, thoi_gian_phut, danh_muc)
  values ('Đề ôn tập cuối kì I – Toán 9 – Đề 07', '12 ý tự luận (Câu I – V): rút gọn biểu thức, phương trình – hệ phương trình, hệ thức lượng, đường tròn, bài toán thực tế. Điểm mỗi ý theo hướng dẫn chấm.', 9, 90, 'cuoi_ki_1') returning id into de_id;

  -- 1. Câu I.1 (0.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (9, 'Ôn tập cuối kì I', 1, 'Câu I. Cho hai biểu thức $A = \frac{2\sqrt{x}}{\sqrt{x} - 2}$ và $B = \frac{\sqrt{x}}{\sqrt{x} - 2} - \frac{7\sqrt{x} - 4}{x + \sqrt{x} - 6}$ với $x \geq 0,\ x \neq 4$.
1) Tính giá trị của biểu thức $A$ khi $x = 9$.', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$A = \frac{2 \cdot 3}{3 - 2} = 6$.', 'Với $x = 9$ (thỏa mãn) ta có $\sqrt{x} = 3$. (0,25 đ)
$A = \frac{2 \cdot 3}{3 - 2} = 6$. (0,25 đ)');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 1, 0.5);

  -- 2. Câu I.2 (1.0 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (9, 'Ôn tập cuối kì I', 2, 'Câu I. Cho hai biểu thức $A = \frac{2\sqrt{x}}{\sqrt{x} - 2}$ và $B = \frac{\sqrt{x}}{\sqrt{x} - 2} - \frac{7\sqrt{x} - 4}{x + \sqrt{x} - 6}$ với $x \geq 0,\ x \neq 4$.
2) Chứng minh $B = \frac{\sqrt{x} - 2}{\sqrt{x} + 3}$.', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$B = \frac{\sqrt{x} - 2}{\sqrt{x} + 3}$ (điều phải chứng minh).', '$x + \sqrt{x} - 6 = \left( \sqrt{x} - 2 \right)\left( \sqrt{x} + 3 \right)$; $B = \frac{\sqrt{x}\left( \sqrt{x} + 3 \right) - 7\sqrt{x} + 4}{\left( \sqrt{x} - 2 \right)\left( \sqrt{x} + 3 \right)}$ (0,25 đ)
$B = \frac{x - 4\sqrt{x} + 4}{\left( \sqrt{x} - 2 \right)\left( \sqrt{x} + 3 \right)}$ (0,25 đ)
$B = \frac{\left( \sqrt{x} - 2 \right)^{2}}{\left( \sqrt{x} - 2 \right)\left( \sqrt{x} + 3 \right)}$ (0,25 đ)
$B = \frac{\sqrt{x} - 2}{\sqrt{x} + 3}$ (điều phải chứng minh). (0,25 đ)');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 2, 1.0);

  -- 3. Câu I.3 (0.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (9, 'Ôn tập cuối kì I', 3, 'Câu I. Cho hai biểu thức $A = \frac{2\sqrt{x}}{\sqrt{x} - 2}$ và $B = \frac{\sqrt{x}}{\sqrt{x} - 2} - \frac{7\sqrt{x} - 4}{x + \sqrt{x} - 6}$ với $x \geq 0,\ x \neq 4$.
3) Đặt $P = A \cdot B$. Tìm số nguyên $x$ lớn nhất để $P < 1$.', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Kết hợp $x \geq 0,\ x \neq 4$, $x$ nguyên: số nguyên $x$ lớn nhất cần tìm là $x = 8$.', '$P = A \cdot B = \frac{2\sqrt{x}}{\sqrt{x} + 3}$. Vì $\sqrt{x} + 3 > 0$: $P < 1 \Leftrightarrow 2\sqrt{x} < \sqrt{x} + 3 \Leftrightarrow \sqrt{x} < 3 \Leftrightarrow x < 9$. (0,25 đ)
Kết hợp $x \geq 0,\ x \neq 4$, $x$ nguyên: số nguyên $x$ lớn nhất cần tìm là $x = 8$. (0,25 đ)');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 3, 0.5);

  -- 4. Câu II.1a (0.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (9, 'Ôn tập cuối kì I', 2, 'Câu II. 1a) Giải phương trình: $\frac{x + 4}{x + 1} + \frac{x}{x - 1} = \frac{2x^{2} + 4}{x^{2} - 1}$', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'phương trình có nghiệm $x = 2$.', 'ĐKXĐ: $x \neq \pm 1$. Quy đồng, khử mẫu: $(x + 4)(x - 1) + x(x + 1) = 2x^{2} + 4 \Leftrightarrow 4x - 4 = 4$ (0,25 đ)
$\Leftrightarrow x = 2$ (thỏa mãn). Vậy phương trình có nghiệm $x = 2$. (0,25 đ)');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 4, 0.5);

  -- 5. Câu II.1b (0.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (9, 'Ôn tập cuối kì I', 1, 'Câu II. 1b) Giải bất phương trình: $\frac{x - 3}{5} + 1 > \frac{x + 1}{2}$.', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$\Leftrightarrow - 3x > 1 \Leftrightarrow x < - \frac{1}{3}$.', '$\Leftrightarrow 2(x - 3) + 10 > 5(x + 1) \Leftrightarrow 2x + 4 > 5x + 5$ (0,25 đ)
$\Leftrightarrow - 3x > 1 \Leftrightarrow x < - \frac{1}{3}$. (0,25 đ)');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 5, 0.5);

  -- 6. Câu II.2 (1.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (9, 'Ôn tập cuối kì I', 2, 'Câu II. 2) Giải bài toán sau bằng cách lập hệ phương trình:
Tìm một số tự nhiên có hai chữ số, biết tổng hai chữ số của nó bằng $11$ và nếu đổi chỗ hai chữ số cho nhau thì được số mới lớn hơn số ban đầu $27$ đơn vị.', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'số cần tìm là $47$.', 'Gọi chữ số hàng chục là $a$, chữ số hàng đơn vị là $b$ ($a,b \in \mathbb{N}$; $1 \leq a \leq 9$; $1 \leq b \leq 9$). Số cần tìm là $\overline{ab} = 10a + b$. (0,25 đ)
Tổng hai chữ số bằng $11$: $a + b = 11\quad(1)$. (0,25 đ)
Số mới $\overline{ba} = 10b + a$; theo đề: $(10b + a) - (10a + b) = 27 \Leftrightarrow b - a = 3\quad(2)$. (0,25 đ)
Từ (1), (2): $\left\{ \begin{matrix} a + b = 11 \\ b - a = 3 \end{matrix} \right.$. Cộng vế theo vế: $2b = 14$. (0,25 đ)
$\Rightarrow b = 7,\ a = 4$ (thỏa mãn). (0,25 đ)
Vậy số cần tìm là $47$. (0,25 đ)');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 6, 1.5);

  -- 7. Câu III.1 (0.75 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (9, 'Ôn tập cuối kì I', 2, 'Câu III. Một vòng quay khổng lồ có dạng đường tròn tâm $O$, đường kính $100\ \text{m}$, điểm thấp nhất của vòng quay cách mặt đất $5\ \text{m}$. Vòng quay quay đều, mỗi vòng hết $15$ phút. Một cabin xuất phát từ vị trí thấp nhất $P$ (Hình 1).
1) Tính quãng đường cabin đi được sau một vòng quay và sau $5$ phút kể từ lúc xuất phát (làm tròn kết quả đến hàng phần mười của mét).', 'tu_luan', null, 'anh hinh-de/cki-9-07-cau3.png', null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Quãng đường: $\frac{100\pi}{3} \approx 104{,}7\ \left( \text{m} \right)$.', 'Bán kính vòng quay $R = 50\ \text{m}$. Quãng đường một vòng: $C = 2\pi R = 100\pi \approx 314{,}2\ \left( \text{m} \right)$. (0,25 đ)
Quay đều, $5$ phút bằng $\frac{5}{15} = \frac{1}{3}$ thời gian một vòng nên cabin quay được cung $120^{\circ}$. (0,25 đ)
Quãng đường: $\frac{100\pi}{3} \approx 104{,}7\ \left( \text{m} \right)$. (0,25 đ)');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 7, 0.75);

  -- 8. Câu III.2 (0.75 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (9, 'Ôn tập cuối kì I', 2, 'Câu III. Một vòng quay khổng lồ có dạng đường tròn tâm $O$, đường kính $100\ \text{m}$, điểm thấp nhất của vòng quay cách mặt đất $5\ \text{m}$. Vòng quay quay đều, mỗi vòng hết $15$ phút. Một cabin xuất phát từ vị trí thấp nhất $P$ (Hình 1).
2) Sau $5$ phút, cabin ở vị trí $Q$. Tính độ cao của cabin so với mặt đất khi đó. Trong một vòng quay, cabin ở độ cao trên $80\ \text{m}$ trong bao nhiêu phút?', 'tu_luan', null, 'anh hinh-de/cki-9-07-cau3.png', null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Cabin cao trên $80\ \text{m}$ khi bán kính $OQ$ lệch với tia thẳng đứng hướng lên dưới $60^{\circ}$, ứng với cung $120^{\circ} = \frac{1}{3}$ vòng, tức $5$ phút.', 'Sau $5$ phút, $\widehat{POQ} = 120^{\circ}$ nên $OQ$ tạo với tia thẳng đứng hướng lên góc $60^{\circ}$. Gọi $K$ là hình chiếu của $Q$ lên đường thẳng đứng qua $O$: $OK = 50\cos 60^{\circ} = 25\ \left( \text{m} \right)$. (0,25 đ)
Tâm $O$ cách mặt đất $5 + 50 = 55\ \left( \text{m} \right)$, nên cabin ở độ cao $55 + 25 = 80\ \left( \text{m} \right)$. (0,25 đ)
Cabin cao trên $80\ \text{m}$ khi bán kính $OQ$ lệch với tia thẳng đứng hướng lên dưới $60^{\circ}$, ứng với cung $120^{\circ} = \frac{1}{3}$ vòng, tức $5$ phút. (0,25 đ)');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 8, 0.75);

  -- 9. Câu IV.1 (1.0 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (9, 'Ôn tập cuối kì I', 2, 'Câu IV. Cho tam giác $ABC$ vuông tại $A$ ($AB < AC$), đường cao $AH$. Vẽ đường tròn $(A;AH)$. Từ $B$ và $C$ kẻ các tiếp tuyến $BD,\ CE$ với đường tròn $(A)$ ($D,\ E$ là các tiếp điểm khác $H$).
1) Chứng minh bốn điểm $A,\ H,\ B,\ D$ cùng thuộc một đường tròn.', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Chứng minh được: bốn điểm $A,\ H,\ B,\ D$ cùng thuộc một đường tròn', 'Vẽ hình đúng đến ý 1. (0,25 đ)
$AH\bot BC$ nên $\widehat{AHB} = 90^{\circ}$; $BD$ là tiếp tuyến của $(A)$ tại $D$ nên $\widehat{ADB} = 90^{\circ}$. (0,25 đ)
Gọi $J$ là trung điểm $AB$: $JA = JH = JB = JD = \frac{AB}{2}$ (trung tuyến ứng với cạnh huyền). (0,25 đ)
Vậy $A,\ H,\ B,\ D$ cùng thuộc đường tròn đường kính $AB$. (0,25 đ)');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 9, 1.0);

  -- 10. Câu IV.2 (1.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (9, 'Ôn tập cuối kì I', 2, 'Câu IV. Cho tam giác $ABC$ vuông tại $A$ ($AB < AC$), đường cao $AH$. Vẽ đường tròn $(A;AH)$. Từ $B$ và $C$ kẻ các tiếp tuyến $BD,\ CE$ với đường tròn $(A)$ ($D,\ E$ là các tiếp điểm khác $H$).
2) Chứng minh $BD + CE = BC$ và ba điểm $D,\ A,\ E$ thẳng hàng. Biết $AB = 6\ \text{cm}$, $AC = 8\ \text{cm}$, tính độ dài $BD$ và $CE$.', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$D,\ A,\ E$ thẳng hàng.', '$BC\bot AH$ tại $H \in (A)$ nên $BC$ là tiếp tuyến của $(A)$. Theo tính chất hai tiếp tuyến cắt nhau: $BD = BH,\ CE = CH$. (0,25 đ)
Do đó $BD + CE = BH + CH = BC$. (0,25 đ)
$AB$ là tia phân giác của $\widehat{DAH}$, $AC$ là tia phân giác của $\widehat{HAE}$ nên $\widehat{DAE} = 2\left( \widehat{BAH} + \widehat{HAC} \right) = 2 \cdot 90^{\circ} = 180^{\circ}$. (0,25 đ)
Vậy $D,\ A,\ E$ thẳng hàng. (0,25 đ)
$BC = \sqrt{6^{2} + 8^{2}} = 10\ \text{cm}$; $AB^{2} = BH \cdot BC \Rightarrow BH = 3{,}6\ \text{cm}$. (0,25 đ)
$BD = BH = 3{,}6\ \text{cm}$; $CE = CH = 10 - 3{,}6 = 6{,}4\ \text{cm}$. (0,25 đ)');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 10, 1.5);

  -- 11. Câu IV.3 (1.0 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (9, 'Ôn tập cuối kì I', 3, 'Câu IV. Cho tam giác $ABC$ vuông tại $A$ ($AB < AC$), đường cao $AH$. Vẽ đường tròn $(A;AH)$. Từ $B$ và $C$ kẻ các tiếp tuyến $BD,\ CE$ với đường tròn $(A)$ ($D,\ E$ là các tiếp điểm khác $H$).
3) Gọi $M$ là trung điểm của $BC$. Chứng minh $DE$ là tiếp tuyến của đường tròn đường kính $BC$.', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Chứng minh được: $DE$ là tiếp tuyến của đường tròn đường kính $BC$', '$BD\bot DE$, $CE\bot DE$ nên $BD \parallel CE$, tứ giác $BDEC$ là hình thang; $AD = AE$ nên $A$ là trung điểm $DE$. (0,25 đ)
$AM$ là đường trung bình của hình thang $BDEC$ nên $AM \parallel BD$, suy ra $AM\bot DE$. (0,25 đ)
$\Delta ABC$ vuông tại $A$ nên $MA = \frac{BC}{2}$, tức $A$ thuộc đường tròn đường kính $BC$. (0,25 đ)
$DE\bot MA$ tại $A$ thuộc đường tròn $\left( M;\frac{BC}{2} \right)$ nên $DE$ là tiếp tuyến của đường tròn đường kính $BC$. (0,25 đ)');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 11, 1.0);

  -- 12. Câu V (0.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (9, 'Ôn tập cuối kì I', 3, 'Câu V. (Khu trưng bày thảm) Một bảo tàng muốn ghép $60$ tấm thảm hình vuông cạnh $1\ \text{m}$ (không cắt tấm nào) thành một khu trưng bày hình chữ nhật kín, rồi gắn dây đèn LED viền quanh khu trưng bày. Hỏi phải ghép khu trưng bày có kích thước như thế nào để dây đèn LED cần dùng là ngắn nhất?', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'khu trưng bày có kích thước $6\ \text{m} \times 10\ \text{m}$, dây đèn ngắn nhất dài $32\ \text{m}$.', 'Gọi kích thước khu trưng bày là $a,\ b$ (m), $a,b \in \mathbb{N}^{*}$, $ab = 60$. Độ dài dây đèn là chu vi $2(a + b)$.
$a + b \geq 2\sqrt{ab} = 2\sqrt{60} = \sqrt{240} > \sqrt{225} = 15$. Vì $a + b$ nguyên nên $a + b \geq 16$. (0,25 đ)
$a + b = 16$ và $ab = 60$ đạt được với $a = 6,\ b = 10$. Vậy khu trưng bày có kích thước $6\ \text{m} \times 10\ \text{m}$, dây đèn ngắn nhất dài $32\ \text{m}$. (0,25 đ)');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 12, 0.5);

end $de$;

-- ---------------------------------------------------------------------
-- Đề ôn tập cuối kì I – Toán 9 – Đề 08
-- ---------------------------------------------------------------------
do $de$
declare de_id bigint; p_id bigint;
begin
  if exists (select 1 from public.de_thi where ten = 'Đề ôn tập cuối kì I – Toán 9 – Đề 08') then
    raise notice 'Bỏ qua (đã có): %', 'Đề ôn tập cuối kì I – Toán 9 – Đề 08';
    return;
  end if;
  insert into public.de_thi (ten, mo_ta, khoi_lop, thoi_gian_phut, danh_muc)
  values ('Đề ôn tập cuối kì I – Toán 9 – Đề 08', '12 ý tự luận (Câu I – V): rút gọn biểu thức, phương trình – hệ phương trình, hệ thức lượng, đường tròn, bài toán thực tế. Điểm mỗi ý theo hướng dẫn chấm.', 9, 90, 'cuoi_ki_1') returning id into de_id;

  -- 1. Câu I.1 (0.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (9, 'Ôn tập cuối kì I', 1, 'Câu I. Cho hai biểu thức $A = \frac{x + 16}{\sqrt{x} + 2}$ và $B = \frac{1}{\sqrt{x} - 1} + \frac{x - 5}{x + 2\sqrt{x} - 3}$ với $x \geq 0,\ x \neq 1$.
1) Tính giá trị của biểu thức $A$ khi $x = 9$.', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$A = \frac{9 + 16}{3 + 2} = 5$.', 'Với $x = 9$ (thỏa mãn) ta có $\sqrt{x} = 3$. (0,25 đ)
$A = \frac{9 + 16}{3 + 2} = 5$. (0,25 đ)');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 1, 0.5);

  -- 2. Câu I.2 (1.0 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (9, 'Ôn tập cuối kì I', 2, 'Câu I. Cho hai biểu thức $A = \frac{x + 16}{\sqrt{x} + 2}$ và $B = \frac{1}{\sqrt{x} - 1} + \frac{x - 5}{x + 2\sqrt{x} - 3}$ với $x \geq 0,\ x \neq 1$.
2) Chứng minh $B = \frac{\sqrt{x} + 2}{\sqrt{x} + 3}$.', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$B = \frac{\sqrt{x} + 2}{\sqrt{x} + 3}$ (điều phải chứng minh).', '$x + 2\sqrt{x} - 3 = \left( \sqrt{x} - 1 \right)\left( \sqrt{x} + 3 \right)$; $B = \frac{\sqrt{x} + 3 + x - 5}{\left( \sqrt{x} - 1 \right)\left( \sqrt{x} + 3 \right)}$ (0,25 đ)
$B = \frac{x + \sqrt{x} - 2}{\left( \sqrt{x} - 1 \right)\left( \sqrt{x} + 3 \right)}$ (0,25 đ)
$B = \frac{\left( \sqrt{x} - 1 \right)\left( \sqrt{x} + 2 \right)}{\left( \sqrt{x} - 1 \right)\left( \sqrt{x} + 3 \right)}$ (0,25 đ)
$B = \frac{\sqrt{x} + 2}{\sqrt{x} + 3}$ (điều phải chứng minh). (0,25 đ)');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 2, 1.0);

  -- 3. Câu I.3 (0.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (9, 'Ôn tập cuối kì I', 3, 'Câu I. Cho hai biểu thức $A = \frac{x + 16}{\sqrt{x} + 2}$ và $B = \frac{1}{\sqrt{x} - 1} + \frac{x - 5}{x + 2\sqrt{x} - 3}$ với $x \geq 0,\ x \neq 1$.
3) Đặt $P = A \cdot B$. Tìm giá trị nhỏ nhất của $P$.', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$\min P = 4$ khi $x = 4$.', '$P = \frac{x + 16}{\sqrt{x} + 3} = \frac{\left( \sqrt{x} + 3 \right)^{2} - 6\left( \sqrt{x} + 3 \right) + 25}{\sqrt{x} + 3} = \left( \sqrt{x} + 3 \right) + \frac{25}{\sqrt{x} + 3} - 6$. (0,25 đ)
Áp dụng $a + b \geq 2\sqrt{ab}$ với $a,b > 0$: $P \geq 2 \cdot 5 - 6 = 4$. Dấu “=” khi $\sqrt{x} + 3 = 5 \Leftrightarrow x = 4$ (thỏa mãn). Vậy $\min P = 4$ khi $x = 4$. (0,25 đ)');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 3, 0.5);

  -- 4. Câu II.1a (0.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (9, 'Ôn tập cuối kì I', 2, 'Câu II. 1a) Giải phương trình: $\frac{x + 2}{x - 2} - \frac{2}{x^{2} - 2x} = \frac{1}{x}$', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'phương trình có nghiệm $x = - 1$.', 'ĐKXĐ: $x \neq 0,\ x \neq 2$. Quy đồng, khử mẫu: $x(x + 2) - 2 = x - 2 \Leftrightarrow x^{2} + x = 0$ (0,25 đ)
$\Leftrightarrow x(x + 1) = 0 \Leftrightarrow x = 0$ (loại) hoặc $x = - 1$ (thỏa mãn). Vậy phương trình có nghiệm $x = - 1$. (0,25 đ)');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 4, 0.5);

  -- 5. Câu II.1b (0.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (9, 'Ôn tập cuối kì I', 1, 'Câu II. 1b) Giải bất phương trình: $\frac{4x - 1}{3} - \frac{x - 3}{2} \leq 1$.', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$\Leftrightarrow x \leq - \frac{1}{5}$.', '$\Leftrightarrow 2(4x - 1) - 3(x - 3) \leq 6 \Leftrightarrow 5x + 7 \leq 6$ (0,25 đ)
$\Leftrightarrow x \leq - \frac{1}{5}$. (0,25 đ)');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 5, 0.5);

  -- 6. Câu II.2 (1.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (9, 'Ôn tập cuối kì I', 2, 'Câu II. 2) Giải bài toán sau bằng cách lập hệ phương trình:
Hai người thợ cùng làm một công việc thì sau $16$ ngày xong. Nếu người thứ nhất làm $3$ ngày và người thứ hai làm $6$ ngày thì hoàn thành $25\%$ công việc. Hỏi nếu làm riêng thì mỗi người hoàn thành công việc đó trong bao nhiêu ngày?', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'người I làm riêng xong trong $24$ ngày, người II trong $48$ ngày.', 'Gọi thời gian người I, người II làm riêng xong công việc lần lượt là $x,\ y$ (ngày; $x,y > 16$). (0,25 đ)
Một ngày cả hai làm được $\frac{1}{16}$ công việc: $\frac{1}{x} + \frac{1}{y} = \frac{1}{16}\quad(1)$. (0,25 đ)
Theo đề: $\frac{3}{x} + \frac{6}{y} = \frac{1}{4}\quad(2)$. (0,25 đ)
Đặt $u = \frac{1}{x},\ v = \frac{1}{y}$: $\left\{ \begin{matrix} u + v = \frac{1}{16} \\ 3u + 6v = \frac{1}{4} \end{matrix} \right.$$\Rightarrow 3v = \frac{1}{4} - \frac{3}{16} = \frac{1}{16} \Rightarrow v = \frac{1}{48},\ u = \frac{1}{24}$. (0,25 đ)
Suy ra $x = 24,\ y = 48$ (thỏa mãn). (0,25 đ)
Vậy người I làm riêng xong trong $24$ ngày, người II trong $48$ ngày. (0,25 đ)');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 6, 1.5);

  -- 7. Câu III.1 (0.75 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (9, 'Ôn tập cuối kì I', 2, 'Câu III. Một cột điện được giữ thẳng đứng bằng một sợi dây néo căng thẳng, một đầu buộc vào cột ở độ cao $6\ \text{m}$, đầu kia cố định xuống mặt đất; dây néo tạo với mặt đất góc $62^{\circ}$ (Hình 1).
1) Tính chiều dài dây néo và khoảng cách từ chân dây néo đến chân cột điện (làm tròn kết quả đến hàng phần trăm của mét).', 'tu_luan', null, 'anh hinh-de/cki-9-08-cau3.png', null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$AB = \frac{AC}{\tan 62^{\circ}} \approx 3{,}19\ \left( \text{m} \right)$.', 'Gọi $A$ là chân cột, $C$ là điểm buộc dây, $B$ là chân dây néo. $\Delta ABC$ vuông tại $A$, $AC = 6\ \text{m}$, $\widehat{ABC} = 62^{\circ}$. (0,25 đ)
Chiều dài dây: $BC = \frac{AC}{\sin 62^{\circ}} = \frac{6}{\sin 62^{\circ}} \approx 6{,}80\ \left( \text{m} \right)$. (0,25 đ)
$AB = \frac{AC}{\tan 62^{\circ}} \approx 3{,}19\ \left( \text{m} \right)$. (0,25 đ)');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 7, 0.75);

  -- 8. Câu III.2 (0.75 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (9, 'Ôn tập cuối kì I', 2, 'Câu III. Một cột điện được giữ thẳng đứng bằng một sợi dây néo căng thẳng, một đầu buộc vào cột ở độ cao $6\ \text{m}$, đầu kia cố định xuống mặt đất; dây néo tạo với mặt đất góc $62^{\circ}$ (Hình 1).
2) Do mở rộng vỉa hè, chân dây néo chỉ được đặt cách chân cột tối đa $2{,}5\ \text{m}$. Nếu giữ nguyên chiều dài dây và đặt chân dây cách chân cột đúng $2{,}5\ \text{m}$ thì phải buộc dây ở độ cao bao nhiêu mét (làm tròn đến hàng phần trăm) và khi đó dây tạo với mặt đất góc bao nhiêu độ (làm tròn đến độ)?', 'tu_luan', null, 'anh hinh-de/cki-9-08-cau3.png', null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$\cos\widehat{AB^{\prime}C^{\prime}} = \frac{2{,}5}{6{,}795} \approx 0{,}368 \Rightarrow \widehat{AB^{\prime}C^{\prime}} \approx 68^{\circ}$.', 'Khi $AB^{\prime} = 2{,}5\ \text{m}$, dây vẫn dài $BC \approx 6{,}795\ \text{m}$: độ cao điểm buộc $AC^{\prime} = \sqrt{6{,}795^{2} - 2{,}5^{2}}$ (0,25 đ)
$\approx 6{,}32\ \left( \text{m} \right)$. (0,25 đ)
$\cos\widehat{AB^{\prime}C^{\prime}} = \frac{2{,}5}{6{,}795} \approx 0{,}368 \Rightarrow \widehat{AB^{\prime}C^{\prime}} \approx 68^{\circ}$. (0,25 đ)');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 8, 0.75);

  -- 9. Câu IV.1 (1.0 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (9, 'Ôn tập cuối kì I', 2, 'Câu IV. Cho đường tròn $(O;R)$ và dây $BC$ không đi qua tâm. Lấy điểm $A$ trên tia đối của tia $BC$. Từ $A$ kẻ các tiếp tuyến $AM,\ AN$ với $(O)$ ($M,\ N$ là các tiếp điểm). Gọi $I$ là trung điểm của $BC$; đoạn $MN$ cắt $AO$ tại $H$ và cắt $BC$ tại $K$.
1) Chứng minh bốn điểm $A,\ M,\ O,\ I$ cùng thuộc một đường tròn.', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Chứng minh được: bốn điểm $A,\ M,\ O,\ I$ cùng thuộc một đường tròn', 'Vẽ hình đúng đến ý 1. (0,25 đ)
$AM$ là tiếp tuyến nên $\widehat{AMO} = 90^{\circ}$; $I$ là trung điểm dây $BC$ không qua tâm nên $OI\bot BC$, tức $\widehat{AIO} = 90^{\circ}$. (0,25 đ)
Gọi $J$ là trung điểm $AO$: $JA = JM = JO = JI = \frac{AO}{2}$ (trung tuyến ứng với cạnh huyền). (0,25 đ)
Vậy $A,\ M,\ O,\ I$ cùng thuộc đường tròn đường kính $AO$. (0,25 đ)');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 9, 1.0);

  -- 10. Câu IV.2 (1.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (9, 'Ôn tập cuối kì I', 2, 'Câu IV. Cho đường tròn $(O;R)$ và dây $BC$ không đi qua tâm. Lấy điểm $A$ trên tia đối của tia $BC$. Từ $A$ kẻ các tiếp tuyến $AM,\ AN$ với $(O)$ ($M,\ N$ là các tiếp điểm). Gọi $I$ là trung điểm của $BC$; đoạn $MN$ cắt $AO$ tại $H$ và cắt $BC$ tại $K$.
2) Chứng minh $AM^{2} = AB \cdot AC$. Biết $R = 5\ \text{cm}$, $BC = 8\ \text{cm}$, $AB = 2\ \text{cm}$, tính độ dài $AM$.', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$AM^{2} = AB \cdot AC$.', '$IB = IC$ nên $AB \cdot AC = (AI - IB)(AI + IB) = AI^{2} - IB^{2}$. (0,25 đ)
Theo định lí Pythagore: $AI^{2} = AO^{2} - OI^{2}$ và $IB^{2} = OB^{2} - OI^{2} = R^{2} - OI^{2}$, suy ra $AB \cdot AC = AO^{2} - R^{2}$. (0,25 đ)
$\Delta AMO$ vuông tại $M$: $AM^{2} = AO^{2} - OM^{2} = AO^{2} - R^{2}$. (0,25 đ)
Vậy $AM^{2} = AB \cdot AC$. (0,25 đ)
$AC = AB + BC = 10\ \text{cm}$, nên $AM^{2} = 2 \cdot 10 = 20$ (0,25 đ)
$\Rightarrow AM = 2\sqrt{5}\ \text{cm}$. (0,25 đ)');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 10, 1.5);

  -- 11. Câu IV.3 (1.0 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (9, 'Ôn tập cuối kì I', 3, 'Câu IV. Cho đường tròn $(O;R)$ và dây $BC$ không đi qua tâm. Lấy điểm $A$ trên tia đối của tia $BC$. Từ $A$ kẻ các tiếp tuyến $AM,\ AN$ với $(O)$ ($M,\ N$ là các tiếp điểm). Gọi $I$ là trung điểm của $BC$; đoạn $MN$ cắt $AO$ tại $H$ và cắt $BC$ tại $K$.
3) Chứng minh $AH \cdot AO = AK \cdot AI$, từ đó suy ra $AK \cdot AI = AB \cdot AC$.', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Chứng minh được: $AH \cdot AO = AK \cdot AI$, từ đó suy ra $AK \cdot AI = AB \cdot AC$', '$AM = AN,\ OM = ON$ nên $AO$ là trung trực của $MN$, suy ra $AO\bot MN$ tại $H$. (0,25 đ)
Xét $\Delta AHK$ và $\Delta AIO$: $\widehat{A}$ chung, $\widehat{AHK} = \widehat{AIO} = 90^{\circ}$ nên $\Delta AHK \backsim \Delta AIO$ (g.g) $\Rightarrow AH \cdot AO = AK \cdot AI$. (0,25 đ)
$\Delta AMO$ vuông tại $M$, đường cao $MH$: $AM^{2} = AH \cdot AO$. (0,25 đ)
Kết hợp ý 2: $AK \cdot AI = AH \cdot AO = AM^{2} = AB \cdot AC$. (0,25 đ)');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 11, 1.0);

  -- 12. Câu V (0.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (9, 'Ôn tập cuối kì I', 3, 'Câu V. (Máng thoát nước mưa) Từ một tấm tôn phẳng hình chữ nhật có chiều rộng $40\ \text{cm}$, chiều dài $3\ \text{m}$, người ta gấp hai mép dọc theo chiều dài lên vuông góc với đáy để làm một máng thoát nước có tiết diện ngang là hình chữ nhật. Hỏi phải gấp mỗi mép cao bao nhiêu centimét để máng chứa được nhiều nước nhất? Khi đó máng chứa được tối đa bao nhiêu lít nước?', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'gấp mỗi mép cao $10\ \text{cm}$; máng chứa tối đa $200 \cdot 300 = 60\, 000\ \text{cm}^{3} = 60$ lít nước.', 'Gọi chiều cao mỗi mép gấp là $x$ (cm), $0 < x < 20$. Đáy máng rộng $40 - 2x$ (cm). Diện tích tiết diện: $S = x(40 - 2x) = 200 - 2(x - 10)^{2} \leq 200$. (0,25 đ)
Dấu “=” khi $x = 10$. Vậy gấp mỗi mép cao $10\ \text{cm}$; máng chứa tối đa $200 \cdot 300 = 60\, 000\ \text{cm}^{3} = 60$ lít nước. (0,25 đ)');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 12, 0.5);

end $de$;

-- ---------------------------------------------------------------------
-- Đề ôn tập cuối kì I – Toán 9 – Đề 09
-- ---------------------------------------------------------------------
do $de$
declare de_id bigint; p_id bigint;
begin
  if exists (select 1 from public.de_thi where ten = 'Đề ôn tập cuối kì I – Toán 9 – Đề 09') then
    raise notice 'Bỏ qua (đã có): %', 'Đề ôn tập cuối kì I – Toán 9 – Đề 09';
    return;
  end if;
  insert into public.de_thi (ten, mo_ta, khoi_lop, thoi_gian_phut, danh_muc)
  values ('Đề ôn tập cuối kì I – Toán 9 – Đề 09', '12 ý tự luận (Câu I – V): rút gọn biểu thức, phương trình – hệ phương trình, hệ thức lượng, đường tròn, bài toán thực tế. Điểm mỗi ý theo hướng dẫn chấm.', 9, 90, 'cuoi_ki_1') returning id into de_id;

  -- 1. Câu I.1 (0.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (9, 'Ôn tập cuối kì I', 1, 'Câu I. Cho hai biểu thức $A = \frac{2\sqrt{x}}{x + 1}$ với $x \geq 0$ và $B = \frac{\sqrt{x} + 1}{\sqrt{x} - 1} - \frac{\sqrt{x} - 1}{\sqrt{x} + 1}$ với $x \geq 0,\ x \neq 1$.
1) Tính giá trị của biểu thức $A$ khi $x = 9$.', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$A = \frac{2 \cdot 3}{9 + 1} = \frac{3}{5}$.', 'Với $x = 9$ (thỏa mãn) ta có $\sqrt{x} = 3$. (0,25 đ)
$A = \frac{2 \cdot 3}{9 + 1} = \frac{3}{5}$. (0,25 đ)');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 1, 0.5);

  -- 2. Câu I.2 (1.0 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (9, 'Ôn tập cuối kì I', 2, 'Câu I. Cho hai biểu thức $A = \frac{2\sqrt{x}}{x + 1}$ với $x \geq 0$ và $B = \frac{\sqrt{x} + 1}{\sqrt{x} - 1} - \frac{\sqrt{x} - 1}{\sqrt{x} + 1}$ với $x \geq 0,\ x \neq 1$.
2) Chứng minh $B = \frac{4\sqrt{x}}{x - 1}$.', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$= \frac{4\sqrt{x}}{x - 1}$', '$B = \frac{\left( \sqrt{x} + 1 \right)^{2} - \left( \sqrt{x} - 1 \right)^{2}}{\left( \sqrt{x} - 1 \right)\left( \sqrt{x} + 1 \right)}$ (0,25 đ)
$= \frac{\left( x + 2\sqrt{x} + 1 \right) - \left( x - 2\sqrt{x} + 1 \right)}{x - 1}$ (0,25 đ)
$= \frac{4\sqrt{x}}{x - 1}$ (0,5 đ)');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 2, 1.0);

  -- 3. Câu I.3 (0.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (9, 'Ôn tập cuối kì I', 3, 'Câu I. Cho hai biểu thức $A = \frac{2\sqrt{x}}{x + 1}$ với $x \geq 0$ và $B = \frac{\sqrt{x} + 1}{\sqrt{x} - 1} - \frac{\sqrt{x} - 1}{\sqrt{x} + 1}$ với $x \geq 0,\ x \neq 1$.
3) Tìm tất cả các giá trị của $x$ để biểu thức $A$ nhận giá trị nguyên.', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$x \in \{ 0;1\}$.', 'Với $x \geq 0$: $A \geq 0$; mặt khác $\left( \sqrt{x} - 1 \right)^{2} \geq 0 \Rightarrow x + 1 \geq 2\sqrt{x} \Rightarrow A \leq 1$. Do đó $A \in \{ 0;1\}$. (0,25 đ)
$A = 0 \Leftrightarrow x = 0$; $A = 1 \Leftrightarrow \left( \sqrt{x} - 1 \right)^{2} = 0 \Leftrightarrow x = 1$. Vậy $x \in \{ 0;1\}$. (0,25 đ)');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 3, 0.5);

  -- 4. Câu II.1a (0.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (9, 'Ôn tập cuối kì I', 2, 'Câu II. 1a) Giải phương trình: $2x(x - 3) = 5(3 - x)$', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$\Leftrightarrow x = 3$ hoặc $x = - \frac{5}{2}$.', '$2x(x - 3) + 5(x - 3) = 0 \Leftrightarrow (x - 3)(2x + 5) = 0$ (0,25 đ)
$\Leftrightarrow x = 3$ hoặc $x = - \frac{5}{2}$. (0,25 đ)');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 4, 0.5);

  -- 5. Câu II.1b (0.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (9, 'Ôn tập cuối kì I', 1, 'Câu II. 1b) Giải bất phương trình: $\frac{x + 2}{3} - \frac{x - 1}{4} \geq 1$.', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$\Leftrightarrow x \geq 1$.', '$\Leftrightarrow 4(x + 2) - 3(x - 1) \geq 12 \Leftrightarrow x + 11 \geq 12$ (0,25 đ)
$\Leftrightarrow x \geq 1$. (0,25 đ)');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 5, 0.5);

  -- 6. Câu II.2 (1.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (9, 'Ôn tập cuối kì I', 2, 'Câu II. 2) Giải bài toán sau bằng cách lập hệ phương trình:
Hưởng ứng phong trào “Tủ sách nhân ái”, hai lớp 9A và 9B có tổng cộng $84$ học sinh đã quyên góp được $295$ quyển sách. Biết mỗi học sinh lớp 9A góp $4$ quyển, mỗi học sinh lớp 9B góp $3$ quyển. Tính số học sinh của mỗi lớp.', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'lớp 9A có $43$ học sinh, lớp 9B có $41$ học sinh.', 'Gọi số học sinh lớp 9A, 9B lần lượt là $x,\ y$ (học sinh; $x,y \in \mathbb{N}^{*}$; $x,y < 84$). (0,25 đ)
Hai lớp có $84$ học sinh: $x + y = 84\quad(1)$. (0,25 đ)
Số sách quyên góp: $4x + 3y = 295\quad(2)$. (0,25 đ)
Từ (1), (2): $\left\{ \begin{matrix} x + y = 84 \\ 4x + 3y = 295 \end{matrix} \right.$$\Rightarrow 4x + 3(84 - x) = 295 \Leftrightarrow x + 252 = 295$. (0,25 đ)
$\Rightarrow x = 43,\ y = 41$ (thỏa mãn). (0,25 đ)
Vậy lớp 9A có $43$ học sinh, lớp 9B có $41$ học sinh. (0,25 đ)');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 6, 1.5);

  -- 7. Câu III.1 (0.75 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (9, 'Ôn tập cuối kì I', 2, 'Câu III. Một chiếc quạt giấy khi xòe ra có dạng hình quạt tròn tâm $O$, bán kính $25\ \text{cm}$, góc ở tâm $150^{\circ}$. Phần dán giấy (cả hai mặt) là phần hình quạt nằm giữa hai cung tròn tâm $O$ có bán kính $25\ \text{cm}$ và $10\ \text{cm}$ (Hình 1).
1) Tính độ dài mép ngoài của quạt, tức độ dài cung tròn bán kính $25\ \text{cm}$ (làm tròn kết quả đến hàng phần mười).', 'tu_luan', null, 'anh hinh-de/cki-9-09-cau3.png', null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$\approx 65{,}4\ \left( \text{cm} \right)$.', 'Độ dài cung tròn bán kính $R$, số đo $n^{\circ}$: $l = \frac{\pi Rn}{180}$. (0,25 đ)
$l = \frac{\pi \cdot 25 \cdot 150}{180} = \frac{125\pi}{6}$ (0,25 đ)
$\approx 65{,}4\ \left( \text{cm} \right)$. (0,25 đ)');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 7, 0.75);

  -- 8. Câu III.2 (0.75 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (9, 'Ôn tập cuối kì I', 2, 'Câu III. Một chiếc quạt giấy khi xòe ra có dạng hình quạt tròn tâm $O$, bán kính $25\ \text{cm}$, góc ở tâm $150^{\circ}$. Phần dán giấy (cả hai mặt) là phần hình quạt nằm giữa hai cung tròn tâm $O$ có bán kính $25\ \text{cm}$ và $10\ \text{cm}$ (Hình 1).
2) Tính diện tích giấy cần dùng để dán quạt (cả hai mặt, không tính phần hao hụt; làm tròn kết quả đến hàng đơn vị của $\text{cm}^{2}$).', 'tu_luan', null, 'anh hinh-de/cki-9-09-cau3.png', null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Dán cả hai mặt: $S = 2S_{1} = 437{,}5\pi \approx 1374\ \left( \text{cm}^{2} \right)$.', 'Diện tích phần giấy một mặt bằng hiệu diện tích hai hình quạt tròn: $S_{1} = \frac{\pi \cdot 25^{2} \cdot 150}{360} - \frac{\pi \cdot 10^{2} \cdot 150}{360}$ (0,25 đ)
$= \frac{5\pi}{12}(625 - 100) = 218{,}75\pi \approx 687{,}2\ \left( \text{cm}^{2} \right)$. (0,25 đ)
Dán cả hai mặt: $S = 2S_{1} = 437{,}5\pi \approx 1374\ \left( \text{cm}^{2} \right)$. (0,25 đ)');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 8, 0.75);

  -- 9. Câu IV.1 (1.0 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (9, 'Ôn tập cuối kì I', 2, 'Câu IV. Cho đường tròn $(O;R)$ đường kính $AB$. Lấy điểm $C$ trên đoạn $OA$ ($C$ khác $O$ và $A$). Đường thẳng vuông góc với $AB$ tại $C$ cắt $(O)$ tại $D$ và $E$. Gọi $M$ là điểm đối xứng với $A$ qua $C$. Đường tròn đường kính $MB$ cắt đoạn $BD$ tại $K$ ($K \neq B$).
1) Chứng minh bốn điểm $D,\ C,\ M,\ K$ cùng thuộc một đường tròn.', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Chứng minh được: bốn điểm $D,\ C,\ M,\ K$ cùng thuộc một đường tròn', 'Vẽ hình đúng đến ý 1. (0,25 đ)
$K$ thuộc đường tròn đường kính $MB$ nên $\Delta MKB$ có trung tuyến ứng với cạnh $MB$ bằng $\frac{MB}{2}$, suy ra $\widehat{MKB} = 90^{\circ}$, tức $\widehat{MKD} = 90^{\circ}$. (0,25 đ)
$DE\bot AB$ tại $C$ nên $\widehat{MCD} = 90^{\circ}$. (0,25 đ)
Hai tam giác vuông $MKD,\ MCD$ có chung cạnh huyền $MD$ nên $D,\ C,\ M,\ K$ cùng thuộc đường tròn đường kính $MD$. (0,25 đ)');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 9, 1.0);

  -- 10. Câu IV.2 (1.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (9, 'Ôn tập cuối kì I', 2, 'Câu IV. Cho đường tròn $(O;R)$ đường kính $AB$. Lấy điểm $C$ trên đoạn $OA$ ($C$ khác $O$ và $A$). Đường thẳng vuông góc với $AB$ tại $C$ cắt $(O)$ tại $D$ và $E$. Gọi $M$ là điểm đối xứng với $A$ qua $C$. Đường tròn đường kính $MB$ cắt đoạn $BD$ tại $K$ ($K \neq B$).
2) Chứng minh $C$ là trung điểm của $DE$ và tứ giác $ADME$ là hình thoi. Biết $R = 5\ \text{cm}$, $OC = 3\ \text{cm}$, tính diện tích hình thoi $ADME$.', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$S_{ADME} = \frac{AM \cdot DE}{2} = \frac{4 \cdot 8}{2} = 16\ \left( \text{cm}^{2} \right)$.', '$\Delta ODE$ cân tại $O$ có $OC\bot DE$ nên $OC$ là trung tuyến, tức $C$ là trung điểm $DE$. (0,5 đ)
Tứ giác $ADME$ có hai đường chéo $AM,\ DE$ cắt nhau tại trung điểm $C$ của mỗi đường và vuông góc với nhau nên là hình thoi. (0,5 đ)
$AC = R - OC = 2\ \text{cm} \Rightarrow AM = 4\ \text{cm}$; $CD = \sqrt{R^{2} - OC^{2}} = 4\ \text{cm} \Rightarrow DE = 8\ \text{cm}$. (0,25 đ)
$S_{ADME} = \frac{AM \cdot DE}{2} = \frac{4 \cdot 8}{2} = 16\ \left( \text{cm}^{2} \right)$. (0,25 đ)');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 10, 1.5);

  -- 11. Câu IV.3 (1.0 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (9, 'Ôn tập cuối kì I', 3, 'Câu IV. Cho đường tròn $(O;R)$ đường kính $AB$. Lấy điểm $C$ trên đoạn $OA$ ($C$ khác $O$ và $A$). Đường thẳng vuông góc với $AB$ tại $C$ cắt $(O)$ tại $D$ và $E$. Gọi $M$ là điểm đối xứng với $A$ qua $C$. Đường tròn đường kính $MB$ cắt đoạn $BD$ tại $K$ ($K \neq B$).
3) Chứng minh ba điểm $E,\ M,\ K$ thẳng hàng.', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Chứng minh được: ba điểm $E,\ M,\ K$ thẳng hàng', '$\Delta ADB$ có trung tuyến $DO = \frac{AB}{2}$ nên vuông tại $D$, suy ra $AD\bot BD$. (0,25 đ)
Lại có $MK\bot BD$ (ý 1) nên $MK \parallel AD$. (0,25 đ)
$ADME$ là hình thoi nên $EM \parallel AD$. (0,25 đ)
Qua $M$ chỉ có một đường thẳng song song với $AD$ (tiên đề Euclid) nên $E,\ M,\ K$ thẳng hàng. (0,25 đ)');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 11, 1.0);

  -- 12. Câu V (0.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (9, 'Ôn tập cuối kì I', 3, 'Câu V. (Trạm bơm bên kênh) Hai hộ dân $A$ và $B$ ở cùng một phía của một con kênh thẳng, cách bờ kênh lần lượt $300\ \text{m}$ và $600\ \text{m}$; hình chiếu của $A$ và $B$ trên bờ kênh cách nhau $1200\ \text{m}$. Người ta muốn đặt một trạm bơm $M$ trên bờ kênh rồi kéo đường ống thẳng từ $M$ đến $A$ và từ $M$ đến $B$. Hỏi phải đặt trạm bơm ở đâu để tổng chiều dài đường ống là ngắn nhất? Tính tổng chiều dài ngắn nhất đó.', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'đặt trạm bơm trên bờ kênh, giữa $H$ và $K$, cách $H$ một khoảng $400\ \text{m}$; tổng chiều dài ống ngắn nhất là $1500\ \text{m}$.', 'Gọi $d$ là bờ kênh, $H,\ K$ là hình chiếu của $A,\ B$ trên $d$; $A^{\prime}$ đối xứng với $A$ qua $d$. Với mọi $M \in d$: $MA + MB = MA^{\prime} + MB \geq A^{\prime}B$. Gọi $L$ là hình chiếu của $A^{\prime}$ trên đường thẳng $BK$: $A^{\prime}L = HK = 1200$, $BL = 600 + 300 = 900$ nên $A^{\prime}B = \sqrt{1200^{2} + 900^{2}} = 1500\ \left( \text{m} \right)$. (0,25 đ)
Dấu “=” khi $M$ là giao điểm của $A^{\prime}B$ với $d$. Khi đó $\Delta MHA^{\prime} \backsim \Delta MKB$ nên $\frac{HM}{KM} = \frac{300}{600} = \frac{1}{2} \Rightarrow HM = 400\ \text{m}$. Vậy đặt trạm bơm trên bờ kênh, giữa $H$ và $K$, cách $H$ một khoảng $400\ \text{m}$; tổng chiều dài ống ngắn nhất là $1500\ \text{m}$. (0,25 đ)');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 12, 0.5);

end $de$;

-- ---------------------------------------------------------------------
-- Đề ôn tập cuối kì I – Toán 9 – Đề 10
-- ---------------------------------------------------------------------
do $de$
declare de_id bigint; p_id bigint;
begin
  if exists (select 1 from public.de_thi where ten = 'Đề ôn tập cuối kì I – Toán 9 – Đề 10') then
    raise notice 'Bỏ qua (đã có): %', 'Đề ôn tập cuối kì I – Toán 9 – Đề 10';
    return;
  end if;
  insert into public.de_thi (ten, mo_ta, khoi_lop, thoi_gian_phut, danh_muc)
  values ('Đề ôn tập cuối kì I – Toán 9 – Đề 10', '12 ý tự luận (Câu I – V): rút gọn biểu thức, phương trình – hệ phương trình, hệ thức lượng, đường tròn, bài toán thực tế. Điểm mỗi ý theo hướng dẫn chấm.', 9, 90, 'cuoi_ki_1') returning id into de_id;

  -- 1. Câu I.1 (0.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (9, 'Ôn tập cuối kì I', 1, 'Câu I. Cho hai biểu thức $A = \frac{\sqrt{x} + 4}{\sqrt{x} + 5}$ và $B = \frac{\sqrt{x}}{\sqrt{x} - 1} + \frac{3\sqrt{x} - 5}{x - 1}$ với $x \geq 0,\ x \neq 1$.
1) Tính giá trị của biểu thức $A$ khi $x = 16$.', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$A = \frac{4 + 4}{4 + 5} = \frac{8}{9}$.', 'Với $x = 16$ (thỏa mãn) ta có $\sqrt{x} = 4$. (0,25 đ)
$A = \frac{4 + 4}{4 + 5} = \frac{8}{9}$. (0,25 đ)');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 1, 0.5);

  -- 2. Câu I.2 (1.0 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (9, 'Ôn tập cuối kì I', 2, 'Câu I. Cho hai biểu thức $A = \frac{\sqrt{x} + 4}{\sqrt{x} + 5}$ và $B = \frac{\sqrt{x}}{\sqrt{x} - 1} + \frac{3\sqrt{x} - 5}{x - 1}$ với $x \geq 0,\ x \neq 1$.
2) Chứng minh $B = \frac{\sqrt{x} + 5}{\sqrt{x} + 1}$.', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$B = \frac{\sqrt{x} + 5}{\sqrt{x} + 1}$ (điều phải chứng minh).', '$x - 1 = \left( \sqrt{x} - 1 \right)\left( \sqrt{x} + 1 \right)$; $B = \frac{\sqrt{x}\left( \sqrt{x} + 1 \right) + 3\sqrt{x} - 5}{\left( \sqrt{x} - 1 \right)\left( \sqrt{x} + 1 \right)}$ (0,25 đ)
$B = \frac{x + 4\sqrt{x} - 5}{\left( \sqrt{x} - 1 \right)\left( \sqrt{x} + 1 \right)}$ (0,25 đ)
$B = \frac{\left( \sqrt{x} - 1 \right)\left( \sqrt{x} + 5 \right)}{\left( \sqrt{x} - 1 \right)\left( \sqrt{x} + 1 \right)}$ (0,25 đ)
$B = \frac{\sqrt{x} + 5}{\sqrt{x} + 1}$ (điều phải chứng minh). (0,25 đ)');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 2, 1.0);

  -- 3. Câu I.3 (0.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (9, 'Ôn tập cuối kì I', 3, 'Câu I. Cho hai biểu thức $A = \frac{\sqrt{x} + 4}{\sqrt{x} + 5}$ và $B = \frac{\sqrt{x}}{\sqrt{x} - 1} + \frac{3\sqrt{x} - 5}{x - 1}$ với $x \geq 0,\ x \neq 1$.
3) Đặt $P = A \cdot B$. Tìm tất cả các giá trị nguyên của $x$ để $P > 2$.', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Kết hợp $x \geq 0,\ x \neq 1$, $x$ nguyên: $x \in \{ 0;2;3\}$.', '$P = \frac{\sqrt{x} + 4}{\sqrt{x} + 1}$. Vì $\sqrt{x} + 1 > 0$: $P > 2 \Leftrightarrow \sqrt{x} + 4 > 2\sqrt{x} + 2 \Leftrightarrow \sqrt{x} < 2 \Leftrightarrow x < 4$. (0,25 đ)
Kết hợp $x \geq 0,\ x \neq 1$, $x$ nguyên: $x \in \{ 0;2;3\}$. (0,25 đ)');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 3, 0.5);

  -- 4. Câu II.1a (0.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (9, 'Ôn tập cuối kì I', 2, 'Câu II. 1a) Giải phương trình: $\frac{x + 3}{x + 1} + \frac{x - 5}{x} = 2$', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$\Leftrightarrow x = - \frac{5}{3}$ (thỏa mãn).', 'ĐKXĐ: $x \neq 0,\ x \neq - 1$. Quy đồng, khử mẫu: $x(x + 3) + (x - 5)(x + 1) = 2x(x + 1) \Leftrightarrow - x - 5 = 2x$ (0,25 đ)
$\Leftrightarrow x = - \frac{5}{3}$ (thỏa mãn). (0,25 đ)');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 4, 0.5);

  -- 5. Câu II.1b (0.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (9, 'Ôn tập cuối kì I', 1, 'Câu II. 1b) Giải bất phương trình: $2x - \frac{x + 1}{3} < \frac{x - 2}{2} + 3$.', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$\Leftrightarrow 7x < 14 \Leftrightarrow x < 2$.', '$\Leftrightarrow 12x - 2(x + 1) < 3(x - 2) + 18 \Leftrightarrow 10x - 2 < 3x + 12$ (0,25 đ)
$\Leftrightarrow 7x < 14 \Leftrightarrow x < 2$. (0,25 đ)');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 5, 0.5);

  -- 6. Câu II.2 (1.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (9, 'Ôn tập cuối kì I', 2, 'Câu II. 2) Giải bài toán sau bằng cách lập hệ phương trình:
Một đội xe gồm $20$ chiếc (xe lớn và xe nhỏ) chở gạo cứu trợ đồng bào vùng lũ. Mỗi xe lớn chở $12$ tấn, mỗi xe nhỏ chở $8$ tấn; cả đội chở được tất cả $196$ tấn gạo trong một chuyến. Hỏi đội có bao nhiêu xe lớn, bao nhiêu xe nhỏ?', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'đội có $9$ xe lớn và $11$ xe nhỏ.', 'Gọi số xe lớn, xe nhỏ lần lượt là $x,\ y$ (xe; $x,y \in \mathbb{N}^{*}$; $x,y < 20$). (0,25 đ)
Đội có $20$ xe: $x + y = 20\quad(1)$. (0,25 đ)
Cả đội chở $196$ tấn: $12x + 8y = 196\quad(2)$. (0,25 đ)
Từ (1), (2): $\left\{ \begin{matrix} x + y = 20 \\ 12x + 8y = 196 \end{matrix} \right.$$\Rightarrow 12x + 8(20 - x) = 196 \Leftrightarrow 4x = 36$. (0,25 đ)
$\Rightarrow x = 9,\ y = 11$ (thỏa mãn). (0,25 đ)
Vậy đội có $9$ xe lớn và $11$ xe nhỏ. (0,25 đ)');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 6, 1.5);

  -- 7. Câu III.1 (0.75 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (9, 'Ôn tập cuối kì I', 2, 'Câu III. Coi Trái Đất là hình cầu tâm $O$, bán kính $R = 6400\ \text{km}$. Một người đứng trên đỉnh tháp quan sát ven biển, mắt người ở điểm $M$ cách mặt nước biển $h$. Tầm nhìn xa tối đa $d$ là độ dài đoạn $MT$, trong đó $MT$ tiếp xúc với mặt Trái Đất tại $T$ (Hình 1).
1) Khi $h = 100\ \text{m}$, tính tầm nhìn xa tối đa $d$ (làm tròn kết quả đến hàng phần mười của km).', 'tu_luan', null, 'anh hinh-de/cki-9-10-cau3.png', null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$\Rightarrow d \approx 35{,}8\ \left( \text{km} \right)$.', '$MT$ là tiếp tuyến tại $T$ nên $\Delta OTM$ vuông tại $T$, $OT = R$, $OM = R + h$. (0,25 đ)
$d^{2} = MT^{2} = (R + h)^{2} - R^{2} = 2Rh + h^{2} = 2 \cdot 6400 \cdot 0{,}1 + 0{,}1^{2} = 1280{,}01$ (0,25 đ)
$\Rightarrow d \approx 35{,}8\ \left( \text{km} \right)$. (0,25 đ)');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 7, 0.75);

  -- 8. Câu III.2 (0.75 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (9, 'Ôn tập cuối kì I', 2, 'Câu III. Coi Trái Đất là hình cầu tâm $O$, bán kính $R = 6400\ \text{km}$. Một người đứng trên đỉnh tháp quan sát ven biển, mắt người ở điểm $M$ cách mặt nước biển $h$. Tầm nhìn xa tối đa $d$ là độ dài đoạn $MT$, trong đó $MT$ tiếp xúc với mặt Trái Đất tại $T$ (Hình 1).
2) Mắt người quan sát phải ở độ cao bao nhiêu mét so với mặt nước biển để tầm nhìn xa tối đa là $50\ \text{km}$ (làm tròn đến hàng đơn vị)?', 'tu_luan', null, 'anh hinh-de/cki-9-10-cau3.png', null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$h = OM - R \approx 0{,}1953\ \text{km} \approx 195\ \text{m}$.', 'Với $d = 50\ \text{km}$: $OM^{2} = R^{2} + d^{2} = 6400^{2} + 50^{2}$ (0,25 đ)
$\Rightarrow OM = \sqrt{6400^{2} + 2500} \approx 6400{,}1953\ \left( \text{km} \right)$. (0,25 đ)
$h = OM - R \approx 0{,}1953\ \text{km} \approx 195\ \text{m}$. (0,25 đ)');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 8, 0.75);

  -- 9. Câu IV.1 (1.0 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (9, 'Ôn tập cuối kì I', 2, 'Câu IV. Cho hình vuông $ABCD$ cạnh $6\ \text{cm}$. Lấy điểm $E$ trên cạnh $BC$ sao cho $CE = 2\ \text{cm}$. Kẻ $BH$ vuông góc với đường thẳng $DE$ tại $H$; đường thẳng $BH$ cắt đường thẳng $DC$ tại $K$.
1) Chứng minh bốn điểm $B,\ H,\ C,\ D$ cùng thuộc một đường tròn.', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Chứng minh được: bốn điểm $B,\ H,\ C,\ D$ cùng thuộc một đường tròn', 'Vẽ hình đúng đến ý 1. (0,25 đ)
$\widehat{BHD} = 90^{\circ}$ (giả thiết), $\widehat{BCD} = 90^{\circ}$ ($ABCD$ là hình vuông). (0,25 đ)
Gọi $O$ là trung điểm $BD$: $OB = OD = OH = OC = \frac{BD}{2}$ (trung tuyến ứng với cạnh huyền). (0,25 đ)
Vậy $B,\ H,\ C,\ D$ cùng thuộc đường tròn đường kính $BD$. (0,25 đ)');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 9, 1.0);

  -- 10. Câu IV.2 (1.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (9, 'Ôn tập cuối kì I', 2, 'Câu IV. Cho hình vuông $ABCD$ cạnh $6\ \text{cm}$. Lấy điểm $E$ trên cạnh $BC$ sao cho $CE = 2\ \text{cm}$. Kẻ $BH$ vuông góc với đường thẳng $DE$ tại $H$; đường thẳng $BH$ cắt đường thẳng $DC$ tại $K$.
2) Chứng minh $CK = CE$ và $DE \cdot DH = DC \cdot DK$. Tính độ dài đoạn thẳng $DH$.', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, '$DH = \frac{DC \cdot DK}{DE} = \frac{48}{2\sqrt{10}} = \frac{12\sqrt{10}}{5} \approx 7{,}59\ \left( \text{cm} \right)$.', '$\widehat{CBK} = 90^{\circ} - \widehat{BKD}$ (trong $\Delta BCK$ vuông tại $C$), $\widehat{CDE} = 90^{\circ} - \widehat{BKD}$ (trong $\Delta DHK$ vuông tại $H$) nên $\widehat{CBK} = \widehat{CDE}$. (0,25 đ)
$\Delta BCK = \Delta DCE$ (g.c.g) vì $\widehat{BCK} = \widehat{DCE} = 90^{\circ}$, $BC = DC$, $\widehat{CBK} = \widehat{CDE}$. Suy ra $CK = CE$. (0,25 đ)
Xét $\Delta DCE$ và $\Delta DHK$: $\widehat{D}$ chung, $\widehat{DCE} = \widehat{DHK} = 90^{\circ}$ nên $\Delta DCE \backsim \Delta DHK$ (g.g). (0,25 đ)
Suy ra $\frac{DE}{DK} = \frac{DC}{DH}$, hay $DE \cdot DH = DC \cdot DK$. (0,25 đ)
$DE = \sqrt{DC^{2} + CE^{2}} = \sqrt{36 + 4} = 2\sqrt{10}\ \left( \text{cm} \right)$; $DK = DC + CK = 8\ \left( \text{cm} \right)$. (0,25 đ)
$DH = \frac{DC \cdot DK}{DE} = \frac{48}{2\sqrt{10}} = \frac{12\sqrt{10}}{5} \approx 7{,}59\ \left( \text{cm} \right)$. (0,25 đ)');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 10, 1.5);

  -- 11. Câu IV.3 (1.0 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (9, 'Ôn tập cuối kì I', 3, 'Câu IV. Cho hình vuông $ABCD$ cạnh $6\ \text{cm}$. Lấy điểm $E$ trên cạnh $BC$ sao cho $CE = 2\ \text{cm}$. Kẻ $BH$ vuông góc với đường thẳng $DE$ tại $H$; đường thẳng $BH$ cắt đường thẳng $DC$ tại $K$.
3) Chứng minh $KE\bot BD$.', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Chứng minh được: $KE\bot BD$', 'Trong $\Delta BDK$: $BC\bot DK$ nên $BC$ là đường cao. (0,25 đ)
$DH\bot BK$ nên $DH$ là đường cao. (0,25 đ)
$E$ là giao điểm của $BC$ và $DH$ nên $E$ là trực tâm của $\Delta BDK$. (0,25 đ)
Do đó $KE\bot BD$. (0,25 đ)');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 11, 1.0);

  -- 12. Câu V (0.5 điểm)
  insert into public.problems (khoi_lop, chu_de, do_kho, de_bai, loai, lua_chon, hinh_ve, ngay_dang)
  values (9, 'Ôn tập cuối kì I', 3, 'Câu V. (Khung đèn trang trí) Bạn Minh có một đoạn dây đèn dài $10\ \text{m}$. Minh cắt dây thành hai đoạn rồi uốn mỗi đoạn thành một khung hình vuông để trang trí lớp, sau đó dán giấy màu kín bên trong mỗi khung. Hỏi Minh phải cắt dây như thế nào để tổng diện tích giấy màu cần dùng là ít nhất? Tính diện tích đó.', 'tu_luan', null, null, null) returning id into p_id;
  insert into public.problem_answers (problem_id, dap_an, loi_giai_mau) values (p_id, 'Minh cắt dây thành hai đoạn bằng nhau, mỗi đoạn $5\ \text{m}$; diện tích giấy màu ít nhất là $3{,}125\ \text{m}^{2}$.', 'Gọi độ dài một đoạn là $x$ (m), đoạn kia $10 - x$ (m), $0 < x < 10$. Tổng diện tích: $S = \left( \frac{x}{4} \right)^{2} + \left( \frac{10 - x}{4} \right)^{2} = \frac{x^{2} + (10 - x)^{2}}{16}$.
$x^{2} + (10 - x)^{2} = 2x^{2} - 20x + 100 = 2(x - 5)^{2} + 50 \geq 50 \Rightarrow S \geq \frac{50}{16} = 3{,}125$. (0,25 đ)
Dấu “=” khi $x = 5$. Vậy Minh cắt dây thành hai đoạn bằng nhau, mỗi đoạn $5\ \text{m}$; diện tích giấy màu ít nhất là $3{,}125\ \text{m}^{2}$. (0,25 đ)');
  insert into public.de_thi_cau (de_thi_id, problem_id, thu_tu, he_so) values (de_id, p_id, 12, 0.5);

end $de$;

-- ---------------------------------------------------------------------
-- Lệnh vẽ sẵn cho Câu IV (khung "Vẽ hình – không bắt buộc" ở trang Thi thử).
-- Chỉ chạy khi đã có cột lenh_ve_mau (file 11-lenh-ve-bai-hinh.sql).
-- ---------------------------------------------------------------------
do $ve$
begin
  if not exists (select 1 from information_schema.columns where table_schema = 'public' and table_name = 'problems' and column_name = 'lenh_ve_mau') then
    raise notice 'Chưa có cột lenh_ve_mau (file 11): bỏ qua phần lệnh vẽ.';
    return;
  end if;
  execute 'update public.problems p set lenh_ve_mau = $1 from public.de_thi_cau c join public.de_thi d on d.id = c.de_thi_id where c.problem_id = p.id and d.ten = $2 and c.thu_tu = $3'
    using 'diem A(-3;0)
diem B(3;0)
diem O(0;0)
diem M(1.27;2.72)
diem C(-3;4.71)
diem D(3;1.91)
diem X(-3;5.91)
diem Y(3;3.11)
an XY
duongtron O 3
doan AB
tia AX
tia BY
doan CD
doan OC OD OM
doan AD BC
giao N AD BC
netdut MN
gocvuong CAO
gocvuong DBO
gocvuong OMC', 'Đề ôn tập cuối kì I – Toán 9 – Đề 01', 9;
  execute 'update public.problems p set lenh_ve_mau = $1 from public.de_thi_cau c join public.de_thi d on d.id = c.de_thi_id where c.problem_id = p.id and d.ten = $2 and c.thu_tu = $3'
    using 'diem A(-3;0)
diem B(3;0)
diem O(0;0)
diem M(1.27;2.72)
diem C(-3;4.71)
diem D(3;1.91)
diem X(-3;5.91)
diem Y(3;3.11)
an XY
duongtron O 3
doan AB
tia AX
tia BY
doan CD
doan OC OD OM
doan AD BC
giao N AD BC
netdut MN
gocvuong CAO
gocvuong DBO
gocvuong OMC', 'Đề ôn tập cuối kì I – Toán 9 – Đề 01', 10;
  execute 'update public.problems p set lenh_ve_mau = $1 from public.de_thi_cau c join public.de_thi d on d.id = c.de_thi_id where c.problem_id = p.id and d.ten = $2 and c.thu_tu = $3'
    using 'diem A(-3;0)
diem B(3;0)
diem O(0;0)
diem M(1.27;2.72)
diem C(-3;4.71)
diem D(3;1.91)
diem X(-3;5.91)
diem Y(3;3.11)
an XY
duongtron O 3
doan AB
tia AX
tia BY
doan CD
doan OC OD OM
doan AD BC
giao N AD BC
netdut MN
gocvuong CAO
gocvuong DBO
gocvuong OMC', 'Đề ôn tập cuối kì I – Toán 9 – Đề 01', 11;
  execute 'update public.problems p set lenh_ve_mau = $1 from public.de_thi_cau c join public.de_thi d on d.id = c.de_thi_id where c.problem_id = p.id and d.ten = $2 and c.thu_tu = $3'
    using 'diem A(1.9;4.2)
diem B(0;0)
diem C(6;0)
tamgiac ABC
duongcao BE AC
duongcao CF AB
giao H BE CF
trungdiem M BC
trungdiem I AH
doan EF
netdut MI
duongtron duongkinh BC M netdut', 'Đề ôn tập cuối kì I – Toán 9 – Đề 02', 9;
  execute 'update public.problems p set lenh_ve_mau = $1 from public.de_thi_cau c join public.de_thi d on d.id = c.de_thi_id where c.problem_id = p.id and d.ten = $2 and c.thu_tu = $3'
    using 'diem A(1.9;4.2)
diem B(0;0)
diem C(6;0)
tamgiac ABC
duongcao BE AC
duongcao CF AB
giao H BE CF
trungdiem M BC
trungdiem I AH
doan EF
netdut MI
duongtron duongkinh BC M netdut', 'Đề ôn tập cuối kì I – Toán 9 – Đề 02', 10;
  execute 'update public.problems p set lenh_ve_mau = $1 from public.de_thi_cau c join public.de_thi d on d.id = c.de_thi_id where c.problem_id = p.id and d.ten = $2 and c.thu_tu = $3'
    using 'diem A(1.9;4.2)
diem B(0;0)
diem C(6;0)
tamgiac ABC
duongcao BE AC
duongcao CF AB
giao H BE CF
trungdiem M BC
trungdiem I AH
doan EF
netdut MI
duongtron duongkinh BC M netdut', 'Đề ôn tập cuối kì I – Toán 9 – Đề 02', 11;
  execute 'update public.problems p set lenh_ve_mau = $1 from public.de_thi_cau c join public.de_thi d on d.id = c.de_thi_id where c.problem_id = p.id and d.ten = $2 and c.thu_tu = $3'
    using 'diem O(0;0)
diem O''(13;0)
diem A(9;0)
diem B(3.46;8.31)
diem C(14.54;3.69)
diem M(9;6)
diem E(6.23;4.15)
diem F(11.77;1.85)
duongtron O 9
duongtron O'' 4
duongthang BC
doan OO''
doan OB O''C
doan MA
doan AB AC
doan OM O''M
gocvuong OBM
gocvuong MEA
gocvuong MFA', 'Đề ôn tập cuối kì I – Toán 9 – Đề 03', 9;
  execute 'update public.problems p set lenh_ve_mau = $1 from public.de_thi_cau c join public.de_thi d on d.id = c.de_thi_id where c.problem_id = p.id and d.ten = $2 and c.thu_tu = $3'
    using 'diem O(0;0)
diem O''(13;0)
diem A(9;0)
diem B(3.46;8.31)
diem C(14.54;3.69)
diem M(9;6)
diem E(6.23;4.15)
diem F(11.77;1.85)
duongtron O 9
duongtron O'' 4
duongthang BC
doan OO''
doan OB O''C
doan MA
doan AB AC
doan OM O''M
gocvuong OBM
gocvuong MEA
gocvuong MFA', 'Đề ôn tập cuối kì I – Toán 9 – Đề 03', 10;
  execute 'update public.problems p set lenh_ve_mau = $1 from public.de_thi_cau c join public.de_thi d on d.id = c.de_thi_id where c.problem_id = p.id and d.ten = $2 and c.thu_tu = $3'
    using 'diem O(0;0)
diem O''(13;0)
diem A(9;0)
diem B(3.46;8.31)
diem C(14.54;3.69)
diem M(9;6)
diem E(6.23;4.15)
diem F(11.77;1.85)
duongtron O 9
duongtron O'' 4
duongthang BC
doan OO''
doan OB O''C
doan MA
doan AB AC
doan OM O''M
gocvuong OBM
gocvuong MEA
gocvuong MFA', 'Đề ôn tập cuối kì I – Toán 9 – Đề 03', 11;
  execute 'update public.problems p set lenh_ve_mau = $1 from public.de_thi_cau c join public.de_thi d on d.id = c.de_thi_id where c.problem_id = p.id and d.ten = $2 and c.thu_tu = $3'
    using 'diem O(0;0)
diem H(0;-3.6)
diem M(3.2;-3.6)
diem A(-0.81;-1.83)
diem B(1.91;0.59)
diem U(-3;-3.6)
diem V(5.5;-3.6)
an UV
duongtron O 2
duongthang UV
doan OH
doan MA MB
doan OM
giao I AB OM
giao K AB OH
doan KB
gocvuong OHM
gocvuong OAM
duongtron duongkinh OM T netdut
an T', 'Đề ôn tập cuối kì I – Toán 9 – Đề 04', 9;
  execute 'update public.problems p set lenh_ve_mau = $1 from public.de_thi_cau c join public.de_thi d on d.id = c.de_thi_id where c.problem_id = p.id and d.ten = $2 and c.thu_tu = $3'
    using 'diem O(0;0)
diem H(0;-3.6)
diem M(3.2;-3.6)
diem A(-0.81;-1.83)
diem B(1.91;0.59)
diem U(-3;-3.6)
diem V(5.5;-3.6)
an UV
duongtron O 2
duongthang UV
doan OH
doan MA MB
doan OM
giao I AB OM
giao K AB OH
doan KB
gocvuong OHM
gocvuong OAM
duongtron duongkinh OM T netdut
an T', 'Đề ôn tập cuối kì I – Toán 9 – Đề 04', 10;
  execute 'update public.problems p set lenh_ve_mau = $1 from public.de_thi_cau c join public.de_thi d on d.id = c.de_thi_id where c.problem_id = p.id and d.ten = $2 and c.thu_tu = $3'
    using 'diem O(0;0)
diem H(0;-3.6)
diem M(3.2;-3.6)
diem A(-0.81;-1.83)
diem B(1.91;0.59)
diem U(-3;-3.6)
diem V(5.5;-3.6)
an UV
duongtron O 2
duongthang UV
doan OH
doan MA MB
doan OM
giao I AB OM
giao K AB OH
doan KB
gocvuong OHM
gocvuong OAM
duongtron duongkinh OM T netdut
an T', 'Đề ôn tập cuối kì I – Toán 9 – Đề 04', 11;
  execute 'update public.problems p set lenh_ve_mau = $1 from public.de_thi_cau c join public.de_thi d on d.id = c.de_thi_id where c.problem_id = p.id and d.ten = $2 and c.thu_tu = $3'
    using 'diem A(-3;0)
diem B(3;0)
diem O(0;0)
diem C(-1.5;2.6)
diem D(-3;3.46)
diem H(0.75;1.3)
diem E(-3;1.73)
diem X(-3;-1.5)
an X
duongtron O 3
doan AB
duongthang XD
doan BD
doan AC
doan OH
doan EC OC
gocvuong DAB
gocvuong OHB
duongtron duongkinh OD T netdut
an T', 'Đề ôn tập cuối kì I – Toán 9 – Đề 05', 9;
  execute 'update public.problems p set lenh_ve_mau = $1 from public.de_thi_cau c join public.de_thi d on d.id = c.de_thi_id where c.problem_id = p.id and d.ten = $2 and c.thu_tu = $3'
    using 'diem A(-3;0)
diem B(3;0)
diem O(0;0)
diem C(-1.5;2.6)
diem D(-3;3.46)
diem H(0.75;1.3)
diem E(-3;1.73)
diem X(-3;-1.5)
an X
duongtron O 3
doan AB
duongthang XD
doan BD
doan AC
doan OH
doan EC OC
gocvuong DAB
gocvuong OHB
duongtron duongkinh OD T netdut
an T', 'Đề ôn tập cuối kì I – Toán 9 – Đề 05', 10;
  execute 'update public.problems p set lenh_ve_mau = $1 from public.de_thi_cau c join public.de_thi d on d.id = c.de_thi_id where c.problem_id = p.id and d.ten = $2 and c.thu_tu = $3'
    using 'diem A(-3;0)
diem B(3;0)
diem O(0;0)
diem C(-1.5;2.6)
diem D(-3;3.46)
diem H(0.75;1.3)
diem E(-3;1.73)
diem X(-3;-1.5)
an X
duongtron O 3
doan AB
duongthang XD
doan BD
doan AC
doan OH
doan EC OC
gocvuong DAB
gocvuong OHB
duongtron duongkinh OD T netdut
an T', 'Đề ôn tập cuối kì I – Toán 9 – Đề 05', 11;
  execute 'update public.problems p set lenh_ve_mau = $1 from public.de_thi_cau c join public.de_thi d on d.id = c.de_thi_id where c.problem_id = p.id and d.ten = $2 and c.thu_tu = $3'
    using 'diem B(-6.5;0)
diem C(6.5;0)
diem O(0;0)
diem A(-2.5;6)
diem H(-2.5;0)
diem E(-5.27;1.85)
diem F(0.27;4.15)
duongtron O 6.5
tamgiac ABC
doan AH HE HF
doan EF
doan OA
gocvuong AHB
gocvuong AEH
gocvuong AFH
duongtron duongkinh AH T netdut
an T', 'Đề ôn tập cuối kì I – Toán 9 – Đề 06', 9;
  execute 'update public.problems p set lenh_ve_mau = $1 from public.de_thi_cau c join public.de_thi d on d.id = c.de_thi_id where c.problem_id = p.id and d.ten = $2 and c.thu_tu = $3'
    using 'diem B(-6.5;0)
diem C(6.5;0)
diem O(0;0)
diem A(-2.5;6)
diem H(-2.5;0)
diem E(-5.27;1.85)
diem F(0.27;4.15)
duongtron O 6.5
tamgiac ABC
doan AH HE HF
doan EF
doan OA
gocvuong AHB
gocvuong AEH
gocvuong AFH
duongtron duongkinh AH T netdut
an T', 'Đề ôn tập cuối kì I – Toán 9 – Đề 06', 10;
  execute 'update public.problems p set lenh_ve_mau = $1 from public.de_thi_cau c join public.de_thi d on d.id = c.de_thi_id where c.problem_id = p.id and d.ten = $2 and c.thu_tu = $3'
    using 'diem B(-6.5;0)
diem C(6.5;0)
diem O(0;0)
diem A(-2.5;6)
diem H(-2.5;0)
diem E(-5.27;1.85)
diem F(0.27;4.15)
duongtron O 6.5
tamgiac ABC
doan AH HE HF
doan EF
doan OA
gocvuong AHB
gocvuong AEH
gocvuong AFH
duongtron duongkinh AH T netdut
an T', 'Đề ôn tập cuối kì I – Toán 9 – Đề 06', 11;
  execute 'update public.problems p set lenh_ve_mau = $1 from public.de_thi_cau c join public.de_thi d on d.id = c.de_thi_id where c.problem_id = p.id and d.ten = $2 and c.thu_tu = $3'
    using 'diem A(3.6;4.8)
diem B(0;0)
diem C(10;0)
diem H(3.6;0)
diem D(-1.01;3.46)
diem E(8.21;6.14)
diem M(5;0)
tamgiac ABC
doan AH
duongtron A H
doan BD CE
doan DE
doan AM
gocvuong AHB
gocvuong ADB
gocvuong AEC
duongtron duongkinh BC M netdut', 'Đề ôn tập cuối kì I – Toán 9 – Đề 07', 9;
  execute 'update public.problems p set lenh_ve_mau = $1 from public.de_thi_cau c join public.de_thi d on d.id = c.de_thi_id where c.problem_id = p.id and d.ten = $2 and c.thu_tu = $3'
    using 'diem A(3.6;4.8)
diem B(0;0)
diem C(10;0)
diem H(3.6;0)
diem D(-1.01;3.46)
diem E(8.21;6.14)
diem M(5;0)
tamgiac ABC
doan AH
duongtron A H
doan BD CE
doan DE
doan AM
gocvuong AHB
gocvuong ADB
gocvuong AEC
duongtron duongkinh BC M netdut', 'Đề ôn tập cuối kì I – Toán 9 – Đề 07', 10;
  execute 'update public.problems p set lenh_ve_mau = $1 from public.de_thi_cau c join public.de_thi d on d.id = c.de_thi_id where c.problem_id = p.id and d.ten = $2 and c.thu_tu = $3'
    using 'diem A(3.6;4.8)
diem B(0;0)
diem C(10;0)
diem H(3.6;0)
diem D(-1.01;3.46)
diem E(8.21;6.14)
diem M(5;0)
tamgiac ABC
doan AH
duongtron A H
doan BD CE
doan DE
doan AM
gocvuong AHB
gocvuong ADB
gocvuong AEC
duongtron duongkinh BC M netdut', 'Đề ôn tập cuối kì I – Toán 9 – Đề 07', 11;
  execute 'update public.problems p set lenh_ve_mau = $1 from public.de_thi_cau c join public.de_thi d on d.id = c.de_thi_id where c.problem_id = p.id and d.ten = $2 and c.thu_tu = $3'
    using 'diem O(0;0)
diem A(-6;-3)
diem B(-4;-3)
diem C(4;-3)
diem I(0;-3)
diem M(-4.82;1.31)
diem N(-1.84;-4.65)
duongtron O 5
doan AC
doan AM AN
doan MN AO
doan OI OM ON
giao H MN AO
giao K MN AC
gocvuong OIC
gocvuong AMO
duongtron duongkinh AO T netdut
an T', 'Đề ôn tập cuối kì I – Toán 9 – Đề 08', 9;
  execute 'update public.problems p set lenh_ve_mau = $1 from public.de_thi_cau c join public.de_thi d on d.id = c.de_thi_id where c.problem_id = p.id and d.ten = $2 and c.thu_tu = $3'
    using 'diem O(0;0)
diem A(-6;-3)
diem B(-4;-3)
diem C(4;-3)
diem I(0;-3)
diem M(-4.82;1.31)
diem N(-1.84;-4.65)
duongtron O 5
doan AC
doan AM AN
doan MN AO
doan OI OM ON
giao H MN AO
giao K MN AC
gocvuong OIC
gocvuong AMO
duongtron duongkinh AO T netdut
an T', 'Đề ôn tập cuối kì I – Toán 9 – Đề 08', 10;
  execute 'update public.problems p set lenh_ve_mau = $1 from public.de_thi_cau c join public.de_thi d on d.id = c.de_thi_id where c.problem_id = p.id and d.ten = $2 and c.thu_tu = $3'
    using 'diem O(0;0)
diem A(-6;-3)
diem B(-4;-3)
diem C(4;-3)
diem I(0;-3)
diem M(-4.82;1.31)
diem N(-1.84;-4.65)
duongtron O 5
doan AC
doan AM AN
doan MN AO
doan OI OM ON
giao H MN AO
giao K MN AC
gocvuong OIC
gocvuong AMO
duongtron duongkinh AO T netdut
an T', 'Đề ôn tập cuối kì I – Toán 9 – Đề 08', 11;
  execute 'update public.problems p set lenh_ve_mau = $1 from public.de_thi_cau c join public.de_thi d on d.id = c.de_thi_id where c.problem_id = p.id and d.ten = $2 and c.thu_tu = $3'
    using 'diem A(-5;0)
diem B(5;0)
diem O(0;0)
diem C(-3;0)
diem D(-3;4)
diem E(-3;-4)
diem M(-1;0)
diem Q(2;0)
diem K(0.2;2.4)
an Q
duongtron O 5
doan AB
doan DE
tugiac ADME
doan BD
netdut EK
gocvuong DCA
gocvuong MKB
duongtron duongkinh MB Q netdut', 'Đề ôn tập cuối kì I – Toán 9 – Đề 09', 9;
  execute 'update public.problems p set lenh_ve_mau = $1 from public.de_thi_cau c join public.de_thi d on d.id = c.de_thi_id where c.problem_id = p.id and d.ten = $2 and c.thu_tu = $3'
    using 'diem A(-5;0)
diem B(5;0)
diem O(0;0)
diem C(-3;0)
diem D(-3;4)
diem E(-3;-4)
diem M(-1;0)
diem Q(2;0)
diem K(0.2;2.4)
an Q
duongtron O 5
doan AB
doan DE
tugiac ADME
doan BD
netdut EK
gocvuong DCA
gocvuong MKB
duongtron duongkinh MB Q netdut', 'Đề ôn tập cuối kì I – Toán 9 – Đề 09', 10;
  execute 'update public.problems p set lenh_ve_mau = $1 from public.de_thi_cau c join public.de_thi d on d.id = c.de_thi_id where c.problem_id = p.id and d.ten = $2 and c.thu_tu = $3'
    using 'diem A(-5;0)
diem B(5;0)
diem O(0;0)
diem C(-3;0)
diem D(-3;4)
diem E(-3;-4)
diem M(-1;0)
diem Q(2;0)
diem K(0.2;2.4)
an Q
duongtron O 5
doan AB
doan DE
tugiac ADME
doan BD
netdut EK
gocvuong DCA
gocvuong MKB
duongtron duongkinh MB Q netdut', 'Đề ôn tập cuối kì I – Toán 9 – Đề 09', 11;
  execute 'update public.problems p set lenh_ve_mau = $1 from public.de_thi_cau c join public.de_thi d on d.id = c.de_thi_id where c.problem_id = p.id and d.ten = $2 and c.thu_tu = $3'
    using 'diem A(0;6)
diem B(6;6)
diem C(6;0)
diem D(0;0)
diem E(6;2)
diem H(7.2;2.4)
diem K(8;0)
hinhvuong ABCD
duongthang DH
doan BK
doan CK
doan BD
netdut KE
gocvuong BHD
gocvuong BCD
duongtron duongkinh BD T netdut
an T', 'Đề ôn tập cuối kì I – Toán 9 – Đề 10', 9;
  execute 'update public.problems p set lenh_ve_mau = $1 from public.de_thi_cau c join public.de_thi d on d.id = c.de_thi_id where c.problem_id = p.id and d.ten = $2 and c.thu_tu = $3'
    using 'diem A(0;6)
diem B(6;6)
diem C(6;0)
diem D(0;0)
diem E(6;2)
diem H(7.2;2.4)
diem K(8;0)
hinhvuong ABCD
duongthang DH
doan BK
doan CK
doan BD
netdut KE
gocvuong BHD
gocvuong BCD
duongtron duongkinh BD T netdut
an T', 'Đề ôn tập cuối kì I – Toán 9 – Đề 10', 10;
  execute 'update public.problems p set lenh_ve_mau = $1 from public.de_thi_cau c join public.de_thi d on d.id = c.de_thi_id where c.problem_id = p.id and d.ten = $2 and c.thu_tu = $3'
    using 'diem A(0;6)
diem B(6;6)
diem C(6;0)
diem D(0;0)
diem E(6;2)
diem H(7.2;2.4)
diem K(8;0)
hinhvuong ABCD
duongthang DH
doan BK
doan CK
doan BD
netdut KE
gocvuong BHD
gocvuong BCD
duongtron duongkinh BD T netdut
an T', 'Đề ôn tập cuối kì I – Toán 9 – Đề 10', 11;
end $ve$;

-- Xem lại
select d.ten, count(c.*) as so_cau, sum(c.he_so) as tong_diem
from public.de_thi d join public.de_thi_cau c on c.de_thi_id = d.id
where d.khoi_lop = 9 and d.ten like 'Đề ôn tập cuối kì I – Toán 9%' group by d.id order by d.ten;
