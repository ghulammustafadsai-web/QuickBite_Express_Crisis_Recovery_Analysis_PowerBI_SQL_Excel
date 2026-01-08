
/*========================================================
  Top 5 Cities with Highest Percentage Decline in Orders
  Compare pre-crisis vs crisis period to find the cities 
  most affected by the decline in orders
========================================================*/

/*--------------------------------------------------------
  City-wise Total Orders in Pre-Crisis (Jan–May 2025)
--------------------------------------------------------*/
WITH Top_City AS
(
    SELECT C.CITY,
           O.ORDER_ID,
           DATENAME(MONTH, O.ORDER_DATE) AS Month_name
    FROM FACT_ORDERS O
    INNER JOIN DIM_CUSTOMER C
        ON O.CUSTOMER_ID = C.CUSTOMER_ID
),
Pre_Crisis AS
(
    SELECT CITY,
           COUNT(ORDER_ID) AS Pre_Crisis_Orders
    FROM Top_City
    WHERE Month_name IN ('January','Fevruary','March','April','May')
    GROUP BY CITY
),
During_Crisis AS
(
    SELECT CITY,
           COUNT(ORDER_ID) AS During_Crisis_Orders
    FROM Top_City
    WHERE Month_name IN ('Jun','July','Agust','September')
    GROUP BY CITY
)
SELECT P.CITY,
       P.Pre_Crisis_Orders,
       D.During_Crisis_Orders,
       ROUND(((P.Pre_Crisis_Orders - D.During_Crisis_Orders) * 100.0 / P.Pre_Crisis_Orders), 2) AS Decline_Percentage
FROM Pre_Crisis P
INNER JOIN During_Crisis D
    ON P.CITY = D.CITY
ORDER BY Decline_Percentage DESC
OFFSET 0 ROWS FETCH NEXT 5 ROWS ONLY;
