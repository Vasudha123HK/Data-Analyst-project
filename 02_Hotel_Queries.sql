-- Hotel System Queries (Part A)
-- Run 01_Hotel_Schema_Setup.sql first.

-- Q1) For every user, get user_id and last booked room_no
WITH ranked_bookings AS (
    SELECT
        b.user_id,
        b.room_no,
        b.booking_date,
        ROW_NUMBER() OVER (
            PARTITION BY b.user_id
            ORDER BY b.booking_date DESC
        ) AS rn
    FROM bookings b
)
SELECT user_id, room_no AS last_booked_room_no
FROM ranked_bookings
WHERE rn = 1
ORDER BY user_id;

-- Q2) Get booking_id and total billing amount of every booking created in November 2021
SELECT
    b.booking_id,
    SUM(bc.item_quantity * i.item_rate) AS total_billing_amount
FROM bookings b
JOIN booking_commercials bc ON bc.booking_id = b.booking_id
JOIN items i ON i.item_id = bc.item_id
WHERE b.booking_date >= '2021-11-01'
  AND b.booking_date < '2021-12-01'
GROUP BY b.booking_id
ORDER BY b.booking_id;

-- Q3) Get bill_id and bill amount of all bills raised in October 2021 having bill amount > 1000
SELECT
    bc.bill_id,
    SUM(bc.item_quantity * i.item_rate) AS bill_amount
FROM booking_commercials bc
JOIN items i ON i.item_id = bc.item_id
WHERE bc.bill_date >= '2021-10-01'
  AND bc.bill_date < '2021-11-01'
GROUP BY bc.bill_id
HAVING SUM(bc.item_quantity * i.item_rate) > 1000
ORDER BY bill_amount DESC;

-- Q4) Determine the most ordered and least ordered item of each month in year 2021
WITH monthly_item_qty AS (
    SELECT
        DATE_TRUNC('month', bc.bill_date)::date AS month_start,
        i.item_id,
        i.item_name,
        SUM(bc.item_quantity) AS total_qty
    FROM booking_commercials bc
    JOIN items i ON i.item_id = bc.item_id
    WHERE bc.bill_date >= '2021-01-01'
      AND bc.bill_date < '2022-01-01'
    GROUP BY DATE_TRUNC('month', bc.bill_date)::date, i.item_id, i.item_name
),
ranked AS (
    SELECT
        month_start,
        item_id,
        item_name,
        total_qty,
        RANK() OVER (PARTITION BY month_start ORDER BY total_qty DESC) AS most_rank,
        RANK() OVER (PARTITION BY month_start ORDER BY total_qty ASC) AS least_rank
    FROM monthly_item_qty
)
SELECT
    month_start,
    item_id,
    item_name,
    total_qty,
    CASE
        WHEN most_rank = 1 THEN 'MOST_ORDERED'
        WHEN least_rank = 1 THEN 'LEAST_ORDERED'
    END AS item_category
FROM ranked
WHERE most_rank = 1 OR least_rank = 1
ORDER BY month_start, item_category DESC, item_name;

-- Q5) Find customers with the second highest bill value of each month in year 2021
WITH monthly_bills AS (
    SELECT
        DATE_TRUNC('month', bc.bill_date)::date AS month_start,
        bc.bill_id,
        b.user_id,
        u.name,
        SUM(bc.item_quantity * i.item_rate) AS bill_amount
    FROM booking_commercials bc
    JOIN bookings b ON b.booking_id = bc.booking_id
    JOIN users u ON u.user_id = b.user_id
    JOIN items i ON i.item_id = bc.item_id
    WHERE bc.bill_date >= '2021-01-01'
      AND bc.bill_date < '2022-01-01'
    GROUP BY DATE_TRUNC('month', bc.bill_date)::date, bc.bill_id, b.user_id, u.name
),
ranked AS (
    SELECT
        month_start,
        bill_id,
        user_id,
        name,
        bill_amount,
        DENSE_RANK() OVER (
            PARTITION BY month_start
            ORDER BY bill_amount DESC
        ) AS bill_rank
    FROM monthly_bills
)
SELECT
    month_start,
    user_id,
    name AS customer_name,
    bill_id,
    bill_amount
FROM ranked
WHERE bill_rank = 2
ORDER BY month_start, customer_name;
