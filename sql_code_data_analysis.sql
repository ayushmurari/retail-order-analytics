drop table df_orders;
create table if not exists  df_orders(
order_id int primary key
,order_date date
,ship_mode varchar(20)
,segment varchar(20)
,country varchar(20)
,city varchar(20)
,state varchar(20)
,postal_code varchar(20)
,region varchar(20)
,category varchar(20)
,sub_category varchar(20)
,product_id varchar(50)
,quantity int
,discount decimal(7,2)
,sales_price decimal(7,2)
,profit decimal(7,2));

select * from df_orders;

-- find top 10 highest revenue generating producs
select product_id , sum(sales_price) as sales 
from df_orders
group by product_id order by sales desc limit 10 ;

-- find top 5 highest selling products in each region
with cte as (
select region, product_id ,  sum(sales_price) as sales
from df_orders
group by region,product_id  ) 
select * from (
select * ,
  row_number() over (partition by region order by sales desc) as rn
from cte ) A 
where rn<=5;

-- find month over month growth comparison for 2022 - 2023 sales Ex --- jan 2022 vs jan 2023

select distinct year(order_date) from df_orders;
 /*
       2022     2023
jan  
feb 

*/
with cte as (
select year(order_date) as order_year ,  month(order_date) as order_month , sum(sales_price) as sales 
from df_orders
group by order_year , order_month
order by order_year , order_month
) 
select   order_month,
sum(case when order_year=2022 then sales else 0 end) as sales_2022,
sum(case when order_year=2023 then sales else 0 end) as sales_2023
from cte 
group by order_month;

-- for each category which month had highest sales 
select distinct category from df_orders;

with cte as (
select category, date_format(order_date,'%Y%m') as order_year_month,  sum(sales_price) as  sales from 
df_orders 
group by category,order_year_month
order by category 
)
select * from (
select *,
rank() over(partition by category  order by sales desc) rk
from cte ) A 
where rk=1;

-- which sub category had highest growth by profit in 2023 compare to 2022

select distinct sub_category from df_orders;

 with cte as (
select sub_category,year(order_date) as order_year ,  sum(sales_price) as sales 
from df_orders
group by sub_category,order_year
) 
, cte2 as (
select   sub_category,
sum(case when order_year=2022 then sales else 0 end) as sales_2022,
sum(case when order_year=2023 then sales else 0 end) as sales_2023
from cte 
group by sub_category
order by sub_category
)
select * ,
(sales_2023-sales_2022)*100/sales_2022 as growth_perc
from cte2  
order by growth_perc desc limit 1;



