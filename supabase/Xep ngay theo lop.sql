-- Xếp lại ngày cho các câu trắc nghiệm / đúng sai / trả lời ngắn:
-- mỗi khối lớp bắt đầu từ hôm nay, mỗi ngày 1 câu
update public.problems p
set ngay_dang = (now() at time zone 'Asia/Ho_Chi_Minh')::date + (x.stt - 1)::int
from (
  select id, row_number() over (partition by khoi_lop order by ngay_dang, id) as stt
  from public.problems
  where loai <> 'tu_luan'
) x
where p.id = x.id;

select khoi_lop, ngay_dang, loai, chu_de from public.problems
where loai <> 'tu_luan' order by khoi_lop, ngay_dang;
