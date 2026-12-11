"Shwo data bases name"

SELECT datname FROM pg_database;


-- data exploration

select * from zepto;

-- count of rows 

select count(*) From Zepto;

-- sample data 

select * from Zepto
limit 10;

-- Null Values 
Select * from Zepto 
Where name is null 
or 
category is null 
or 
mrp is null 
or 
quantity is null 
or 
Discountpercent is null 
or
discountedsellingprice is null 
or 
weightingms is null 
or
availablequantity is null;


-- different prpoduct categories

select distinct category
from zepto
order by category;


--product IN stock vs OUT of stock

select outofstock, count(Sku_id)
from zepto
group by outofstock;

--product name present multiple times

Select name, count(sku_id) as "number of skus"
from Zepto
group BY name 
having count(sku_id) > 1
order by count(sku_id) desc;

-- data cleaning

-- product with price = 0
select * from zepto
where mrp = 0 or discountedsellingprice = 0;

-- delete row 
delete from zepto 
where mrp = 0;

-- update 
-- convert paisa to rupees

update zepto 
set mrp = mrp/100.0,
discountedsellingprice = discountedsellingprice/100.0;

select * from zepto

Select mrp, discountedsellingprice from zepto; 

-- Q1. Find the top 10 best-value products based on the discount percentage.
Select distinct name ,mrp, Discountpercent
From zepto
order by discountpercent Desc
limit 10;	

-- Q2. What are the product with high MRP but out of stock?
select distinct name,MRP 
from Zepto
where outofstock = true and mrp > 300 
order by mrp desc;


-- Q3. Calculate estimated revenue for each category.
select category ,
sum(discountedsellingprice * availablequantity) AS Total_Revenue
from zepto
group by category
order by total_revenue;
-- Q4. Find al products where MRP is greater than ₹500 and discount is less than 10%.
select distinct name, mrp, discountpercent
from zepto
where mrp > 500 and discountpercent < 10 
order by mrp desc , discountpercent desc; 

-- Q5. Identify the top 5 categories offering the highest average discount percentage.
select category,
round (avg (discountpercent),2) as avg_discount
from zepto
group by category
order by avg_discount desc
limit 5;
-- Q6. Find the price per gram products above 100g and sort by best value.
select distinct name,weightingms, discountedsellingprice,
ROUND(discountedsellingprice/weightingms,2) AS price_per_gms
From zepto
where weightingms >= 100
order by price_per_gms;
-- Q7. Group the product into categories like low, Medium, Bulk.
select distinct name , weightingms,
case WHEN weightingms < 1000 then 'Low'
	WHEN weightingms < 5000 then 'Medium'
	else 'Bulk'
	end as weight_category
from Zepto;
-- Q8. What is the total Inventory Weight per Category
select category,
SUM (weightingms * availablequantity) 
as total_weight
from zepto
group by category 
order by total_weight; 	
 