create table (
order_id int,
order_date date,
customer_id int,
product_category varcha

)

select * from sales 
limit 20

--total_sales& order count
select sum(revenue) as total_revenue,count(quantity) as total_quantity,count(order_id) as total_order from sales

--category performance
select sum(revenue) as total_revenue,product_category,round(avg(unit_price),2)as unit_price from  sales
group by product_category

--regional breakdown
select sum(revenue) as total_revenue,count(distinct order_id) as total_order,region from sales
group by region 
order by total_revenue desc

--payment preference

select sum(revenue)as total_revenue,count(order_id) as total_order,payment_method from sales
group by payment_method
order by total_revenue desc

--customer purchase frequency

select customer_id,sum(revenue) as total_spent,count(order_id) as total_count,
round(avg(revenue),2) as avg_ordervalue from sales
group by customer_id
order by total_spent desc
limit 10

--delivery efficiency
 select avg(delivery_days)as avg_delivery,region from sales
 group by region
 having avg(delivery_days) >(select avg(delivery_days) from sales)
 order by avg_delivery desc

--mom growth
with monthly_revenue as(
select 
  date_trunc('month',order_date) as monthly_date,
  sum(revenue) as current_revenue
  from sales
  group by date_trunc('month',order_date)
)select 
   to_char(monthly_date,'yyyy-mm') as month,
   round(current_revenue,2)as current_month_revenue,
   round(lag(current_revenue) over(order by revenue_month),2)as previous_month_revenue,
   round(100.0*(current_revenue -lag(current_revenue) over(order by revenue_month))/ 
   nullif(lag(current_revenue)over(order by revenue),0),2) as mom_growth_pct from monthly_revenue
   order by revenue_month
 