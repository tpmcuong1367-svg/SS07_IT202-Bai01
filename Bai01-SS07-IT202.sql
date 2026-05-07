-- Bản chất toán tử =
-- Trong toán học cũng như trong SQL, toán tử = là một toán tử so sánh đơn trị (Scalar Comparison). Nó yêu cầu hai vế phải có cùng số lượng giá trị.
-- Vế trái: price (một giá trị duy nhất của dòng hiện tại đang xét).
-- Vế phải: Subquery. Để phép gán = hợp lệ, Subquery bắt buộc phải trả về duy nhất một giá trị (1 cột và 1 dòng).
-- Tại sao hệ thống "sập"?
-- Xung đột: SQL không thể hiểu bạn muốn so sánh price với giá trị nào trong tập hợp đó bằng toán tử =. Nó không thể thực hiện phép tính: price = {200, 300, 500}. Điều này dẫn đến lỗi runtime mà bạn thấy.
-- 2.Sửa câu lệnh SQL
SELECT title, price
FROM Courses
WHERE price IN (
    SELECT price 
    FROM Courses 
    WHERE instructor_id = 5
);