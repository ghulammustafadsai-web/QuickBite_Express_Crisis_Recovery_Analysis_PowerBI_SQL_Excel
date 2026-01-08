/*
10. Customer Lifetime Decline: Which high-value customers (top 5% by total 
spend before the crisis) showed the largest drop in order frequency and ratings 
during the crisis? What common patterns (e.g., location, cuisine preference, 
delivery delays) do they share?

*/
WITH HVC_Base AS (
    -- 1. Identify Top 5% Spenders Pre-Crisis (Jan 1 to May 31)
    SELECT 
        customer_id, 
        SUM(total_amount) as pre_spend,
        PERCENT_RANK() OVER (ORDER BY SUM(total_amount) DESC) as spend_rank
    FROM fact_orders
    WHERE order_date < '2025-06-01'
    GROUP BY customer_id
),
HVC_List AS (
    SELECT customer_id FROM HVC_Base WHERE spend_rank <= 0.05
),
HVC_Stats AS (
    -- 2. Calculate average monthly orders and average ratings
    SELECT 
        o.customer_id,
        -- Frequency
        COUNT(CASE WHEN o.order_date < '2025-06-01' THEN o.order_id END) / 5.0 as pre_freq,
        COUNT(CASE WHEN o.order_date >= '2025-06-01' AND o.order_date <= '2025-07-31' THEN o.order_id END) / 2.0 as crisis_freq,
        -- Ratings
        AVG(CASE WHEN o.order_date < '2025-06-01' THEN r.rating END) as pre_rating,
        AVG(CASE WHEN o.order_date >= '2025-06-01' AND o.order_date <= '2025-07-31' THEN r.rating END) as crisis_rating
    FROM fact_orders o
    LEFT JOIN fact_ratings r ON o.order_id = r.order_id
    WHERE o.customer_id IN (SELECT customer_id FROM HVC_List)
    GROUP BY o.customer_id
)
-- 3. Final Output with Drops
SELECT 
    s.customer_id,
    c.city,
    ROUND(s.pre_freq, 2) as pre_freq,
    ROUND(s.crisis_freq, 2) as crisis_freq,
    ROUND(s.pre_freq - s.crisis_freq, 2) as freq_drop,
    ROUND(s.pre_rating, 2) as pre_rating,
    ROUND(s.crisis_rating, 2) as crisis_rating,
    ROUND(s.pre_rating - s.crisis_rating, 2) as rating_drop
FROM HVC_Stats s
JOIN dim_customer c ON s.customer_id = c.customer_id
WHERE s.pre_freq > 0 -- Ensures we only look at active pre-crisis customers
ORDER BY rating_drop DESC, freq_drop DESC;