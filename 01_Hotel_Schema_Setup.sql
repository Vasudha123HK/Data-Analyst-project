-- Hotel Management System Schema + Sample Data
-- SQL dialect: PostgreSQL-compatible ANSI SQL

DROP TABLE IF EXISTS booking_commercials;
DROP TABLE IF EXISTS bookings;
DROP TABLE IF EXISTS items;
DROP TABLE IF EXISTS users;

CREATE TABLE users (
    user_id VARCHAR(32) PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    phone_number VARCHAR(20),
    mail_id VARCHAR(120),
    billing_address VARCHAR(255)
);

CREATE TABLE bookings (
    booking_id VARCHAR(32) PRIMARY KEY,
    booking_date TIMESTAMP NOT NULL,
    room_no VARCHAR(32) NOT NULL,
    user_id VARCHAR(32) NOT NULL REFERENCES users(user_id)
);

CREATE TABLE items (
    item_id VARCHAR(32) PRIMARY KEY,
    item_name VARCHAR(80) NOT NULL,
    item_rate NUMERIC(10, 2) NOT NULL CHECK (item_rate >= 0)
);

CREATE TABLE booking_commercials (
    id VARCHAR(32) PRIMARY KEY,
    booking_id VARCHAR(32) NOT NULL REFERENCES bookings(booking_id),
    bill_id VARCHAR(32) NOT NULL,
    bill_date TIMESTAMP NOT NULL,
    item_id VARCHAR(32) NOT NULL REFERENCES items(item_id),
    item_quantity NUMERIC(10, 2) NOT NULL CHECK (item_quantity >= 0)
);

INSERT INTO users (user_id, name, phone_number, mail_id, billing_address) VALUES
('usr-001', 'John Doe', '9700000001', 'john.doe@example.com', '12 Street A, ABC City'),
('usr-002', 'Jane Smith', '9700000002', 'jane.smith@example.com', '88 Street B, XYZ City'),
('usr-003', 'Rohan Kapoor', '9700000003', 'rohan.kapoor@example.com', '4 Park Road, Delhi'),
('usr-004', 'Anita Rao', '9700000004', 'anita.rao@example.com', '2 MG Road, Bengaluru'),
('usr-005', 'Vikram Singh', '9700000005', 'vikram.singh@example.com', '9 Hill View, Mumbai');

INSERT INTO items (item_id, item_name, item_rate) VALUES
('itm-001', 'Tawa Paratha', 18.00),
('itm-002', 'Mix Veg', 89.00),
('itm-003', 'Paneer Butter Masala', 220.00),
('itm-004', 'Mineral Water', 20.00),
('itm-005', 'Coffee', 60.00),
('itm-006', 'Biryani', 280.00);

INSERT INTO bookings (booking_id, booking_date, room_no, user_id) VALUES
('bk-1001', '2021-09-23 07:36:48', 'rm-101', 'usr-001'),
('bk-1002', '2021-10-03 10:15:00', 'rm-102', 'usr-001'),
('bk-1003', '2021-10-15 18:20:00', 'rm-205', 'usr-002'),
('bk-1004', '2021-10-29 20:10:00', 'rm-305', 'usr-003'),
('bk-1005', '2021-11-02 09:45:00', 'rm-103', 'usr-004'),
('bk-1006', '2021-11-11 12:30:00', 'rm-104', 'usr-005'),
('bk-1007', '2021-11-17 14:00:00', 'rm-201', 'usr-002'),
('bk-1008', '2021-12-01 08:15:00', 'rm-202', 'usr-003');

INSERT INTO booking_commercials (id, booking_id, bill_id, bill_date, item_id, item_quantity) VALUES
('bc-0001', 'bk-1001', 'bl-5001', '2021-09-23 12:03:22', 'itm-001', 3),
('bc-0002', 'bk-1001', 'bl-5001', '2021-09-23 12:03:22', 'itm-002', 1),
('bc-0003', 'bk-1001', 'bl-5001', '2021-09-23 12:03:22', 'itm-004', 2),

('bc-0004', 'bk-1002', 'bl-5002', '2021-10-03 13:00:00', 'itm-003', 3),
('bc-0005', 'bk-1002', 'bl-5002', '2021-10-03 13:00:00', 'itm-004', 4),

('bc-0006', 'bk-1003', 'bl-5003', '2021-10-15 19:00:00', 'itm-006', 2),
('bc-0007', 'bk-1003', 'bl-5003', '2021-10-15 19:00:00', 'itm-005', 2),

('bc-0008', 'bk-1004', 'bl-5004', '2021-10-29 21:05:00', 'itm-002', 4),
('bc-0009', 'bk-1004', 'bl-5004', '2021-10-29 21:05:00', 'itm-003', 1),

('bc-0010', 'bk-1005', 'bl-5005', '2021-11-02 11:20:00', 'itm-006', 1),
('bc-0011', 'bk-1005', 'bl-5005', '2021-11-02 11:20:00', 'itm-004', 2),

('bc-0012', 'bk-1006', 'bl-5006', '2021-11-11 13:10:00', 'itm-003', 2),
('bc-0013', 'bk-1006', 'bl-5006', '2021-11-11 13:10:00', 'itm-001', 5),

('bc-0014', 'bk-1007', 'bl-5007', '2021-11-17 15:30:00', 'itm-002', 2),
('bc-0015', 'bk-1007', 'bl-5007', '2021-11-17 15:30:00', 'itm-005', 3),

('bc-0016', 'bk-1008', 'bl-5008', '2021-12-01 09:05:00', 'itm-006', 1),
('bc-0017', 'bk-1008', 'bl-5008', '2021-12-01 09:05:00', 'itm-003', 1);
