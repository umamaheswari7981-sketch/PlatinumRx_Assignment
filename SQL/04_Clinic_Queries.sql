--Find the revenue from each sales_channel for 2021

SELECT 
    sales_channel,
    SUM(amount) AS total_revenue
FROM clinic_sales
WHERE YEAR(datetime) = 2021
GROUP BY sales_channel;

--Q2. Top 10 most valuable customers for 2021
SELECT 
    cs.uid,
    c.customer_name,
    SUM(cs.amount) AS total_spent
FROM clinic_sales cs
JOIN customer c ON c.uid = cs.uid
WHERE YEAR(cs.datetime) = 2021
GROUP BY cs.uid, c.customer_name
ORDER BY total_spent DESC
LIMIT 10;


--Q3. Month-wise revenue, expenses, profit, status (profit/loss) 
WITH monthly_revenue AS (
    SELECT 
        DATE_FORMAT(datetime, '%Y-%m') AS month,
        SUM(amount) AS revenue
    FROM clinic_sales
    WHERE YEAR(datetime) = 2021
    GROUP BY DATE_FORMAT(datetime, '%Y-%m')
),
monthly_expense AS (
    SELECT 
        DATE_FORMAT(datetime, '%Y-%m') AS month,
        SUM(amount) AS expense
    FROM expenses
    WHERE YEAR(datetime) = 2021
    GROUP BY DATE_FORMAT(datetime, '%Y-%m')
)
SELECT
    r.month,
    r.revenue,
    e.expense,
    (r.revenue - e.expense) AS profit,
    CASE
        WHEN (r.revenue - e.expense) > 0 THEN 'profitable'
        ELSE 'not-profitable'
    END AS status
FROM monthly_revenue r
LEFT JOIN monthly_expense e ON r.month = e.month
ORDER BY r.month;


--Q4. Most profitable clinic for each city (given month)
WITH monthly_revenue AS (
    SELECT 
        cid,
        DATE_FORMAT(datetime, '%Y-%m') AS month,
        SUM(amount) AS revenue
    FROM clinic_sales
    GROUP BY cid, DATE_FORMAT(datetime, '%Y-%m')
),
monthly_expense AS (
    SELECT 
        cid,
        DATE_FORMAT(datetime, '%Y-%m') AS month,
        SUM(amount) AS expense
    FROM expenses
    GROUP BY cid, DATE_FORMAT(datetime, '%Y-%m')
),
profit_calc AS (
    SELECT
        r.cid,
        r.month,
        (r.revenue - e.expense) AS profit
    FROM monthly_revenue r
    LEFT JOIN monthly_expense e
        ON r.cid = e.cid AND r.month = e.month
)
SELECT 
    c.city,
    p.cid,
    p.month,
    p.profit
FROM profit_calc p
JOIN clinics c ON c.cid = p.cid
WHERE p.month = '2021-03'
ORDER BY c.city, p.profit DESC;

--Q5 — Second least profitable clinic per state for a given month
WITH monthly_revenue AS (
    SELECT 
        cid,
        DATE_FORMAT(datetime, '%Y-%m') AS month,
        SUM(amount) AS revenue
    FROM clinic_sales
    GROUP BY cid, DATE_FORMAT(datetime, '%Y-%m')
),
monthly_expense AS (
    SELECT 
        cid,
        DATE_FORMAT(datetime, '%Y-%m') AS month,
        SUM(amount) AS expense
    FROM expenses
    GROUP BY cid, DATE_FORMAT(datetime, '%Y-%m')
),
profit_table AS (
    SELECT
        r.cid,
        r.month,
        (r.revenue - e.expense) AS profit
    FROM monthly_revenue r
    LEFT JOIN monthly_expense e 
        ON r.cid = e.cid AND r.month = e.month
),
ranked AS (
    SELECT 
        p.*,
        c.state,
        DENSE_RANK() OVER (PARTITION BY p.month, c.state ORDER BY profit ASC) AS rnk
    FROM profit_table p
    JOIN clinics c ON c.cid = p.cid
)
SELECT 
    month,
    state,
    cid,
    profit
FROM ranked
WHERE month = '2021-03'
  AND rnk = 2;
