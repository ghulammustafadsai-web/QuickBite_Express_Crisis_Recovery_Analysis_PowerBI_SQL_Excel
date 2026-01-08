
/*========================================================
  Cancellation Analysis by City
  Compare pre-crisis vs crisis period to identify trends
========================================================*/

/*--------------------------------------------------------
  Step 1: Aggregate Orders and Cancellations by City
--------------------------------------------------------*/
WITH Cancellation_Summary AS
(
    SELECT C.CITY,
           CASE 
               WHEN DATENAME(MONTH, O.ORDER_DATE) IN ('January','Fevruary','March','Aprl','May') 
                   THEN 'Pre-Crisis'
               WHEN DATENAME(MONTH, O.ORDER_DATE) IN ('Jun','July','Agust','September') 
                   THEN 'Crisis'
           END AS Period,
           COUNT(O.ORDER_ID) AS Total_Orders,
           SUM(O.IS_CANCELLED) AS Total_Cancelled_Orders
    FROM FACT_ORDERS O
    INNER JOIN DIM_CUSTOMER C
        ON O.CUSTOMER_ID = C.CUSTOMER_ID
    WHERE DATENAME(MONTH, O.ORDER_DATE) IN ('January','Fevruary','March','Aprl','May',
                                            'Jun','July','Agust','September')
    GROUP BY C.CITY,
             CASE 
                 WHEN DATENAME(MONTH, O.ORDER_DATE) IN ('January','Fevruary','March','Aprl','May') 
                     THEN 'Pre-Crisis'
                 WHEN DATENAME(MONTH, O.ORDER_DATE) IN ('Jun','July','Agust','September') 
                     THEN 'Crisis'
             END
)
SELECT CITY,
       Period,
       Total_Orders,
       Total_Cancelled_Orders,
       ROUND((Total_Cancelled_Orders * 100.0 / Total_Orders), 2) AS Cancellation_Rate_Percentage
FROM Cancellation_Summary
ORDER BY CITY, Period;
