--- FIRST ACTIVITY---
select MIN(order_date) as first_date,
Max(order_date) as last_date
from orders ;

--- SECOND ACTIVITY---

select 
pd.product_name,
ROUND(SUM(od.unit_price * od.quantity *(1-od.discount ) )::numeric,2)as real_income
from order_details as od
inner join products as pd
 on od.product_id=pd.product_id
 group by pd.product_name 
order by real_income desc 
limit 5;

