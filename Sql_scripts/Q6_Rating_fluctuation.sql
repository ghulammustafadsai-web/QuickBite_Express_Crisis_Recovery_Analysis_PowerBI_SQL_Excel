
/*========================================================
  Ratings Fluctuation Analysis
  Track average customer rating month-by-month
  Identify months with the sharpest drop
========================================================*/

SELECT DATENAME(MONTH, O.ORDER_DATE) AS Month_Name,
       ROUND(AVG(R.RATING), 2) AS Avg_Rating
FROM FACT_ORDERS O
INNER JOIN FACT_RATINGS R
    ON O.CUSTOMER_ID = R.CUSTOMER_ID
GROUP BY DATENAME(MONTH, O.ORDER_DATE)
ORDER BY Avg_Rating ASC;
