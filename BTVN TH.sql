-- GROUP BY sẽ nhóm theo id của khách hàng, tên khách, đánh giá về khách sạn 
-- khi đó  cùng 1 khách hàng  đặt Ks 3 sao hoắc 5 sao nó sẽ hiển thị 2 bản ghi

-- Có những đơn hàng được hoàn tiền 1 phần nên total_price bị lưu là số âm thì để total_price > 0 ở phần WHERE để lọc
CREATE database btth;
use btth;

create table Users(
	user_id int primary key,
    user_name varchar(50)
);
create table Hotels (
	hotel_id int primary key,
    rating tinyint
);
create table Bookings(
	booking_id int primary key,
    status varchar(10),
    total_price double,
    user_id int,
    hotel_id int,
    foreign key (user_id) references Users(user_id),
    foreign key (hotel_id) references Hotels(hotel_id)
);


-- USERS
INSERT INTO Users (user_id, user_name) VALUES
(1, 'An'),
(2, 'Binh'),
(3, 'Chi'),
(4, 'Dung'),
(5, 'Huy');

-- HOTELS
INSERT INTO Hotels (hotel_id, rating) VALUES
(101, 3),
(102, 4),
(103, 5),
(104, 4),
(105, 3);

-- BOOKINGS
INSERT INTO Bookings (booking_id, status, total_price, user_id, hotel_id) VALUES
(1001, 'COMPLETED', 25000000, 1, 101),
(1002, 'CANCELLED', 30000000, 1, 102),
(1003, 'COMPLETED', 45000000, 2, 103),
(1004, 'PENDING',   15000000, 3, 101),
(1005, 'COMPLETED', 50000000, 3, 104),
(1006, 'COMPLETED', 20000000, 4, 105),
(1007, 'CANCELLED', 35000000, 5, 103),
(1008, 'COMPLETED', 40000000, 2, 102),
(1009, 'PENDING',   18000000, 4, 104),
(1010, 'COMPLETED', 60000000, 5, 103);

SELECT u.user_name, h.rating AS hotel_rating, SUM(b.total_price) AS total_spent
FROM Bookings b
JOIN Users u ON b.user_id = u.user_id
JOIN Hotels h ON b.hotel_id = h.hotel_id
WHERE b.status = 'COMPLETED' AND b.total_price > 0
GROUP BY u.user_id, u.user_name, h.rating
HAVING SUM(b.total_price) > 50000000
ORDER BY h.rating DESC,total_spent DESC;