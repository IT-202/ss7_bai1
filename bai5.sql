USE dtb_ss7;

-- Scalar Subquery trong SELECT cho phép lấy một giá trị duy nhất (ví dụ: giá trung bình toàn hệ thống) và gắn giá trị đó vào từng dòng dữ liệu chi tiết.
-- Query ngoài vẫn giữ nguyên từng khóa học (title, price)
-- Đồng thời vẫn truy cập được dữ liệu tổng quan như AVG(price) của toàn bộ bảng.
-- Nếu dùng GROUP BY thông thường, dữ liệu sẽ bị gộp lại và mất chi tiết từng khóa học.

-- Câu SQL 
SELECT 
    title,
    price,
    price - (
        SELECT AVG(price)
        FROM Courses
    ) AS Price_Difference
FROM Courses;