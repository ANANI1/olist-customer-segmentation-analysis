---===========================
--- Objectif
---Classer les clients selon :
--- nombre de commandes
--- montant dépensé
--- 1.) CUSTOMER SEGMENTATION
---===========================
with customer_stats as (
        select
		   c.customer_unique_id,
		   count(distinct o.order_id) as total_orders,
		   round(sum(p.payment_value), 2) as total_spent
		from orders o
		join customers c 
		    on o.customer_id = c.customer_id
		join payments p
		    on o.order_id = p.order_id
		group by c.customer_unique_id
)
select *
from customer_stats
order by total_spent desc;

--- Customer segmentation

with customer_stats as (
    select 
        c.customer_unique_id,
        count(distinct o.order_id) as total_orders,
        round(sum(p.payment_value), 2) as total_spent
    from orders o
    join customers c
        on o.customer_id = c.customer_id
    join payments p
        on o.order_id = p.order_id
    group by c.customer_unique_id
)
select
     customer_unique_id,
	 total_orders,
	 total_spent,
	 
	 case
	    when total_spent >= 1000 then 'VIP'
		when total_spent >= 500 then 'LOYAL'
		else 'REGULAR'
	 end as customer_segment
	 
from customer_stats
order by total_spent desc;

--- Number of customers by segment
with customer_stats as (
      select
	      c.customer_unique_id,
		  round(sum(p.payment_value), 2) as total_spent
      from orders o
	  join customers c
	     on o.customer_id = c.customer_id
	  join payments p
	     on o.order_id = p.order_id
	  group by c.customer_unique_id
)
select 
    case
	   when total_spent >= 1000 then 'VIP'
	   when total_spent >=500 then 'LOYAL'
	   else 'REGULAR'
	end as customer_segment,
	count(*) as total_customers
from customer_stats
group by customer_segment
order by total_customers desc;





   






