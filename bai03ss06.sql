SELECT user_id
FROM bookings
GROUP BY user_id
HAVING COUNT(*) >= 10 AND SUM(CASE WHEN status = 'CANCELLED' THEN 1 ELSE 0 END) > 5;
/*
Gom dữ liệu theo user_id bằng GROUP BY
Đếm tổng số đơn bằng COUNT(*)
Đếm số đơn bị hủy bằng cách:
Nếu status = 'CANCELLED' -> tính 1
Ngược lại -> tính 0
Dùng SUM() để cộng lại
 Như vậy chỉ đếm đúng các đơn bị hủy trong mỗi user
Cuối cùng dùng HAVING để lọc user:
Tổng đơn ≥ 10
Đơn hủy > 5
*/