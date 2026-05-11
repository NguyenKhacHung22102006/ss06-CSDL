select city, SUM(total_price) as revenue
from booking
where status = 'completed'
group by city
having sum(total_price) > 0;
/*
	Lỗi xảy ra vì dùng SUM(total_price) trong WHERE.
WHERE chạy trước khi gom nhóm
Lúc này SUM chưa được tính
Nhưng câu lệnh lại yêu cầu:
SUM(total_price) > 0 trong WHERE → database không hiểu → lỗi
*/