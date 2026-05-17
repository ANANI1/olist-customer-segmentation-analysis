---===================
--- RFM ANALYSIS
---===================
with rfm as (
    select 
	  c.customer_unique_id,
	  --- Recency
	  max(o.order_purchase_timestamp::timestamp) as last_order_date,
	  --- Frequency
	  count(distinct o.order_id) as frequency,
	  --- Monetary
	  round(sum(p.payment_value), 2) as monetary
	from orders o
	join customers c
	   on o.customer_id = c.customer_id
	join payments p
	   on o.order_id = p.order_id
	group by c.customer_unique_id
	  
)
select *
from rfm
order by monetary desc;

---==============================
--- RFM Customer segmentation
---==============================
with rfm as (
    select 
	  c.customer_unique_id,
	  --- Recency
	  max(o.order_purchase_timestamp::timestamp) as last_order_date,
	  --- Frequency
	  count(distinct o.order_id) as frequency,
	  --- Monetary
	  round(sum(p.payment_value), 2) as monetary
	from orders o
	join customers c
	   on o.customer_id = c.customer_id
	join payments p
	   on o.order_id = p.order_id
	group by c.customer_unique_id  
)
select
   customer_unique_id,
   frequency,
   monetary,

   case
       when monetary >= 1000 and frequency >= 5 then 'VIP'
	   when monetary >= 500 then 'LOYAL'
	   else 'REGULAR'
   end as customer_segment
from rfm
order by monetary desc;

---======================================
--- Number of customers by rfm segment
---======================================
-- Number of customers by RFM segment

WITH rfm AS (

    SELECT

        c.customer_unique_id,

        COUNT(DISTINCT o.order_id) AS frequency,

        ROUND(SUM(p.payment_value), 2) AS monetary

    FROM orders o

    JOIN customers c
        ON o.customer_id = c.customer_id

    JOIN payments p
        ON o.order_id = p.order_id

    GROUP BY c.customer_unique_id
)

SELECT

    CASE

        WHEN monetary >= 1000 AND frequency >= 5 THEN 'VIP'

        WHEN monetary >= 500 THEN 'Loyal'

        ELSE 'Regular'

    END AS customer_segment,

    COUNT(*) AS total_customers

FROM rfm

GROUP BY customer_segment

ORDER BY total_customers DESC;







