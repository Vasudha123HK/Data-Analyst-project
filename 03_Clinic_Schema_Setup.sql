-- Clinic Management System Schema + Sample Data
-- SQL dialect: PostgreSQL-compatible ANSI SQL

DROP TABLE IF EXISTS expenses;
DROP TABLE IF EXISTS clinic_sales;
DROP TABLE IF EXISTS customer;
DROP TABLE IF EXISTS clinics;

CREATE TABLE clinics (
    cid VARCHAR(32) PRIMARY KEY,
    clinic_name VARCHAR(120) NOT NULL,
    city VARCHAR(80) NOT NULL,
    state VARCHAR(80) NOT NULL,
    country VARCHAR(80) NOT NULL
);

CREATE TABLE customer (
    uid VARCHAR(32) PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    mobile VARCHAR(20)
);

CREATE TABLE clinic_sales (
    oid VARCHAR(32) PRIMARY KEY,
    uid VARCHAR(32) NOT NULL REFERENCES customer(uid),
    cid VARCHAR(32) NOT NULL REFERENCES clinics(cid),
    amount NUMERIC(12, 2) NOT NULL CHECK (amount >= 0),
    datetime TIMESTAMP NOT NULL,
    sales_channel VARCHAR(40) NOT NULL
);

CREATE TABLE expenses (
    eid VARCHAR(32) PRIMARY KEY,
    cid VARCHAR(32) NOT NULL REFERENCES clinics(cid),
    description VARCHAR(200),
    amount NUMERIC(12, 2) NOT NULL CHECK (amount >= 0),
    datetime TIMESTAMP NOT NULL
);

INSERT INTO clinics (cid, clinic_name, city, state, country) VALUES
('cnc-001', 'CityCare Central', 'Bengaluru', 'Karnataka', 'India'),
('cnc-002', 'CityCare East', 'Bengaluru', 'Karnataka', 'India'),
('cnc-003', 'HealthFirst North', 'Delhi', 'Delhi', 'India'),
('cnc-004', 'HealthFirst South', 'Chennai', 'Tamil Nadu', 'India'),
('cnc-005', 'Wellness Hub', 'Mumbai', 'Maharashtra', 'India');

INSERT INTO customer (uid, name, mobile) VALUES
('cus-001', 'Aman Verma', '9800000001'),
('cus-002', 'Bhavna Iyer', '9800000002'),
('cus-003', 'Chirag Shah', '9800000003'),
('cus-004', 'Divya Menon', '9800000004'),
('cus-005', 'Esha Nair', '9800000005'),
('cus-006', 'Farhan Ali', '9800000006'),
('cus-007', 'Gita Rao', '9800000007'),
('cus-008', 'Harsh Patel', '9800000008');

INSERT INTO clinic_sales (oid, uid, cid, amount, datetime, sales_channel) VALUES
('ord-001', 'cus-001', 'cnc-001', 12000, '2021-01-10 10:00:00', 'online'),
('ord-002', 'cus-002', 'cnc-001', 18000, '2021-01-12 15:30:00', 'walkin'),
('ord-003', 'cus-003', 'cnc-002', 21000, '2021-01-18 09:20:00', 'partner'),
('ord-004', 'cus-004', 'cnc-003', 15000, '2021-02-03 11:00:00', 'online'),
('ord-005', 'cus-005', 'cnc-004',  9000, '2021-02-09 17:00:00', 'walkin'),
('ord-006', 'cus-006', 'cnc-005', 25000, '2021-02-21 12:45:00', 'online'),
('ord-007', 'cus-001', 'cnc-003', 30000, '2021-03-04 14:00:00', 'partner'),
('ord-008', 'cus-007', 'cnc-001', 11000, '2021-03-17 16:10:00', 'walkin'),
('ord-009', 'cus-008', 'cnc-002', 22000, '2021-03-20 13:50:00', 'online'),
('ord-010', 'cus-002', 'cnc-004', 19000, '2021-04-05 09:30:00', 'partner'),
('ord-011', 'cus-003', 'cnc-005', 28000, '2021-04-08 10:15:00', 'walkin'),
('ord-012', 'cus-004', 'cnc-001', 24000, '2021-04-26 18:30:00', 'online'),
('ord-013', 'cus-005', 'cnc-002', 17000, '2021-05-11 10:10:00', 'online'),
('ord-014', 'cus-006', 'cnc-003', 26000, '2021-05-15 11:40:00', 'walkin'),
('ord-015', 'cus-007', 'cnc-004', 13000, '2021-05-19 14:20:00', 'partner'),
('ord-016', 'cus-008', 'cnc-005', 32000, '2021-06-07 16:00:00', 'online');

INSERT INTO expenses (eid, cid, description, amount, datetime) VALUES
('exp-001', 'cnc-001', 'Staff salary', 12000, '2021-01-31 20:00:00'),
('exp-002', 'cnc-002', 'Medical supplies',  9000, '2021-01-31 20:00:00'),
('exp-003', 'cnc-003', 'Utilities',        10000, '2021-02-28 20:00:00'),
('exp-004', 'cnc-004', 'Marketing',         7000, '2021-02-28 20:00:00'),
('exp-005', 'cnc-005', 'Rent',             14000, '2021-02-28 20:00:00'),
('exp-006', 'cnc-001', 'Consumables',       8000, '2021-03-31 20:00:00'),
('exp-007', 'cnc-002', 'Repairs',           6000, '2021-03-31 20:00:00'),
('exp-008', 'cnc-003', 'Staff salary',     13000, '2021-03-31 20:00:00'),
('exp-009', 'cnc-004', 'Medical supplies',  9500, '2021-04-30 20:00:00'),
('exp-010', 'cnc-005', 'Utilities',        11000, '2021-04-30 20:00:00'),
('exp-011', 'cnc-001', 'Marketing',         7500, '2021-05-31 20:00:00'),
('exp-012', 'cnc-002', 'Rent',             10500, '2021-05-31 20:00:00'),
('exp-013', 'cnc-003', 'Consumables',       9800, '2021-05-31 20:00:00'),
('exp-014', 'cnc-004', 'Repairs',           7200, '2021-06-30 20:00:00'),
('exp-015', 'cnc-005', 'Staff salary',     15000, '2021-06-30 20:00:00');
