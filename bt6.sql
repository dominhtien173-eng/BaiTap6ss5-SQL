CREATE DATABASE vip_module;
USE vip_module;

CREATE TABLE users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    user_name VARCHAR(255) NOT NULL
);

CREATE TABLE hotels (
    hotel_id INT AUTO_INCREMENT PRIMARY KEY,
    hotel_name VARCHAR(255),
    star_rating INT
);

CREATE TABLE bookings (
    booking_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    hotel_id INT,
    status VARCHAR(50),
    total_price DECIMAL(15,2),
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(user_id),
    FOREIGN KEY (hotel_id) REFERENCES hotels(hotel_id)
);

INSERT INTO users (user_name) VALUES
('An'),('Binh'),('Cuong');

INSERT INTO hotels (hotel_name, star_rating) VALUES
('Hotel A',3),
('Hotel B',4),
('Hotel C',5);

INSERT INTO bookings (user_id, hotel_id, status, total_price) VALUES
(1,3,'COMPLETED',20000000),(1,3,'COMPLETED',20000000),(1,3,'COMPLETED',15000000),
(1,2,'COMPLETED',30000000),(1,2,'COMPLETED',25000000),

(2,3,'COMPLETED',10000000),(2,3,'COMPLETED',15000000),

(3,3,'COMPLETED',30000000),(3,3,'COMPLETED',30000000),
(3,3,'COMPLETED',10000000),

(1,3,'CANCELLED',50000000),
(1,3,'COMPLETED',-2000000);

SELECT 
    u.user_name,
    h.star_rating,
    SUM(b.total_price) AS total_spent
FROM bookings b
JOIN users u ON b.user_id = u.user_id
JOIN hotels h ON b.hotel_id = h.hotel_id
WHERE 
    b.status = 'COMPLETED'
    AND b.total_price > 0
GROUP BY 
    u.user_id,
    u.user_name,
    h.star_rating
HAVING 
    SUM(b.total_price) > 50000000
ORDER BY 
    h.star_rating DESC,
    total_spent DESC;