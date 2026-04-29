drop database if exists ss6_bt2;
create database ss6_bt2;
use ss6_bt2;

CREATE TABLE Rooms (
    room_id          INT PRIMARY KEY AUTO_INCREMENT,
    hotel_id         INT NOT NULL,
    room_name        VARCHAR(100) NOT NULL,
    price_per_night  DECIMAL(10,2) NOT NULL,
    room_type        VARCHAR(50),
    is_available     BOOLEAN DEFAULT TRUE,
    created_at       DATETIME DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO Rooms (hotel_id, room_name, price_per_night, room_type) VALUES
-- Khách sạn 1
(1, 'Standard Room', 850000.00, 'Standard'),
(1, 'Deluxe Room', 1250000.00, 'Deluxe'),
(1, 'Superior Room', 950000.00, 'Superior'),
(1, 'Executive Suite', 2500000.00, 'Suite'),

-- Khách sạn 2
(2, 'Single Room', 650000.00, 'Single'),
(2, 'Double Room', 780000.00, 'Double'),
(2, 'Family Room', 1450000.00, 'Family'),
(2, 'VIP Room', 3200000.00, 'VIP'),

-- Khách sạn 3
(3, 'Economy Room', 450000.00, 'Economy'),
(3, 'Standard Twin', 720000.00, 'Standard'),
(3, 'Deluxe King', 1350000.00, 'Deluxe'),
(3, 'Penthouse', 4500000.00, 'Penthouse'),

-- Khách sạn 4 (để test nhiều phòng cùng giá min)
(4, 'Basic Room A', 550000.00, 'Basic'),
(4, 'Basic Room B', 550000.00, 'Basic'),
(4, 'Premium Room', 980000.00, 'Premium');

SELECT 
    r.hotel_id, 
    r.room_name, 
    r.price_per_night AS cheapest_price 
FROM Rooms r
JOIN (
    SELECT 
        hotel_id, 
        MIN(price_per_night) AS min_price 
    FROM Rooms 
    GROUP BY hotel_id
) minp 
    ON r.hotel_id = minp.hotel_id 
   AND r.price_per_night = minp.min_price
ORDER BY r.hotel_id;