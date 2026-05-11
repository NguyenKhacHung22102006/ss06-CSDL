SELECT hotel_id, MIN(price_per_night) as min_price
FROM Rooms
GROUP BY hotel_id;
/*
Lỗi xảy ra vì đưa cột room_name vào SELECT nhưng không nằm trong GROUP BY và cũng không phải là hàm tổng hợp.
Khi dùng GROUP BY hotel_id, dữ liệu được gom theo từng khách sạn. Mỗi nhóm chỉ trả về 1 dòng kết quả. Tuy nhiên, trong mỗi khách sạn có nhiều phòng (nhiều room_name khác nhau), nên hệ thống không biết phải chọn tên phòng nào để hiển thị.
*/