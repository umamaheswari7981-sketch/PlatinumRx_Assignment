-- create and use the database
CREATE DATABASE IF NOT EXISTS platinum_assignment;
USE platinum_assignment;

-- USERS: customers/guests
CREATE TABLE IF NOT EXISTS users (
  user_id INT AUTO_INCREMENT PRIMARY KEY,
  full_name VARCHAR(100) NOT NULL,
  email VARCHAR(100),
  phone VARCHAR(20),
  created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- ITEMS: goods/services with price/rate
CREATE TABLE IF NOT EXISTS items (
  item_id INT AUTO_INCREMENT PRIMARY KEY,
  item_name VARCHAR(100) NOT NULL,
  item_rate DECIMAL(10,2) NOT NULL,   -- price per unit
  created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- BOOKINGS: a booking/reservation
CREATE TABLE IF NOT EXISTS bookings (
  booking_id INT AUTO_INCREMENT PRIMARY KEY,
  user_id INT NOT NULL,
  room_no VARCHAR(20),
  booking_date DATE NOT NULL,          -- date of booking / stay
  checkin DATETIME,
  checkout DATETIME,
  created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (user_id) REFERENCES users(user_id)
);

-- BOOKING_COMMERCIALS: line items billed under a booking (quantity * item_rate)
CREATE TABLE IF NOT EXISTS booking_commercials (
  bc_id INT AUTO_INCREMENT PRIMARY KEY,
  booking_id INT NOT NULL,
  item_id INT NOT NULL,
  item_quantity INT NOT NULL DEFAULT 1,
  bill_date DATE NOT NULL,
  note VARCHAR(255),
  created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (booking_id) REFERENCES bookings(booking_id),
  FOREIGN KEY (item_id) REFERENCES items(item_id)
);
-- Sample users
INSERT INTO users (full_name, email, phone) VALUES
('Asha Kumar', 'asha.k@example.com', '9876543210'),
('Rahul Singh', 'rahul.s@example.com', '9123456780'),
('Sara Patel', 'sara.p@example.com', '9012345678');

-- Sample items (food/services)
INSERT INTO items (item_name, item_rate) VALUES
('Room Rent - Deluxe', 2500.00),
('Breakfast Buffet', 350.00),
('Laundry Service', 120.00),
('Spa Session', 1500.00);

-- Sample bookings
INSERT INTO bookings (user_id, room_no, booking_date, checkin, checkout) VALUES
(1, 'D101', '2021-11-03', '2021-11-03 14:00:00', '2021-11-05 10:00:00'),
(2, 'A302', '2021-10-25', '2021-10-25 15:00:00', '2021-10-26 12:00:00'),
(3, 'C210', '2021-11-15', '2021-11-15 13:00:00', '2021-11-16 11:00:00'),
(1, 'D101', '2021-12-01', '2021-12-01 13:00:00', '2021-12-03 10:00:00');

-- Sample booking commercial line items
INSERT INTO booking_commercials (booking_id, item_id, item_quantity, bill_date, note) VALUES
(1, 1, 2, '2021-11-03', '2 nights room rent'), -- booking 1: 2 nights room
(1, 2, 2, '2021-11-04', '2 breakfasts'),
(2, 1, 1, '2021-10-25', '1 night room rent'),
(2, 3, 3, '2021-10-25', '3 laundry items'),
(3, 4, 1, '2021-11-15', 'spa session'),
(4, 1, 2, '2021-12-01', '2 nights room rent'),
(4, 2, 2, '2021-12-02', '2 breakfasts');

SELECT * FROM users;
SELECT * FROM items;
SELECT * FROM bookings ORDER BY booking_date;
SELECT * FROM booking_commercials ORDER BY bill_date;
