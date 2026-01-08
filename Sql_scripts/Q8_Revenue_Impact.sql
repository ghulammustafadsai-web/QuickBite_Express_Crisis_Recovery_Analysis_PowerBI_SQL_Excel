
/*========================================================
  Revenue Impact Analysis
  Estimate revenue loss from pre-crisis vs crisis periods
  (Based on subtotal, discount, and delivery fee)
========================================================*/

SELECT 
    SUM(CASE WHEN DATENAME(MONTH, ORDER_DATE) IN ('January','Fevruary','March','Aprl','May') 
             THEN TOTAL_AMOUNT ELSE 0 END) AS Pre_Crisis_Revenue,
    SUM(CASE WHEN DATENAME(MONTH, ORDER_DATE) IN ('Jun','July','Agust','September') 
             THEN TOTAL_AMOUNT ELSE 0 END) AS During_Crisis_Revenue,
    SUM(CASE WHEN DATENAME(MONTH, ORDER_DATE) IN ('January','Fevruary','March','Aprl','May') 
             THEN TOTAL_AMOUNT ELSE 0 END) -
    SUM(CASE WHEN DATENAME(MONTH, ORDER_DATE) IN ('Jun','July','Agust','September') 
             THEN TOTAL_AMOUNT ELSE 0 END) AS Revenue_Loss
FROM FACT_ORDERS;
