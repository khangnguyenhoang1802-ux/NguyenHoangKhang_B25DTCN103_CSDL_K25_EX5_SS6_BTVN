/*
	Toán học logic: Nếu danh sách Subquery chứa một giá trị NULL, thì x NOT IN (a, b, NULL) tương đương với logic (x != a) AND (x != b) AND (x != NULL).
	Thảm họa: Vì x != NULL trả về UNKNOWN, cả biểu thức logic trở thành UNKNOWN (được coi là FALSE trong mệnh đề WHERE). Do đó, hệ thống không trả về kết quả nào cả, dù thực tế có rất nhiều phòng chưa được đặt.
    giải pháp: 
		Cách 1: Dùng NOT EXISTS (Khuyên dùng): Đây là cách an toàn nhất vì nó không bị ảnh hưởng bởi giá trị NULL trong bảng Bookings. NOT EXISTS kiểm tra sự tồn tại của bản ghi, nếu không tìm thấy bản ghi khớp, nó trả về TRUE.
		Cách 2: Dùng LEFT JOIN + IS NULL: Liên kết bảng Rooms với bảng Bookings. Những room_id không có trong Bookings sẽ có cột Bookings.room_id là NULL. Sau đó, ta lọc các hàng có giá trị NULL này.
*/
SELECT 
    R.room_id, 
    R.room_name
FROM 
    Rooms R
WHERE 
    NOT EXISTS (
        SELECT 1 
        FROM Bookings B 
        WHERE B.room_id = R.room_id
    );