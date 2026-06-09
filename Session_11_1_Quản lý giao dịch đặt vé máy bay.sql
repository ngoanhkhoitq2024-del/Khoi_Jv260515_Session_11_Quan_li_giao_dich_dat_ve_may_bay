-- Bảng flights
CREATE TABLE flights (
    flight_id SERIAL PRIMARY KEY,
    flight_name VARCHAR(100),
    available_seats INT  -- Số ghế còn trống
);
-- Bảng bookings
CREATE TABLE bookings (
    booking_id SERIAL PRIMARY KEY,
    flight_id INT REFERENCES flights (flight_id),
    customer_name VARCHAR(100)
);
INSERT INTO flights (flight_name, available_seats)
VALUES ('VN123', 3),
       ('VN456', 2);

BEGIN;
-- Giảm số ghế của chuyến bay 'VN123' đi 1
UPDATE flights
SET available_seats = available_seats - 1
WHERE flight_name = 'VN123';
-- Thêm bản ghi đặt vé của khách hàng 'Nguyen Van A'
INSERT INTO bookings(flight_id, customer_name)
VALUES ('1','Nguyễn Văn A');
COMMIT;

SELECT * FROM flights;
SELECT * FROM bookings;

-- Mô phỏng lỗi và Rollback
BEGIN;
UPDATE flights
SET available_seats = available_seats - 1
WHERE flight_name = 'VN123';
-- Thực hiện lại các bước trên nhưng nhập sai flight_id trong bảng bookings
INSERT INTO bookings(flight_id, customer_name)
VALUES ('60','Nguyễn Văn A');
-- Gọi ROLLBACK; để hủy toàn bộ thay đổi
ROLLBACK;
