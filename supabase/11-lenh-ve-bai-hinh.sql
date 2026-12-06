-- =====================================================================
-- HỌC TOÁN MỖI NGÀY · Lệnh vẽ sẵn cho các bài hình
-- Cột lenh_ve_mau: lệnh vẽ (VeHinh) dựng lại đúng hình của đề. Ở trang Thi thử
-- và Bài hôm nay, khung "Vẽ hình (không bắt buộc)" sẽ điền sẵn các lệnh này
-- để học sinh vẽ thêm đường phụ.
-- Chạy trong Supabase > SQL Editor > Run (SAU file "De on tap cuoi ki I.sql").
-- Chạy lại nhiều lần cũng không sao. File này KHÔNG chứa đáp án.
-- =====================================================================

alter table public.problems add column if not exists lenh_ve_mau text
  check (lenh_ve_mau is null or char_length(lenh_ve_mau) <= 3000);

-- Đề ôn tập cuối kì I – Toán 6 – Đề 01
update public.problems p set lenh_ve_mau = 'diem A(0;0)
diem B(20;0)
diem C(20;9)
diem D(12;9)
diem E(12;15)
diem F(0;15)
diem G(20;15)
an ABCDEFG
dagiac ABCDEF
mau cam
netdut EG GC
mau den
doan AB=20m
doan AF=15m
doan DC=8m
doan GC=6m netdut'
from public.de_thi_cau c join public.de_thi d on d.id = c.de_thi_id
where c.problem_id = p.id and d.ten = 'Đề ôn tập cuối kì I – Toán 6 – Đề 01' and c.thu_tu = 18;  -- Bài 4a

update public.problems p set lenh_ve_mau = 'diem A(0;0)
diem B(20;0)
diem C(20;9)
diem D(12;9)
diem E(12;15)
diem F(0;15)
diem G(20;15)
an ABCDEFG
dagiac ABCDEF
mau cam
netdut EG GC
mau den
doan AB=20m
doan AF=15m
doan DC=8m
doan GC=6m netdut'
from public.de_thi_cau c join public.de_thi d on d.id = c.de_thi_id
where c.problem_id = p.id and d.ten = 'Đề ôn tập cuối kì I – Toán 6 – Đề 01' and c.thu_tu = 19;  -- Bài 4b

-- Đề ôn tập cuối kì I – Toán 6 – Đề 02
update public.problems p set lenh_ve_mau = 'diem A(0;0)
diem B(36;0)
diem C(36;24)
diem D(0;24)
diem E(16;0)
diem F(20;0)
an ABCDEF
doan EADCBF
doan DC=36m
doan BC=24m
mau cam
doan EF=4m netdut'
from public.de_thi_cau c join public.de_thi d on d.id = c.de_thi_id
where c.problem_id = p.id and d.ten = 'Đề ôn tập cuối kì I – Toán 6 – Đề 02' and c.thu_tu = 18;  -- Bài 4a

update public.problems p set lenh_ve_mau = 'diem A(0;0)
diem B(36;0)
diem C(36;24)
diem D(0;24)
diem E(16;0)
diem F(20;0)
an ABCDEF
doan EADCBF
doan DC=36m
doan BC=24m
mau cam
doan EF=4m netdut'
from public.de_thi_cau c join public.de_thi d on d.id = c.de_thi_id
where c.problem_id = p.id and d.ten = 'Đề ôn tập cuối kì I – Toán 6 – Đề 02' and c.thu_tu = 19;  -- Bài 4b

-- Đề ôn tập cuối kì I – Toán 6 – Đề 03
update public.problems p set lenh_ve_mau = 'diem A(0;0)
diem B(8;0)
diem C(8;6)
diem D(0;6)
diem E(0.4;0)
diem F(0.4;0.4)
diem G(0;0.4)
an ABCDEFG
tugiac ABCD
doan DC=8m
doan BC=6m
mau cam
doan EFG'
from public.de_thi_cau c join public.de_thi d on d.id = c.de_thi_id
where c.problem_id = p.id and d.ten = 'Đề ôn tập cuối kì I – Toán 6 – Đề 03' and c.thu_tu = 18;  -- Bài 4a

update public.problems p set lenh_ve_mau = 'diem A(0;0)
diem B(8;0)
diem C(8;6)
diem D(0;6)
diem E(0.4;0)
diem F(0.4;0.4)
diem G(0;0.4)
an ABCDEFG
tugiac ABCD
doan DC=8m
doan BC=6m
mau cam
doan EFG'
from public.de_thi_cau c join public.de_thi d on d.id = c.de_thi_id
where c.problem_id = p.id and d.ten = 'Đề ôn tập cuối kì I – Toán 6 – Đề 03' and c.thu_tu = 19;  -- Bài 4b

-- Đề ôn tập cuối kì I – Toán 6 – Đề 04
update public.problems p set lenh_ve_mau = 'diem A(0;0)
diem B(40;0)
diem C(40;24)
diem D(0;24)
diem E(24;0)
diem F(24;24)
an ABCDEF
tugiac ABCD
doan EF
doan AB=40m
doan BC=24m
bang AE AD'
from public.de_thi_cau c join public.de_thi d on d.id = c.de_thi_id
where c.problem_id = p.id and d.ten = 'Đề ôn tập cuối kì I – Toán 6 – Đề 04' and c.thu_tu = 18;  -- Bài 4a

update public.problems p set lenh_ve_mau = 'diem A(0;0)
diem B(40;0)
diem C(40;24)
diem D(0;24)
diem E(24;0)
diem F(24;24)
an ABCDEF
tugiac ABCD
doan EF
doan AB=40m
doan BC=24m
bang AE AD'
from public.de_thi_cau c join public.de_thi d on d.id = c.de_thi_id
where c.problem_id = p.id and d.ten = 'Đề ôn tập cuối kì I – Toán 6 – Đề 04' and c.thu_tu = 19;  -- Bài 4b

-- Đề ôn tập cuối kì I – Toán 6 – Đề 05
update public.problems p set lenh_ve_mau = 'diem A(0;0)
diem B(30;0)
diem C(30;20)
diem D(0;20)
diem E(4;0)
diem F(4;4)
diem G(0;4)
diem H(26;0)
diem I(26;4)
diem K(30;4)
diem L(30;16)
diem M(26;16)
diem N(26;20)
diem P(4;20)
diem Q(4;16)
diem R(0;16)
an ABCDEFGHIKLMNPQR
tugiac ABCD
mau cam
doan EFG HIK LMN PQR
mau den
doan AB=30m
doan BC=20m
doan AE=4m'
from public.de_thi_cau c join public.de_thi d on d.id = c.de_thi_id
where c.problem_id = p.id and d.ten = 'Đề ôn tập cuối kì I – Toán 6 – Đề 05' and c.thu_tu = 18;  -- Bài 4a

update public.problems p set lenh_ve_mau = 'diem A(0;0)
diem B(30;0)
diem C(30;20)
diem D(0;20)
diem E(4;0)
diem F(4;4)
diem G(0;4)
diem H(26;0)
diem I(26;4)
diem K(30;4)
diem L(30;16)
diem M(26;16)
diem N(26;20)
diem P(4;20)
diem Q(4;16)
diem R(0;16)
an ABCDEFGHIKLMNPQR
tugiac ABCD
mau cam
doan EFG HIK LMN PQR
mau den
doan AB=30m
doan BC=20m
doan AE=4m'
from public.de_thi_cau c join public.de_thi d on d.id = c.de_thi_id
where c.problem_id = p.id and d.ten = 'Đề ôn tập cuối kì I – Toán 6 – Đề 05' and c.thu_tu = 19;  -- Bài 4b

-- Đề ôn tập cuối kì I – Toán 8 – Đề 01
update public.problems p set lenh_ve_mau = 'diem A(0;3)
diem B(-3;0)
diem C(3;0)
diem D(-2;1)
diem E(2;1)
tamgiac ABC
doan AD=2m
doan DB=1m
doan DE=4m'
from public.de_thi_cau c join public.de_thi d on d.id = c.de_thi_id
where c.problem_id = p.id and d.ten = 'Đề ôn tập cuối kì I – Toán 8 – Đề 01' and c.thu_tu = 16;  -- Bài 41

update public.problems p set lenh_ve_mau = 'diem O(0;0)
diem A(-3;0)
diem C(3;0)
diem D(0;4)
diem B(0;-4)
diem K(3;-4)
tugiac ABCD
doan AC BD
doan BK KC AK
gocvuong BOC
duongcao OT AK netdut
giao P AK OB
giao L AK BC
netdut TB TC'
from public.de_thi_cau c join public.de_thi d on d.id = c.de_thi_id
where c.problem_id = p.id and d.ten = 'Đề ôn tập cuối kì I – Toán 8 – Đề 01' and c.thu_tu = 17;  -- Bài 42a

update public.problems p set lenh_ve_mau = 'diem O(0;0)
diem A(-3;0)
diem C(3;0)
diem D(0;4)
diem B(0;-4)
diem K(3;-4)
tugiac ABCD
doan AC BD
doan BK KC AK
gocvuong BOC
duongcao OT AK netdut
giao P AK OB
giao L AK BC
netdut TB TC'
from public.de_thi_cau c join public.de_thi d on d.id = c.de_thi_id
where c.problem_id = p.id and d.ten = 'Đề ôn tập cuối kì I – Toán 8 – Đề 01' and c.thu_tu = 18;  -- Bài 42b

update public.problems p set lenh_ve_mau = 'diem O(0;0)
diem A(-3;0)
diem C(3;0)
diem D(0;4)
diem B(0;-4)
diem K(3;-4)
tugiac ABCD
doan AC BD
doan BK KC AK
gocvuong BOC
duongcao OT AK netdut
giao P AK OB
giao L AK BC
netdut TB TC'
from public.de_thi_cau c join public.de_thi d on d.id = c.de_thi_id
where c.problem_id = p.id and d.ten = 'Đề ôn tập cuối kì I – Toán 8 – Đề 01' and c.thu_tu = 19;  -- Bài 42c

-- Đề ôn tập cuối kì I – Toán 8 – Đề 02
update public.problems p set lenh_ve_mau = 'diem O(0;0)
diem A(2.5;0)
diem A''(10;0)
diem B(2.5;1.5)
diem B''(10;6)
doan OA''
doan AB=20cm
doan A''B''
netdut OB''
gocvuong OAB
gocvuong OA''B''
doan OA=50cm
doan OA''=200cm'
from public.de_thi_cau c join public.de_thi d on d.id = c.de_thi_id
where c.problem_id = p.id and d.ten = 'Đề ôn tập cuối kì I – Toán 8 – Đề 02' and c.thu_tu = 16;  -- Bài 41

update public.problems p set lenh_ve_mau = 'diem B(-2;0)
diem C(2;0)
diem A(0;3)
diem M(0;0)
diem N(1;1.5)
diem D(2;3)
tamgiac ABC
doan AM BD DC
netdut AD MD
giao K AC BD
diem P(-0.67;2)
diem Q(2;2)
doan PQ
duongcao MT BD netdut
netdut AT'
from public.de_thi_cau c join public.de_thi d on d.id = c.de_thi_id
where c.problem_id = p.id and d.ten = 'Đề ôn tập cuối kì I – Toán 8 – Đề 02' and c.thu_tu = 17;  -- Bài 42a

update public.problems p set lenh_ve_mau = 'diem B(-2;0)
diem C(2;0)
diem A(0;3)
diem M(0;0)
diem N(1;1.5)
diem D(2;3)
tamgiac ABC
doan AM BD DC
netdut AD MD
giao K AC BD
diem P(-0.67;2)
diem Q(2;2)
doan PQ
duongcao MT BD netdut
netdut AT'
from public.de_thi_cau c join public.de_thi d on d.id = c.de_thi_id
where c.problem_id = p.id and d.ten = 'Đề ôn tập cuối kì I – Toán 8 – Đề 02' and c.thu_tu = 18;  -- Bài 42b

update public.problems p set lenh_ve_mau = 'diem B(-2;0)
diem C(2;0)
diem A(0;3)
diem M(0;0)
diem N(1;1.5)
diem D(2;3)
tamgiac ABC
doan AM BD DC
netdut AD MD
giao K AC BD
diem P(-0.67;2)
diem Q(2;2)
doan PQ
duongcao MT BD netdut
netdut AT'
from public.de_thi_cau c join public.de_thi d on d.id = c.de_thi_id
where c.problem_id = p.id and d.ten = 'Đề ôn tập cuối kì I – Toán 8 – Đề 02' and c.thu_tu = 19;  -- Bài 42c

-- Đề ôn tập cuối kì I – Toán 8 – Đề 03
update public.problems p set lenh_ve_mau = 'diem C(0;0)
diem A(-4.5;4.5)
diem B(4.5;4.5)
diem D(-1.5;-1.5)
diem E(1.5;-1.5)
netdut AB
doan AC=60m
doan CE=20m
doan BD
doan DE=15m'
from public.de_thi_cau c join public.de_thi d on d.id = c.de_thi_id
where c.problem_id = p.id and d.ten = 'Đề ôn tập cuối kì I – Toán 8 – Đề 03' and c.thu_tu = 16;  -- Bài 41

update public.problems p set lenh_ve_mau = 'diem A(0;0)
diem B(4;0)
diem D(4;5)
diem C(0;5)
tugiac ABDC
doan AD BC
giao M AD BC
diem K(2;0)
doan DK
duongcao AH DK netdut
giao G DK BC
netdut CH BH'
from public.de_thi_cau c join public.de_thi d on d.id = c.de_thi_id
where c.problem_id = p.id and d.ten = 'Đề ôn tập cuối kì I – Toán 8 – Đề 03' and c.thu_tu = 17;  -- Bài 42a

update public.problems p set lenh_ve_mau = 'diem A(0;0)
diem B(4;0)
diem D(4;5)
diem C(0;5)
tugiac ABDC
doan AD BC
giao M AD BC
diem K(2;0)
doan DK
duongcao AH DK netdut
giao G DK BC
netdut CH BH'
from public.de_thi_cau c join public.de_thi d on d.id = c.de_thi_id
where c.problem_id = p.id and d.ten = 'Đề ôn tập cuối kì I – Toán 8 – Đề 03' and c.thu_tu = 18;  -- Bài 42b

update public.problems p set lenh_ve_mau = 'diem A(0;0)
diem B(4;0)
diem D(4;5)
diem C(0;5)
tugiac ABDC
doan AD BC
giao M AD BC
diem K(2;0)
doan DK
duongcao AH DK netdut
giao G DK BC
netdut CH BH'
from public.de_thi_cau c join public.de_thi d on d.id = c.de_thi_id
where c.problem_id = p.id and d.ten = 'Đề ôn tập cuối kì I – Toán 8 – Đề 03' and c.thu_tu = 19;  -- Bài 42c

-- Đề ôn tập cuối kì I – Toán 8 – Đề 04
update public.problems p set lenh_ve_mau = 'diem A(0;0)
diem B(0;2.4)
diem C(0;6)
diem A''(5;2)
diem B''(6.5;5)
diem C''(8.75;9.5)
duongthang AA''
duongthang BB''
duongthang CC''
mau cam
duongthang AC
duongthang A''C''
mau den
doan AB=12m
doan BC=18m
doan A''B''=10m'
from public.de_thi_cau c join public.de_thi d on d.id = c.de_thi_id
where c.problem_id = p.id and d.ten = 'Đề ôn tập cuối kì I – Toán 8 – Đề 04' and c.thu_tu = 16;  -- Bài 41

update public.problems p set lenh_ve_mau = 'diem A(0;0)
diem B(4;0)
diem C(4;4)
diem D(0;4)
tugiac ABCD
diem E(2;0)
diem F(2;4)
doan EF DB CE
giao O AC BD
giao Q CE BD
duongcao AT CE netdut
netdut AC DT BT'
from public.de_thi_cau c join public.de_thi d on d.id = c.de_thi_id
where c.problem_id = p.id and d.ten = 'Đề ôn tập cuối kì I – Toán 8 – Đề 04' and c.thu_tu = 17;  -- Bài 42a

update public.problems p set lenh_ve_mau = 'diem A(0;0)
diem B(4;0)
diem C(4;4)
diem D(0;4)
tugiac ABCD
diem E(2;0)
diem F(2;4)
doan EF DB CE
giao O AC BD
giao Q CE BD
duongcao AT CE netdut
netdut AC DT BT'
from public.de_thi_cau c join public.de_thi d on d.id = c.de_thi_id
where c.problem_id = p.id and d.ten = 'Đề ôn tập cuối kì I – Toán 8 – Đề 04' and c.thu_tu = 18;  -- Bài 42b

update public.problems p set lenh_ve_mau = 'diem A(0;0)
diem B(4;0)
diem C(4;4)
diem D(0;4)
tugiac ABCD
diem E(2;0)
diem F(2;4)
doan EF DB CE
giao O AC BD
giao Q CE BD
duongcao AT CE netdut
netdut AC DT BT'
from public.de_thi_cau c join public.de_thi d on d.id = c.de_thi_id
where c.problem_id = p.id and d.ten = 'Đề ôn tập cuối kì I – Toán 8 – Đề 04' and c.thu_tu = 19;  -- Bài 42c

-- Đề ôn tập cuối kì I – Toán 8 – Đề 05
update public.problems p set lenh_ve_mau = 'diem A(1.5;3)
diem B(4.5;3)
diem C(6;0)
diem D(0;0)
tugiac ABCD
doan AC BD
giao O AC BD
doan AB=30m
doan DC=60m'
from public.de_thi_cau c join public.de_thi d on d.id = c.de_thi_id
where c.problem_id = p.id and d.ten = 'Đề ôn tập cuối kì I – Toán 8 – Đề 05' and c.thu_tu = 16;  -- Bài 41

update public.problems p set lenh_ve_mau = 'diem A(0;0)
diem B(4;0)
diem C(4;4)
diem D(0;4)
tugiac ABCD
diem M(1;0)
diem N(4;3)
diem P(0;1)
diem Q(3;4)
doan MNQPM
doan AQ
duongcao MT AQ netdut
giao S MQ NP
netdut MQ NP TN TP'
from public.de_thi_cau c join public.de_thi d on d.id = c.de_thi_id
where c.problem_id = p.id and d.ten = 'Đề ôn tập cuối kì I – Toán 8 – Đề 05' and c.thu_tu = 17;  -- Bài 42a

update public.problems p set lenh_ve_mau = 'diem A(0;0)
diem B(4;0)
diem C(4;4)
diem D(0;4)
tugiac ABCD
diem M(1;0)
diem N(4;3)
diem P(0;1)
diem Q(3;4)
doan MNQPM
doan AQ
duongcao MT AQ netdut
giao S MQ NP
netdut MQ NP TN TP'
from public.de_thi_cau c join public.de_thi d on d.id = c.de_thi_id
where c.problem_id = p.id and d.ten = 'Đề ôn tập cuối kì I – Toán 8 – Đề 05' and c.thu_tu = 18;  -- Bài 42b

update public.problems p set lenh_ve_mau = 'diem A(0;0)
diem B(4;0)
diem C(4;4)
diem D(0;4)
tugiac ABCD
diem M(1;0)
diem N(4;3)
diem P(0;1)
diem Q(3;4)
doan MNQPM
doan AQ
duongcao MT AQ netdut
giao S MQ NP
netdut MQ NP TN TP'
from public.de_thi_cau c join public.de_thi d on d.id = c.de_thi_id
where c.problem_id = p.id and d.ten = 'Đề ôn tập cuối kì I – Toán 8 – Đề 05' and c.thu_tu = 19;  -- Bài 42c

-- Xem lại: số câu đã có lệnh vẽ sẵn trong mỗi đề
select d.ten, count(*) filter (where p.lenh_ve_mau is not null) as so_cau_co_hinh
from public.de_thi d join public.de_thi_cau c on c.de_thi_id = d.id join public.problems p on p.id = c.problem_id
where d.danh_muc = 'cuoi_ki_1' group by d.ten order by d.ten;
