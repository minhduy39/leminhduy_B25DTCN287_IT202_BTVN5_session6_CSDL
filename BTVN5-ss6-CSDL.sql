/*
	1. Giải thích:
    - Trong toán học SQL, NOT IN tương đương với một chuỗi các phép so sánh AND NOT (=)
    - Vấn đề: Trong SQL, bất kỳ phép so sánh nào với NULL đều không trả về True hay False, mà trả về Unknown (Không xác định).
    - Hệ quả: Theo bảng logic của phép AND, chỉ cần một vế là Unknown, toàn bộ biểu thức sẽ không bao giờ đạt được trạng thái True.
    
    2. Thiết kế giải pháp an toàn:
	- Cách 1 (Sửa Subquery): Thêm điều kiện WHERE room_id IS NOT NULL vào trong câu truy vấn con để đảm bảo danh sách so sánh luôn sạch.
    - Cách 2 (Dùng LEFT JOIN + IS NULL): Đây là cách tiếp cận Anti-Join mà chúng ta đã thảo luận ở các bài trước. Cách này an toàn tuyệt đối vì nó không dựa trên phép so sánh NOT IN
*/

-- Code tối ưu: sử dụng IS NULL và LEFT JOIN
SELECT 
    r.room_id, 
    r.room_name
FROM Rooms r
LEFT JOIN Bookings b 
ON r.room_id = b.room_id
WHERE b.room_id IS NULL; -- Lọc ra những phòng không có sự tương ứng trong bảng Bookings