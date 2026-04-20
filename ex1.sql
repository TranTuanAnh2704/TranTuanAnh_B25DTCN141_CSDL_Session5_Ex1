CREATE DATABASE BTVN_SS5;
USE BTVN_SS5;

-- Hiện trường giả: Một bạn Fresher vừa viết đoạn mã lấy dữ liệu đưa lên môi trường test:
SELECT restaurant_name, address, rating
FROM Restaurants
WHERE district = 'Quận 1' OR district = 'Quận 3' AND rating > 4.0;

-- Phân tích: Trong SQL, toán tử AND có độ ưu tiên cao hơn OR. Khi không có dấu ngoặc đơn, hệ thống sẽ thực thi các biểu thức có AND trước, sau đó mới đến OR.

-- Sửa:
SELECT restaurant_name, address, rating
FROM Restaurants
WHERE 	(district = 'Quận 1' OR district = 'Quận 3') 
		AND rating > 4.0;