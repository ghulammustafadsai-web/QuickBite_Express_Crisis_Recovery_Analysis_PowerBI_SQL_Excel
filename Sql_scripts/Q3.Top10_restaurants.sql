
/*
Among restaurants with at least 50 pre-crisis orders, which top 10 high-volume 
restaurants experienced the largest percentage decline in order counts during 
the crisis period?

Note : 
Excute the following quarry before Excuting the main quarry
alter table dim_restaurant
alter column  restaurant_name  varchar(100);

*/
-- Durin  Crisis City wise Total Orders
WITH PreCrisis AS (
    -- Step 1: Count orders per restaurant before the crisis
    SELECT 
        restaurant_id, 
        COUNT(order_id) AS pre_order_count
    FROM fact_orders
    WHERE order_date BETWEEN '2025-01-01' AND '2025-05-31 23:59:59'
    GROUP BY restaurant_id
),
Crisis AS (
    -- Step 2: Count orders per restaurant during the crisis
    SELECT 
        restaurant_id, 
        COUNT(order_id) AS crisis_order_count
    FROM fact_orders
    WHERE order_date BETWEEN '2025-06-01' AND '2025-07-31 23:59:59'
    GROUP BY restaurant_id
)
-- Step 3: Join and calculate the percentage decline
SELECT TOP 10
    r.restaurant_name,
    r.city,
    p.pre_order_count,
    ISNULL(c.crisis_order_count, 0) AS crisis_order_count,
    ((p.pre_order_count - ISNULL(c.crisis_order_count, 0)) * 100.0 / p.pre_order_count) AS pct_decline
FROM PreCrisis p
LEFT JOIN Crisis c ON p.restaurant_id = c.restaurant_id
JOIN dim_restaurant r ON p.restaurant_id = r.restaurant_id
WHERE p.pre_order_count >= 50  -- Change this to 15 if you want results with current data
ORDER BY pct_decline DESC;

-- There is not city in given data set which fullfills the given conditoin.