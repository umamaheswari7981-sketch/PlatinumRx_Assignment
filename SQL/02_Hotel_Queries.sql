-- (1)
SELECT u.user_id, u.full_name, b.room_no, b.booking_date
FROM users u
LEFT JOIN (
  SELECT booking_id, user_id, room_no, booking_date
  FROM bookings
  ORDER BY booking_date DESC
) b ON b.user_id = u.user_id
GROUP BY u.user_id;

-- (2)
SELECT bc.booking_id,
       SUM(bc.item_quantity * i.item_rate) AS total_amount
FROM booking_commercials bc
JOIN items i ON i.item_id = bc.item_id
WHERE bc.bill_date >= '2021-11-01' AND bc.bill_date < '2021-12-01'
GROUP BY bc.booking_id;
-- (3)
SELECT bc.booking_id,
       SUM(bc.item_quantity * i.item_rate) AS bill_amount
FROM booking_commercials bc
JOIN items i ON i.item_id = bc.item_id
WHERE bc.bill_date >= '2021-10-01' AND bc.bill_date < '2021-11-01'
GROUP BY bc.booking_id
HAVING SUM(bc.item_quantity * i.item_rate) > 1000;
-- (4)
WITH month_item AS (
  SELECT DATE_FORMAT(bc.bill_date, '%Y-%m-01') AS month_start,
         bc.item_id,
         SUM(bc.item_quantity) AS total_qty
  FROM booking_commercials bc
  WHERE bc.bill_date >= '2021-01-01' AND bc.bill_date < '2022-01-01'
  GROUP BY month_start, bc.item_id
),
ranked AS (
  SELECT mi.*,
         ROW_NUMBER() OVER (PARTITION BY month_start ORDER BY total_qty DESC) AS rn_desc,
         ROW_NUMBER() OVER (PARTITION BY month_start ORDER BY total_qty ASC) AS rn_asc
  FROM month_item mi
)
SELECT month_start, 'most_ordered' AS type, item_id, total_qty FROM ranked WHERE rn_desc = 1
UNION ALL
SELECT month_start, 'least_ordered' AS type, item_id, total_qty FROM ranked WHERE rn_asc = 1
ORDER BY month_start, type;
--(5)
WITH monthly_bills AS (
    SELECT 
        u.user_id,
        u.full_name,
        DATE_FORMAT(bc.bill_date, '%Y-%m') AS bill_month,
        SUM(bc.item_quantity * i.item_rate) AS total_bill
    FROM booking_commercials bc
    JOIN bookings b ON b.booking_id = bc.booking_id
    JOIN users u ON u.user_id = b.user_id
    JOIN items i ON i.item_id = bc.item_id
    WHERE bc.bill_date >= '2021-01-01' 
      AND bc.bill_date < '2022-01-01'
    GROUP BY u.user_id, u.full_name, DATE_FORMAT(bc.bill_date, '%Y-%m')
),

ranked AS (
    SELECT 
        mb.*,
        DENSE_RANK() OVER (PARTITION BY bill_month ORDER BY total_bill DESC) AS rank_in_month
    FROM monthly_bills mb
)

SELECT 
    bill_month,
    user_id,
    full_name,
    total_bill
FROM ranked
WHERE rank_in_month = 2
ORDER BY bill_month;


--(5)
WITH monthly_bills AS (
    SELECT 
        u.user_id,
        u.full_name,
        DATE_FORMAT(bc.bill_date, '%Y-%m') AS bill_month,
        SUM(bc.item_quantity * i.item_rate) AS total_bill
    FROM booking_commercials bc
    JOIN bookings b ON b.booking_id = bc.booking_id
    JOIN users u ON u.user_id = b.user_id
    JOIN items i ON i.item_id = bc.item_id
    WHERE bc.bill_date >= '2021-01-01' 
      AND bc.bill_date < '2022-01-01'
    GROUP BY u.user_id, u.full_name, DATE_FORMAT(bc.bill_date, '%Y-%m')
),

ranked AS (
    SELECT 
        mb.*,
        DENSE_RANK() OVER (PARTITION BY bill_month ORDER BY total_bill DESC) AS rank_in_month
    FROM monthly_bills mb
)

SELECT 
    bill_month,
    user_id,
    full_name,
    total_bill
FROM ranked
WHERE rank_in_month = 2
ORDER BY bill_month;
