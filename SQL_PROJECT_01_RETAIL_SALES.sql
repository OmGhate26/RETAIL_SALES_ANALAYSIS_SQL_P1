-- SQL Retail Sales Analysis 
Create Database sql_project_p1;

-- create table
Create Table retail_sales 
 			(

				transactions_id Int Primary key,
				sale_date date,
				sale_time time,
				customer_id int,
				gender varchar(15),	
				age int,
				category varchar(15),
				quantiy int,
				price_per_unit float,
				cogs float,
				total_sale float

			);

select * from retail_sales
limit 10 ;

select 
count (*)
from retail_sales ;


select * from retail_sales
where sale_date is null;


select * from retail_sales
where 
      transactions_id is null
	  OR
	  Sale_date is null
	  or
	  sale_time is null
	  or
	  gender is null
	  or 
	  customer_id is null
	  or 
	  gender is null
	  or
	  age is null
	  or
	  category is null
	  or 
	  quantiy is null
	  or 
	  cogs is null
	  or
	  total_sale is null
	  or 
	  price_per_unit is null
	  ;


-- we found there are null values in quantity, priceperunit, Cogs and total_sales
-- there are 10 null values in age fill(Men age as 40 and females age as 32)
-- Number of Nulls are rows 


-- fill the null values with number in age column
 
 update retail_sales
 set age = CASE
 	when gender = 'Male' then 40
	 when gender = 'Female' then 32
 end 
 where age is null;

-- remove the null values as follows

Delete from retail_sales
where 
      transactions_id is null
	  OR
	  Sale_date is null
	  or
	  sale_time is null
	  or
	  gender is null
	  or 
	  category is null
	  or 
	  quantiy is null
	  or 
	  cogs is null
	  or
	  total_sale is null
	  ;

	-- we have deleted the null values 
	-- check if all the null values are deleted 
	

-- we have clean all the data as we have removed all the null values from the data


-- Data Exploration
-- how many sales we have 

select count(*) as total_sales
from retail_sales;

-- how many customers we have 

select count(distinct customer_id) as total_customers from retail_sales;

-- how many catogories we have 
select count (distinct category) as Total_Category from retail_sales;
select distinct category as category_name from  retail_sales; -- 3 categories 1.Electronics, 2. clothing 3. beauty


-- Data Analysis & Business key problems & Answers

--Q1. Write a SQL query to retrieve all columns for sales made on '2022-11-05:

Select * 
from Retail_sales
where sale_date ='2022-11-05' ;  -- total 11 sales have made on that date


-- Q2. Write a SQL query to retrieve all transactions where the category is 'Clothing' and
-- the quantity sold is more than 4 in the month of Nov-2022:

Select *
from retail_sales
where category = 'Clothing'
      and 
	  to_char(sale_date,'YYYY-MM')= '2022-11'
	  AND 
	  quantiy >= 4;


--Q3. Write a SQL query to calculate the total sales (total_sale) for each category.:
  Select Category, 
  	sum(total_sale)as net_sale,
  	COUNT (*) as total_orders
from retail_sales
group by 1


-- Q4. Write a SQL query to find the average age of customers who purchased items from the 'Beauty' category.:

Select 
	round(Avg(age),2) as Avg_age
from retail_sales
where category ='Beauty'


-- Q5. Write a SQL query to find all transactions where the total_sale is greater than 1000.:

Select * 
from retail_sales
where total_sale > '1000'

-- Q6. Write a SQL query to find the total number of transactions (transaction_id) made by 
-- each gender in each category.:
 SELECT 
 		category, 
		gender,
		count (*) as total_trans
	from retail_sales
	group by 
	category,gender
	order by 1
	;


-- Q7Write a SQL query to calculate the average sale for each month. Find out best selling month in each year:
-- solved using rank 

	select  
		EXTRACT(year FROM sale_date)as year,
		EXTRACT(MONTH FROM sale_date)as Month,
		avg(Total_sale) as avg_sale,
		Rank() over (PARTITION BY EXTRACT(YEAR FROM SALE_DATE) ORDER BY AVG (Total_Sale)desc) as rank
	from retail_sales
	group by 1, 2 
   
-- solve using CTE

select
		year,
		month,
		avg_sale
from
(
select  
		EXTRACT(year FROM sale_date)as year,
		EXTRACT(MONTH FROM sale_date)as Month,
		avg(Total_sale) as avg_sale,
		Rank() over (PARTITION BY EXTRACT(YEAR FROM SALE_DATE) ORDER BY AVG (Total_Sale)desc) as rank
	from retail_sales
	group by 1, 2 
) as t1
   where rank =1
   
-- Q8 **Write a SQL query to find the top 5 customers based on the highest total sales **:

select * from retail_sales;

select 
		customer_id,
		sum(total_sale)as total_sales
	from retail_sales
	group by 1 
	order by 2 desc
	limit 5

-- Q9 Write a SQL query to find the number of unique customers who purchased items from each category.:

select 
		Category,
		count(distinct customer_id) as unique_customer
	from retail_sales
	group by category


-- Q10 Write a SQL query to create each shift and number of orders (Example Morning <12, Afternoon Between 12 & 17, Evening >17):
-- case statement


with hourly_sale
as
(
Select *,
	CASE 
		 WHEN extract (hour from sale_time) <12 THEN 'Morning' 
		 WHEN extract (hour from sale_time) between 12 and 17 THEN 'Afternoon'
		 ELSE 'Evening'
	 END AS shift
	 from retail_Sales
) 

select 
	shift,
	count(*) as total_orders
	from hourly_sale
	group by shift

-- select extract(hour from current_time)

-- End of Project



