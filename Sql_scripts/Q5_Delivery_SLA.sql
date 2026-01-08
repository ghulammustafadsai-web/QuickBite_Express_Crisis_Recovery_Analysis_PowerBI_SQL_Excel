WITH DeliveryMetrics AS (
    -- Step 1: Calculate raw metrics for both periods
    SELECT 
        CASE 
            WHEN o.order_date < '2025-06-01' THEN 'Pre-Crisis' 
            ELSE 'Crisis' 
        END AS Phase,
        -- Total Orders for normalization
        CAST(COUNT(o.order_id) AS FLOAT) AS total_orders,
        -- Actual vs Expected Times
        AVG(CAST(dp.actual_delivery_time_mins AS FLOAT)) AS avg_actual_time,
        AVG(CAST(dp.expected_delivery_time_mins AS FLOAT)) AS avg_expected_time,
        -- SLA Compliance (Actual <= Expected)
        CAST(SUM(CASE WHEN dp.actual_delivery_time_mins <= dp.expected_delivery_time_mins THEN 1 ELSE 0 END) AS FLOAT) AS compliant_orders,
        -- Average Delay (only for orders that were late)
        AVG(CASE WHEN dp.actual_delivery_time_mins > dp.expected_delivery_time_mins 
                 THEN CAST(dp.actual_delivery_time_mins - dp.expected_delivery_time_mins AS FLOAT) 
            END) AS avg_delay_magnitude
    FROM fact_orders o
    JOIN fact_delivery_performance dp ON o.order_id = dp.order_id
    GROUP BY CASE WHEN o.order_date < '2025-06-01' THEN 'Pre-Crisis' ELSE 'Crisis' END
)
-- Step 2: Calculate Compliance Rate and Summary
SELECT 
    Phase,
    ROUND(avg_actual_time, 2) AS avg_delivery_time,
    ROUND(avg_expected_time, 2) AS avg_promised_time,
    ROUND((compliant_orders / total_orders) * 100, 2) AS sla_compliance_pct,
    ROUND(avg_delay_magnitude, 2) AS avg_delay_when_late
FROM DeliveryMetrics;