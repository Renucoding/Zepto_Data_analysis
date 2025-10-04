SELECT * FROM zepto_sql.zepto_v2;

-- Data exploration 
-- Count of rows 
select count(*) from zepto_v2;

-- sample data 
select * from zepto_v2
limit 10;

-- Checking null values
select * from zepto_v2
where name is null
OR
category is null	
or 
mrp is null	
or 
discountPercent is null	
or 
availableQuantity is null	
or
weightInGms is null	
or
outOfStock is null	
or
quantity is null;	

-- Different product categories 
select distinct category
from zepto_v2
order by Category;

-- PRoduct in stock vs out of stock 
select outofstock, count(availableQuantity)
from zepto_v2
group by outOfStock;

select * from zepto_v2;

-- Product names present multiple times 
select name , count(*) as item_count  
from zepto_v2
group by name 
having count(*)>1
order by item_count  desc 
limit 10;

-- Data cleaning 
-- Product price with 0

select * from zepto_v2
where mrp = 0 or discountedSellingPrice = 0;   
-- Deleting the 0 price product 

SET SQL_SAFE_UPDATES = 0;
DELETE FROM zepto_v2 
WHERE mrp = 0;
SET SQL_SAFE_UPDATES = 1;

-- Converting pesa into rupees
SET SQL_SAFE_UPDATES = 0;
UPDATE zepto_v2
SET mrp = mrp / 100.0,
    discountedSellingPrice = discountedSellingPrice / 100.0;
SET SQL_SAFE_UPDATES = 1;

select mrp, discountedSellingPrice from zepto_v2;

-- 1. Find the top 10 best-value products based on the discount percentage
select * from zepto_v2;
SELECT DISTINCT NAME, MRP, discountPercent
FROM zepto_v2
order by discountPercent desc
limit 10;

-- 2. What are the products with High MRP but out of stock 
select name, mrp
from zepto_v2
where outOfStock = true and mrp > 300
order by mrp desc;

-- 3. Calculate Estimated Revenue for each category 
select Category, sum(discountedSellingPrice* availableQuantity) as tot_revenue
from zepto_v2
group by Category
order  by tot_revenue;
select*from zepto_v2;
-- 4. Find all products where mrp is greater than 500RS and discount is less than 10%
select distinct name, mrp, discountPercent
from zepto_v2
where mrp > 500 And discountPercent < 10
order by mrp desc, discountPercent desc;

-- 5. Identify the top 5 categories offering the highest average discount percentage.
select Category, 
round(avg(discountPercent),2) as avg_discount
from zepto_v2
group by Category
order by avg_discount desc
limit 5;

-- 6. Find the price per gram for products above 100g and sort by the best value.
select distinct name, weightInGms, discountedSellingPrice,
round(discountedSellingPrice/weightInGms,2) as price_per_gram
from zepto_v2
where weightInGms >= 100
order by price_per_gram desc;

-- 7. Group the product into categories like Low, Medium, Bulk. 
select distinct name, weightInGms,
case when weightInGms <1000 Then 'Low' 
	when weightInGms < 5000 then 'Medium'
    else 'Bulk'
    end as weight_category
from zepto_v2;

-- This will help in marketing strategy  packaging, bulk order strategy   

-- 8. WHat is the total inventory weight per category 
select * from zepto_v2;

select Category, sum(weightInGms * availableQuantity) as tot_weight 
from zepto_v2
group by Category
order by tot_weight;
-- This is good for wearhouse plan and identify bulk order category 

