
-- 1. Monthly revenue
select 
	date_trunc('month', o.invoice_date) as months,
	sum(o.total_amount) as monthly_revenue
from orders o
group by 1;

-- 2. Top Products
select
	p.description as product_name,
	sum(oi.quantity * oi.unit_price) as revenue
from products p
join order_items oi
on p.product_id = oi.product_id
group by 1
order by 2 desc
limit 10;

-- 3. Customer count by country
select country, count(customer_id) customer_count from customers
group by country
order by customer_count desc;

-- 4. Customer lifetime value
with clv as(
	select customer_id, sum(total_amount) total, count(*) from orders group by customer_id
)
select * from clv
order by revenue desc 
limit 10;