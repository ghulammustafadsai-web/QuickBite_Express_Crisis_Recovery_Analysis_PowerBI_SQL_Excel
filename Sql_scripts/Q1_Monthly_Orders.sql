/*========================================================
  Monthly Orders Analysis
  Compare total orders across pre-crisis (Jan–May 2025) 
  vs crisis (Jun–Sep 2025) to assess the severity of decline
========================================================*/

/*--------------------------------------------------------
  Pre-Crisis Total Orders (January – May 2025)
--------------------------------------------------------*/
WITH Total_Order AS
(
    SELECT DATENAME(MONTH, order_date) AS Month_name,
           COUNT(order_id) AS Total_orders
    FROM fact_orders
    GROUP BY DATENAME(MONTH, order_date)
)
SELECT SUM(Total_orders) AS Pre_Crisis_Total_Orders
FROM Total_Order
WHERE Month_name IN ('January','Fevruary','March','April','May');

/*--------------------------------------------------------
  During Crisis Total Orders (June – September 2025)
--------------------------------------------------------*/
WITH Total_Order AS
(
    SELECT DATENAME(MONTH, order_date) AS Month_name,
           COUNT(order_id) AS Total_orders
    FROM fact_orders
    GROUP BY DATENAME(MONTH, order_date)
)
SELECT SUM(Total_orders) AS During_Crisis_Total_Orders
FROM Total_Order
WHERE Month_name IN ('Jun','July','Agust','September');
