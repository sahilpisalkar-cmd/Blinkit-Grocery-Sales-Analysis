-- Check for inconsistent fat content labels
select distinct item_fat_content 
from blinkit_data;
SET SQL_SAFE_UPDATES = 0;
-- Standardise: 'LF' and 'low fat' → 'Low Fat', 'reg' → 'Regular'
update blinkit_data SET item_fat_content = 'low fat'
where item_fat_content in ('LF','low fat');

update blinkit_data set item_fat_content = 'regular'
where item_fat_content ='reg';

-- KPI 1: Total Sales Revenue
select round(sum(item_outlet_sales),2) AS total_revenue
from blinkit_data;

-- KPI 2: Average Sales per item
SELECT ROUND(AVG(item_outlet_Sales), 2) AS avg_sales
FROM blinkit_data;

-- KPI 4: Total number of items
select count(*) as total_item
from blinkit_data;

-- Q1: Sales by Fat Content — do customers prefer Low Fat?
select  item_fat_content, count(item_outlet_sales) as total_sales
from blinkit_data
group by item_fat_content;

-- Q2: Which item types generate the most revenue?
select item_type,sum(item_outlet_sales) as totalrevenue,count(*) as total_count
from blinkit_data
group by item_type
order by totalrevenue DESC;

-- Q3: Sales performance by outlet size
select outlet_size, sum(item_outlet_sales) as total_sales
from blinkit_data
group by outlet_size
order by total_sales DESC;

-- Q4: Which location tier performs best?
select outlet_location_type, sum(item_outlet_sales) as totalsales
from blinkit_data
group by outlet_location_type
order by totalsales DESC;

-- Q5: Top 10 highest selling items by MRP range
select 
case 
when item_mrp< 50 then 'budget under 50'
when item_mrp between 50 and 100  then 'budget under 100'
when item_mrp between 100 and 200 then 'budget under 200'
else 'luxury'
END as budget,
sum(item_outlet_sales) as total_sales
from blinkit_data
group by budget
order by total_sales DESC
limit 10;

-- Q7: Best performing outlet type + location combo

SELECT Outlet_Type, Outlet_Location_Type,
       ROUND(SUM(item_outlet_sales), 2) AS total_sales
FROM blinkit_data
GROUP BY Outlet_Type, Outlet_Location_Type
ORDER BY total_sales DESC
LIMIT 10;
