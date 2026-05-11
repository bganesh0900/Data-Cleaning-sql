
SELECT * FROM dim_sales.fact_sales;
SELECT * FROM dim_products;


create table facts_sales
like fact_sales;
select* from facts_sales;

insert facts_sales
select * from fact_sales;

-- I dont have any  duplication in my table--
select * from(
select*,
row_number() 
over(partition by order_number,product_key,customer_key,order_date,shipping_date,due_date,sales_amount,quantity,price) as row_num
from facts_sales) g
where row_num >1;

-- in case we have Duplicates and we can use this function--

with duplication as (
	select*,
	row_number() 
	over(partition by order_number,product_key,customer_key,order_date,shipping_date,due_date,sales_amount,quantity,price) as row_num
	from facts_sales
)
delete 
from duplication
where row_num >1; -- it will show error and  after we will try this one--

CREATE TABLE `facts_sales2` (
  `order_number` text,
  `product_key` int DEFAULT NULL,
  `customer_key` int DEFAULT NULL,
  `order_date` text,
  `shipping_date` text,
  `due_date` text,
  `sales_amount` int DEFAULT NULL,
  `quantity` int DEFAULT NULL,
  `price` int DEFAULT NULL,
  `row_num` int
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

insert facts_sales2
select*,
	row_number() 
	over(partition by order_number,product_key,customer_key,order_date,shipping_date,due_date,sales_amount,quantity,price) as row_num
	from facts_sales;
    select * from facts_sales2;
    
 delete 
 from facts_sales2 
 where row_num > 1;
 -- . You are using safe update mode and you tried to update a table without a WHERE that uses a KEY column. 
--  To disable safe mode, toggle the option in Preferences -> SQL Editor and reconnect.	0.000 sec
SET SQL_SAFE_UPDATES = 0;
-- This will re‑activate the safeguard, 
-- so MySQL will once again block DELETE or UPDATE
-- statements unless they use a key column in the WHERE clause.
SET SQL_SAFE_UPDATES = 1;

--  standardizing data--
 select order_date,str_to_date(order_date,'%Y-%m-%d')
 from facts_sales2;


update facts_sales2 
set order_date = str_to_date(order_date,'%Y-%m-%d'); -- it shows error 
 
 -- by using alter  function  we can update the text  to date --

alter  table facts_sales2  
modify column order_date date;
alter  table facts_sales2  
modify column  shipping_date date;
alter  table facts_sales2  
modify column  due_date date;

-- now i am checking null in table in case i found any null values in a table i write this  query
-- step 1 checking null values--

select* from facts_sales2
where sales_amount is null 
and price is null
and order_number;  -- i dont have null values in table --

-- step 2 -- in case i have null values in my table i can use this query
select distinct order_number from facts_sales2;-- seeing distinct values in table and it shows the null and blanks values in table

select* from facts_sales2
where order_number is null
or order_number = '';

-- in case it will shows blanks values and null values in a table 
-- and we can reference the same customer data to the null values .. 
-- like this 

                               -- in my facts_sales2 table dont have duplicates and null values --
                               -- that why i take example for bikes table and with examples  --


-- take this example  
-- “Missing bike models were filled by referencing the same bike name. This ensured consistency and removed null values from the dataset.”

-- id |  bike_n model
-- -+-----------+-----
-- 1  | Yamaha  R15
-- 2  | Yamaha  null
-- 3  | Honda   CBR
-- 4  | Honda   null

 -- Step 1: Identify missing values  
-- Sentence: First, I check which rows in the bikes table have NULL in the model column.  

SELECT * 
FROM bikes
WHERE model IS NULL;

-- Step 2: Find reference rows  
-- Sentence: Next, I look for other rows with the same bike_name that already have a valid model value.  

SELECT * 
FROM bikes
WHERE model IS NOT NULL;

-- Step 3: Match missing rows with valid rows  
-- Sentence: Then, I join the rows with NULL models to the rows with valid models using the bike_name column.  

SELECT b1.id, b1.bike_name, b1.model AS missing_model, 
       b2.model AS reference_model
FROM bikes b1
JOIN bikes b2 
  ON b1.bike_name = b2.bike_name
WHERE b1.model IS NULL 
  AND b2.model IS NOT NULL;
  
-- step4 Update missing values  
-- Sentence: After that, I update the rows with NULL models by copying the model from the matching reference row.  

UPDATE bikes b1
JOIN bikes b2 
  ON b1.bike_name = b2.bike_name
SET b1.model = b2.model
WHERE b1.model IS NULL 
  AND b2.model IS NOT NULL;
  
-- Step 5: Verify the update  
-- Sentence: Finally, I check the table again to confirm that all missing models have been filled correctly.  
select * from bikes;
-- out put like this 
-- id | bike_name | model
-- -+-----------+------
-- 1  | Yamaha    | R15
-- 2  | Yamaha    | R15
-- 3  | Honda     | CBR
-- 4  | Honda     | CBR  final result like this --

-- Step 1: Identify missing values  
-- Sentence: First, I check which rows have NULL in price and percentage_price.

select * from bikes 
where price is null 
and percentage_price is null;

-- id | bike_name | price | percentage_price
-- -+-----------+-------------+-----------------
-- 1  | Yamaha    | 1000        | 25
-- 2  | Honda     | NULL        | 30
-- 3  | Suzuki    | 800         | NULL
-- 4  | KTM       | 1200        | 40

-- Step 2: Review the rows  
-- Sentence: Next, I review the rows with missing values to confirm which records should be deleted. 

select
      bike_id,
      bike_name,
      price,
      (price * 100.0 / (SELECT SUM(price) FROM bikes)) AS percentage_price -- we dont have any percentage_sales or perc_price 
        from bikes                                                -- we calculate like this 
	 where price is null
     and percentage_price is null ;
     
     --  or-- we have percentage_price in our table  and we write direct query like that
select
      bike_id,
      bike_name,
      price, 
      percentage_price 
      from bikes 
      where price is null 
      and percentage_price is null ;
      
  --    id | bike_name | price | percentage_price
-- -+-----------+-------------+-----------------
-- 2  | Honda     | NULL        | 30
-- 3  | Suzuki    | 800         | NULL


--  Step 3: Delete rows with missing values  
-- Sentence: Then, I delete the rows that contain NULL in either column.
delete
from  bikes
where price is null 
and precentage_price is null ;


-- 4: Verify the deletion  
-- Sentence: Finally, I check the table again to confirm that the rows with missing values are removed. 
select* from bikes;

  --  id | bike_name | price | percentage_price
-- -+-----------+-------------+-----------------
-- 1  | Yamaha    | 1000        | 25
-- 4  | KTM       | 1200        | 40
  
-- 1 remove duplicates
-- 2 standardize the data 
-- 3 null values and blank values  (where bike='';)
-- 4 remove any columns 
