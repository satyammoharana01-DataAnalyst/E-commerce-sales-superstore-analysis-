-- count the total rows 
select count(*)as total_rows from superstore_sales.samplesuperstore

-- check the duplicates
select `Ship Mode`,segment,country,city,state,`Postal Code`,region,
category,`Sub-Category`,sales,quantity,discount,profit,
count(*)as duplicate_count
from superstore_sales.samplesuperstore 
group by `Ship Mode`,segment,country,city,state,
`Postal Code`,region,category,`Sub-Category`,sales,
quantity,discount,profit
having count(*) >1;

-- null value validation
select 
sum(case when `Ship Mode` is null then 1 else 0 end) as null_shipMode,
sum(case when segment is null then 1 else 0 end) as null_segment,
sum(case when country is null then 1 else 0 end) as null_country,
sum(case when city is null then 1 else 0 end) as null_city,
sum(case when state is null then 1 else 0 end) as null_state,
sum(case when `Postal Code` is null then 1 else 0 end) as null_postal,
sum(case when region is null then 1 else 0 end) as null_region,
sum(case when category is null then 1 else 0 end) as null_category,
sum(case when `Sub-Category` is null then 1 else 0 end) as null_sub_category,
sum(case when sales is null then 1 else 0 end) as null_sales,
sum(case when quantity is null then 1 else 0 end) as null_quantity,
sum(case when discount is null then 1 else 0 end) as null_discount,
sum(case when profit is null then 1 else 0 end) as null_profit
from superstore_sales.samplesuperstore


-- numeric data validation
select 
min(sales) as min_sales,
max(sales) as max_sales,
min(profit) as min_profit,
max(profit) as max_profit,
min(quantity) as min_quantity,
max(quantity) as max_quantity,
min(discount)as min_discount,
max(discount)as max_discount
from superstore_sales.samplesuperstore

-- as per my KPI
select 
round(sum(sales),2)as total_sales,
round(sum(profit),2) as total_profit,
count(*)as total_count,
round(sum(profit)/sum(sales)*100,2) as total_margin
from superstore_sales.samplesuperstore


-- Question1:Product Profitability
select category,
`Sub-Category` as sub_category,
count(*)as total_order,
round(sum(sales),0) as total_sales,
round(sum(profit),0) as total_profit,
round(sum(profit)/sum(sales)*100,2) as total_margin
from superstore_sales.samplesuperstore
group by category, `Sub-Category`
order by total_profit ;


-- Question2 :Discount Impact on Orders, Sales & Profit
select 
case 
	when discount =0 then '0%-no discount' 
	when discount<=0.2 then "1-20%-Low"
	when discount<=0.5 then "21-50%-Medium"
	else '50%+ Heavy'
end as discount_slab,
count(*) as total_order,
round(sum(sales),2) as total_sales,
round(sum(profit),2) as total_profit ,
round((sum(profit) /sum(sales))*100 ,2) as total_margin 
from superstore_sales.samplesuperstore 
group by discount_slab 
order by total_profit  desc;

-- Question3: Region & Segment Contribution
select region,segment,
count(*) as total_order,
round(sum(sales),2) as total_sales,
round(sum(profit),2) as total_profit ,
round((sum(profit) /sum(sales))*100 ,2) as total_margin 
from superstore_sales.samplesuperstore 
group by region,segment
order by total_profit desc

-- Question4: Shipping Mode Performance
select `Ship Mode` as ship_mode,
count(*) as total_order,
round(sum(sales),2) as total_sales,
round(sum(profit),2) as total_profit ,
round((sum(profit) /sum(sales))*100 ,2) as total_margin
from superstore_sales.samplesuperstore 
group by `Ship Mode`
order by total_sales desc

-- Question5 : Loss-Making Sub-Categories vs. Discount
select `Sub-Category`as sub_category,
round(sum(case 
	when discount =0 then profit else 0 
end),2) as Profit_0_percent,
round(sum(case 
	when discount >0 and discount <=0.2 then profit else 0
end),2) as profit_1_to_20_percent,
round(sum(case 
	when discount > 0.2 then profit else 0 
end),2) as above_20_percentage,
round(sum(profit ),2)as total_profit
from superstore_sales.samplesuperstore
where `Sub-Category` in ('Tables','Bookcases','Supplies')
group by  `Sub-Category`
order by total_profit

-- Question6 : Loss-Making Region and States
select 
region,
state,
count(*)as total_order,
round(sum(sales),2) as total_sales,
round(sum(profit),2) as total_profit,
round((sum(profit)/sum(sales))*100,2) as total_margin
from superstore_sales.samplesuperstore
group by region ,state
having sum(profit)<0
order by total_profit;

-- Question7:Quantity vs. Discount & Profit
select 
quantity,
count(*)as total_order,
round(avg(discount)*100,2) as avg_dis_percentage,
round(sum(sales),2)as total_sales,
round(sum(profit),2) as total_profit
from superstore_sales.samplesuperstore
group by quantity 
order by quantity 

-- Question8:Impact of Capping Discounts Above 20%
select 
case 
	when discount <=0.2 then "Below or Equal 20%"
	else "above(20%)"
end as discount_policy,
count(*)as total_orders,
round(sum(sales),2) as total_sales,
round(sum(profit),2) as total_profit,
round((sum(profit)/sum(sales))*100,2) as margin
from superstore_sales.samplesuperstore
group by discount_policy 
order by total_profit desc




