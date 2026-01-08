
/*
Loyalty Impact: Among customers who placed five or more orders before the 
crisis, determine how many stopped ordering during the crisis, and out of those, 
how many had an average rating above 4.5?
*/

with Loyal_cust as 
(
select customer_id , count(*) total_orders
from fact_orders
where DATENAME(month,order_date) in ('January','Fevruary','March','Aprl','May')
group by customer_id
having count(*) >= 5
)
select  DISTINCT o.customer_id ,L.total_orders, rating 
from fact_orders o
join fact_ratings r
on o.customer_id = r.customer_id
left join Loyal_cust L
on o.customer_id=L.customer_id
where o.customer_id   in (select customer_id from Loyal_cust) and rating > 4.5 and DATENAME(month,order_date)  NOT IN  ('Jun','July','Agust','September') ;

