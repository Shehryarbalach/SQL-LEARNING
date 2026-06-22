-- Creating DB
Create Database Shehryar;

-- Creating Table
Create Table Results
(
		Semester int,
        marks	 int,
        Uni_name varchar(400)
);

-- adding records into table 

insert into results
values
(1,69,"FUUAST"),
(2,99,"FUUAST");

-- constraints  ( not null , unique , Primary key , Check , Default) contraints means rules at columns level


Create Table Results_Subject_wise
(
		Semester int not null,
        Subject int,
        marks	 int,
        Uni_name varchar(400)
);

insert into Results_Subject_wise
values
(1,1,39,"FUUAST"),
(1,2,29,"FUUAST");

-- Drop delete  complete table , where truncate just delete the data not the complete table.	
-- DDL mean changing the structure , DML means changing the Data

Alter table Results_Subject_wise
add column Subject_Name varchar(500);

Alter table Results_Subject_wise
rename column Subject to Subject_id;

-- Keys

-- Unique Key    : whenever u see unique values in the column called unique key , null allowed in unique key , u have  more then 1 unique key
-- Primary key   : Same as unique key but null not allowed in primary key , there can be only one primary key
-- Foriegn key   : Create a link between tables , its primary key but another table not mine 
-- Candidate key : a candidates key is multiple unique keys , primary key will be chose from unique key
-- Composite key : A primary key will be make of different columns calles composite key.
-- Sarogate key  : used when natural key too long and inconvenient to use , sarogate automatically update simple keys like 1,2,3,4,5,6



-- First Select 

Select * From Dim_customer;

Select Customer_id , email From dim_customer;


-- Indentation

Select 
	Customer_id , 
	email 
From 
	dim_customer;

-- Where

select
	Customer_id,
    email
From
	dim_customer
Where
	email = 'juan09@example.net'


    

SELECT
	*
From
	dim_customer
WHERE
	(gender = 'F')  And  ((country = 'France') Or  (join_date > '2022-01-01'));


-- Like

SELECT
	*
From
	dim_customer
WHERE
	first_name like 's%';
    
SELECT
	*
From
	dim_customer
WHERE
	first_name like 's%n';
    
SELECT
	*
From
	dim_customer
WHERE
	first_name like 't__f%y';
    
    
--Sorting

SELECT
	*
From
	dim_customer
Where
	join_date > '2022-01-01'
ORDER BY
	Join_date Desc;
    
select
	*
From
	dim_product
Order by
	unit_price Desc
limit
	3
    
-- ALIAS

Select
	product_key As 'Product_key',
    product_id As 'Product_id',
    product_name AS 'Product Name'
From
	dim_product
Limit
	10

-- Grouping


select
	Category,
     avg(unit_price) AS 'AVG Price',
     sum(unit_price) AS 'TOTAL Price'
From
	dim_product
Group by
	Category;
	
    

select
	Category,
     avg(unit_price) AS 'AVG_Price',
     sum(unit_price) AS 'TOTAL_Price'
From
	dim_product
Group by
	Category
Having
	 AVG_price > 500;
    

-- JOINS

-- INNER JOIN : Merge only matching of both tables
-- LEFT  JOIN : Make base the left table use all left table values and extract matching values from right table
-- RIGHT JOIN : Make base the Right table use all left table values and extract matching values from Left table
-- FULL JOIN  : use both table matching or not matching doesnt matter


Create table Orders
(
	O_ID INT,
    Cust_ID INT,
    Price INT
);

insert into orders
Values
(1,101,1000),
(2,201,1100),
(3,501,1200);

Create table Customers
(
	ID INT,
    Name  varchar(100),
    EMAIL  varchar(100)
);

insert into Customers
Values
(101,"LOVE","A@GMAIL.com"),
(201,"ALI","SS"),
(301,"LAMBA","CC");


-- INNER JOIN

Select
	*
From
	Orders O
inner JOin
	Customers C
On
	O.Cust_ID = C.ID

SELECT
	*
From
	Orders O
Left Join
	Customers C
On
	O.Cust_ID = C.ID;

-- RIGHT JOIN

Select
	*
From
	Orders O
RIGHT JOIN
	Customers C
On
	O.Cust_ID = C.ID;
    
-- FULL JOIN (Not supported in my sql)

Select
	*
From
	Orders O 
FULL JOIN
	Customers C
On
	O.Cust_ID = C.ID;

-- UNIONS 

Select
	*
From
	Orders O
Left Join
	customers C
On
	O.Cust_ID = C.ID

union

Select 
	*
From
	Orders O
right Join
	customers C
On
	O.Cust_ID = C.ID;

-- DML COMMAND
-- INSERT COMMAND ( DONE)

-- UPDATE 
Update
	Customers
Set
	Name = 'SAM'
Where
	ID = 101;

Select
	*
From
	Customers;
    
-- Delete

Delete From Customers
Where Email = 'SS';


-- TRNASFORMATIONS

Select
	*
From
	fact_sales;
Select
	*
From
	dim_product;
    
Select
	Sales_id , date_Key, customer_key , store_key,discount,quantity_sold,total_amount,
	total_amount-discount As 'Sale amount',
    discount/total_amount * 100 As 'Disc',
    P.product_name
FROM
	fact_sales F
Left Join
	dim_product P
On
	F.product_key = P.product_key
    
-- Date Transformations
-- Current Date

Select
	date,
    now()
From
	dim_date
    

Select
	date,
    utc_timestamp()
From
	dim_date
    
Select
	date,
    year(date),
    month(date),
    day(date),
    weekday(date),
    dayname(date),
    year(date)-2,
    date((utc_timestamp)),
    DATEDIFF(date(utc_timestamp()),date) As 'total_days',
    Cast('2026-01-01' As Date)
From
	dim_date;
    
Select
	Date,
    Date_format(date,"%D-%M-%Y")
From
	dim_date
    
-- TEXT FUNCTIONS

Select
	Concat(First_name ," ", Last_name),
    CONCAT_WS(" ",First_name,Last_name),
    Length(first_name),
    Upper(Country),
    lower(Country),
    Substring(email,1,10),
    REPLACE(email,"@","-"),
    left(email,5),
    right(email,10),
    Reverse(email)
From
	dim_customer;
    
    
-- Condiotionals

Select
	*,
Case
	When Unit_price <= 100 then 'Affordable'
    when unit_price <= 200 then 'economical'
    else 'Expensive' end As Price_Cat
From
	dim_product
    
Select
	*,
Case
	When category = 'Clothing' and  Unit_price <= 100 then 'Affordable'
    when category = 'Clothing' and unit_price <= 200 then 'economical'
    when category = 'Clothing' and unit_price >= 200 then 'Expensive'
    else category end As Price_Cat
From
	dim_product



Select
	*
From
	Fact_sales;
    
-- Window Functions

-- Window function means calculations across a rows but not aggeregating or collapsing the rown ,
-- we can do ranking , moving average etc row by row


SELECT
	*,
    Avg(unit_price) Over(Order by unit_price) As "Moving Average",
    SUM(unit_price) Over(Order by unit_price) As "Running Total"
FROM 
	dim_product;

-- FRAMES

Select
		*,
        Avg(unit_price) Over( order by unit_price Rows between unbounded preceding and unbounded following) As "Average"
From
	dim_product;
	
-- RANKING    RANK , Dense Rank , Row Number

Select
	unit_price,
    ROW_NUMBER () over ( order by unit_price) As rown_number,
    RANK() Over ( order by unit_price) As Ranking,
    DENSE_RANK()  OVER ( order by unit_price) As 'DENSE_RANK'
From
	dim_product;
    
    
Select
	unit_price,
    category,
    ROW_NUMBER () over (Partition by Category order by unit_price) As rown_number,
    RANK() Over (Partition by Category order by unit_price) As Ranking,
    DENSE_RANK()  OVER (Partition by Category order by unit_price) As 'DENSE_RANK'
From
	dim_product;
    
-- SUB QUERY  QUERY WITH IN A QUERY 

Select
	*,
    row_number () over (order by unit_price Desc) As Ranks
From
	dim_product

with Sub_Query As
(Select
	*,
    row_number () over (order by unit_price Desc) As Ranks
From
	dim_product)
    
Select
	*
From
	Sub_Query
Where
	Ranks = 5


-- Sceniro - 1

with Sub_Query As
(Select
	*,
    row_number () over (partition by Category order by unit_price Desc) As Ranks
From
	dim_product)
    
Select
	*
From
	Sub_Query
Where
	Ranks = 5
    
    
-- Sceniro 2 remove dublicate

select 
	*
from
	Customers
    
insert into Customers
Value
	(301 , "LAMBA" , "CC"),
    (401 , "ss", "DD")
    
Select
	D.*
From
(select 
	*,
    row_number () over (partition by ID order by ID) as dub
from
	Customers) As D
where
	dub = 1
    
    
-- Views is just your stored query in sql 


Create view DUB As
(Select
	D.*
From
(select 
	*,
    row_number () over (partition by ID order by ID) as dub
from
	Customers) As D
where
	dub = 1)

Select * from DUB


-- Stored procedures is predefined set of sql statement and equilant to function in programming language
-- Stored procedure is like a complete long sql statement of dozen of lines where u just type call and procedure name and ur work done

-- Functions in SQL means Customized Function .....















