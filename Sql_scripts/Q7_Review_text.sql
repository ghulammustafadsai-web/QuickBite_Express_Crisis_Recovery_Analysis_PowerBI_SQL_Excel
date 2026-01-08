
/*========================================================
  Sentiment Insights: Crisis Period Review Analysis
  Identify most frequently occurring negative keywords
  (Use Word Cloud in Power BI for visualization)
========================================================*/

/*--------------------------------------------------------
  Step 0: Adjust Review Text Column Length
--------------------------------------------------------*/
ALTER TABLE FACT_RATINGS
ALTER COLUMN REVIEW_TEXT VARCHAR(60);

/*--------------------------------------------------------
  Step 1: Extract Reviews During Crisis Period
--------------------------------------------------------*/
WITH Review AS
(
    SELECT O.ORDER_ID,
           R.REVIEW_TEXT,
           DATENAME(MONTH, O.ORDER_DATE) AS Month_Name
    FROM FACT_ORDERS O
    INNER JOIN FACT_RATINGS R
        ON O.CUSTOMER_ID = R.CUSTOMER_ID
)
SELECT REVIEW_TEXT,
       COUNT(*) AS No_Of_Times
FROM Review
WHERE Month_Name IN ('Jun','July','Agust','September')
GROUP BY REVIEW_TEXT
ORDER BY COUNT(*) DESC;
