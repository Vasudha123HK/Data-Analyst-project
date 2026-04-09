-- Clinic System Queries (Part B)
-- Run 03_Clinic_Schema_Setup.sql first.
-- Replace :year and :month_start with values used by your SQL client.
-- Example: :year = 2021, :month_start = '2021-05-01'

-- Q1) Revenue from each sales channel in a given year
SELECT
    cs.sales_channel,
    SUM(cs.amount) AS total_revenue
FROM clinic_sales cs
WHERE EXTRACT(YEAR FROM cs.datetime) = :year
GROUP BY cs.sales_channel
ORDER BY total_revenue DESC;

-- Q2) Top 10 most valuable customers for a given year
SELECT
    c.uid,
    c.name,
    SUM(cs.amount) AS total_value
FROM clinic_sales cs
JOIN customer c ON c.uid = cs.uid
WHERE EXTRACT(YEAR FROM cs.datetime) = :year
GROUP BY c.uid, c.name
ORDER BY total_value DESC
LIMIT 10;

-- Q3) Month-wise revenue, expense, profit, status for a given year
WITH revenue AS (
    SELECT
        DATE_TRUNC('month', datetime)::date AS month_start,
        SUM(amount) AS revenue_amount
    FROM clinic_sales
    WHERE EXTRACT(YEAR FROM datetime) = :year
    GROUP BY DATE_TRUNC('month', datetime)::date
),
expense AS (
    SELECT
        DATE_TRUNC('month', datetime)::date AS month_start,
        SUM(amount) AS expense_amount
    FROM expenses
    WHERE EXTRACT(YEAR FROM datetime) = :year
    GROUP BY DATE_TRUNC('month', datetime)::date
)
SELECT
    COALESCE(r.month_start, e.month_start) AS month_start,
    COALESCE(r.revenue_amount, 0) AS revenue,
    COALESCE(e.expense_amount, 0) AS expense,
    COALESCE(r.revenue_amount, 0) - COALESCE(e.expense_amount, 0) AS profit,
    CASE
        WHEN COALESCE(r.revenue_amount, 0) - COALESCE(e.expense_amount, 0) >= 0
            THEN 'profitable'
        ELSE 'not-profitable'
    END AS status
FROM revenue r
FULL OUTER JOIN expense e ON e.month_start = r.month_start
ORDER BY month_start;

-- Q4) For each city, most profitable clinic for a given month
WITH month_revenue AS (
    SELECT
        cid,
        SUM(amount) AS revenue
    FROM clinic_sales
    WHERE datetime >= :month_start::date
      AND datetime < (:month_start::date + INTERVAL '1 month')
    GROUP BY cid
),
month_expense AS (
    SELECT
        cid,
        SUM(amount) AS expense
    FROM expenses
    WHERE datetime >= :month_start::date
      AND datetime < (:month_start::date + INTERVAL '1 month')
    GROUP BY cid
),
clinic_profit AS (
    SELECT
        cl.city,
        cl.cid,
        cl.clinic_name,
        COALESCE(mr.revenue, 0) - COALESCE(me.expense, 0) AS profit
    FROM clinics cl
    LEFT JOIN month_revenue mr ON mr.cid = cl.cid
    LEFT JOIN month_expense me ON me.cid = cl.cid
),
ranked AS (
    SELECT
        city,
        cid,
        clinic_name,
        profit,
        ROW_NUMBER() OVER (PARTITION BY city ORDER BY profit DESC) AS rn
    FROM clinic_profit
)
SELECT city, cid, clinic_name, profit
FROM ranked
WHERE rn = 1
ORDER BY city;

-- Q5) For each state, second least profitable clinic for a given month
WITH month_revenue AS (
    SELECT
        cid,
        SUM(amount) AS revenue
    FROM clinic_sales
    WHERE datetime >= :month_start::date
      AND datetime < (:month_start::date + INTERVAL '1 month')
    GROUP BY cid
),
month_expense AS (
    SELECT
        cid,
        SUM(amount) AS expense
    FROM expenses
    WHERE datetime >= :month_start::date
      AND datetime < (:month_start::date + INTERVAL '1 month')
    GROUP BY cid
),
clinic_profit AS (
    SELECT
        cl.state,
        cl.cid,
        cl.clinic_name,
        COALESCE(mr.revenue, 0) - COALESCE(me.expense, 0) AS profit
    FROM clinics cl
    LEFT JOIN month_revenue mr ON mr.cid = cl.cid
    LEFT JOIN month_expense me ON me.cid = cl.cid
),
ranked AS (
    SELECT
        state,
        cid,
        clinic_name,
        profit,
        ROW_NUMBER() OVER (PARTITION BY state ORDER BY profit ASC) AS rn
    FROM clinic_profit
)
SELECT state, cid, clinic_name, profit
FROM ranked
WHERE rn = 2
ORDER BY state;
