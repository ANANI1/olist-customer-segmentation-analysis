---================================
--- CUSTOMER LIFETIME VALUE CLV
---================================
with customer_value as (
       select
	       c.customer_unique_id,
		   count(distinct o.order_id) as total_orders,
		   round(
		         sum(p.payment_value), 
				 2
				 ) as total_spent
		from orders o
		join customers c
		   on o.customer_id = c.customer_id

		join payments p
		   on o.order_id = p.order_id
		where o.order_status not in ('canceled', 'unavailable')
		group by customer_unique_id		
)
select * 
from customer_value
order by total_spent desc;

--- Estimated customer lifetime value
with customer_value as (
       select
	       c.customer_unique_id,
		   count(distinct o.order_id) as total_orders,
		   round(
		         sum(p.payment_value), 
				 2
				 ) as total_spent
		from orders o
		join customers c
		   on o.customer_id = c.customer_id

		join payments p
		   on o.order_id = p.order_id
		where o.order_status not in ('canceled', 'unavailable')
		group by c.customer_unique_id		
)
select
   customer_unique_id,
   total_orders,
   total_spent,
   round( 
       total_spent / total_orders,
       2
   ) as avg_order_value,
   round(
       total_spent,
	   2
   ) as estimated_clv
from customer_value
order by estimated_clv desc;

--- clv segmentation
with customer_value as (
       select
	       c.customer_unique_id,
		   count(distinct o.order_id) as total_orders,
		   round(
		         sum(p.payment_value), 
				 2
				 ) as total_spent
		from orders o
		join customers c
		   on o.customer_id = c.customer_id

		join payments p
		   on o.order_id = p.order_id
		where o.order_status not in ('canceled', 'unavailable')
		group by c.customer_unique_id		
)
select
   customer_unique_id,
   total_spent,

   case
      when total_spent >= 1000 then 'Hight value'
	  when total_value >= 500 then 'Medium value'
	  else 'Low value'
   end as customer_value_segment
from customer_value
order by total_spent desc;