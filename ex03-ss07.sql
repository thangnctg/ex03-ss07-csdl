/* Cơ chế Short-circuit giúp EXISTS dừng quét ngay khi tìm thấy bản ghi đầu tiên khớp điều kiện thay vì quét toàn bộ danh sách. 
Trong hệ thống 5 triệu users, điều này giúp tiết kiệm tài nguyên bộ nhớ và tránh lỗi sai logic khi gặp giá trị NULL như NOT IN. 
Vì vậy, bạn B tối ưu được hiệu năng xử lý dữ liệu lớn tốt hơn */


-- code
select email
from Students s
where not exists (
select 1 
from Payments p 
where p.student_id = s.id 
and year(p.payment_date) = 2024
);