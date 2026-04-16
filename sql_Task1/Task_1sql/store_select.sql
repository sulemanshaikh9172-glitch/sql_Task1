CREATE table superstore1(
    order_id VARCHAR(20),
    order_date DATE,
    ship_date DATE,
    customer_name VARCHAR(50),
    city VARCHAR(50),
    category VARCHAR(50),
    sales NUMERIC
)
select * from superstore1

copy superstore
FROM 'C:\BA9\superstore.csv'
DELIMITER ','
CSV HEADER;

SELECT column_name
FROM information_schema.columns
WHERE table_name = 'superstore1';

COPY superstore1 (
    order_id,
    order_date,
    ship_date,
    customer_name,
    city,
    category,
    sales
)
FROM 'C:/BA9/superstore.csv'
DELIMITER ','
CSV HEADER;

select * from superstore1
select * from superstore1 where category = 'Technology'
select * from superstore1 where sales >= 2000
select * from superstore1 where city = 'Kolkata'
select DISTINCT city from superstore1
select sales from superstore1 where city ='Kolkata'
select * from superstore1 where order_date >= '2023-04-01' and sales >=3081.35
select * from superstore1 where city = 'Pune' and sales >= 2000
select * from superstore1 order by sales DESC limit 5
SELECT * FROM superstore1 WHERE category = 'Technology';
SELECT * FROM superstore1 WHERE sales >= 2000;
SELECT * FROM superstore1 WHERE city = 'Kolkata';
SELECT DISTINCT city FROM superstore1;
SELECT sales FROM superstore1 WHERE city = 'Kolkata';
SELECT * FROM superstore1 WHERE order_date >= '2023-04-01' AND sales >= 3081.35;
SELECT * FROM superstore1 WHERE city = 'Pune' AND sales >= 2000;
SELECT * FROM superstore1 ORDER BY sales DESC LIMIT 5;
SELECT * FROM superstore1 WHERE category = 'Furniture';
SELECT * FROM superstore1 WHERE category = 'Office Supplies';
SELECT * FROM superstore1 WHERE sales <= 1000;
SELECT * FROM superstore1 WHERE sales BETWEEN 1000 AND 3000;
SELECT * FROM superstore1 WHERE city = 'Mumbai';
SELECT * FROM superstore1 WHERE city = 'Delhi';
SELECT * FROM superstore1 WHERE city = 'Hyderabad';
SELECT * FROM superstore1 WHERE city = 'Chennai';
SELECT * FROM superstore1 WHERE city = 'Bangalore';
SELECT * FROM superstore1 WHERE order_date >= '2023-06-01';
SELECT * FROM superstore1 WHERE ship_date >= '2023-07-01';
SELECT * FROM superstore1 WHERE city = 'Pune' AND category = 'Technology';
SELECT * FROM superstore1 WHERE city = 'Kolkata' AND category = 'Furniture';
SELECT * FROM superstore1 WHERE city = 'Mumbai' AND sales > 2500;
SELECT * FROM superstore1 WHERE city = 'Delhi' AND sales < 1500;
SELECT * FROM superstore1 WHERE city = 'Chennai' AND sales >= 3000;
SELECT * FROM superstore1 WHERE category = 'Technology' AND sales > 4000;
SELECT * FROM superstore1 WHERE category = 'Furniture' AND sales < 2000;
SELECT * FROM superstore1 WHERE category = 'Office Supplies' AND sales > 1000;
SELECT city FROM superstore1 WHERE sales > 4500;
SELECT customer_name FROM superstore1 WHERE city = 'Pune';
SELECT order_id FROM superstore1 WHERE city = 'Mumbai';
SELECT * FROM superstore1 ORDER BY sales ASC LIMIT 5;
SELECT * FROM superstore1 ORDER BY order_date DESC LIMIT 10;
SELECT * FROM superstore1 ORDER BY ship_date ASC LIMIT 10;
SELECT DISTINCT category FROM superstore1;
SELECT DISTINCT city, category FROM superstore1;
SELECT COUNT(*) FROM superstore1;
SELECT COUNT(*) FROM superstore1 WHERE city = 'Pune';
SELECT COUNT(*) FROM superstore1 WHERE category = 'Technology';
SELECT SUM(sales) FROM superstore1;
SELECT SUM(sales) FROM superstore1 WHERE city = 'Kolkata';
SELECT AVG(sales) FROM superstore1;
SELECT AVG(sales) FROM superstore1 WHERE category = 'Furniture';
SELECT MAX(sales) FROM superstore1;
SELECT MIN(sales) FROM superstore1;
SELECT * FROM superstore1 WHERE sales = (SELECT MAX(sales) FROM superstore1);
SELECT * FROM superstore1 WHERE sales = (SELECT MIN(sales) FROM superstore1);
SELECT * FROM superstore1 WHERE city IN ('Pune','Mumbai');
SELECT * FROM superstore1 WHERE city IN ('Delhi','Kolkata','Chennai');
SELECT * FROM superstore1 WHERE category IN ('Technology','Furniture');
SELECT * FROM superstore1 WHERE city NOT IN ('Pune');
SELECT * FROM superstore1 WHERE sales NOT BETWEEN 1000 AND 3000;
SELECT * FROM superstore1 WHERE customer_name LIKE 'Customer_1%';
SELECT * FROM superstore1 WHERE customer_name LIKE '%5';
SELECT * FROM superstore1 WHERE customer_name LIKE '%2%';
SELECT * FROM superstore1 WHERE order_id LIKE 'ORD00%';
SELECT * FROM superstore1 WHERE city ILIKE 'pune';
SELECT * FROM superstore1 WHERE city ILIKE 'kolkata';
SELECT * FROM superstore1 WHERE category ILIKE 'technology';
SELECT * FROM superstore1 WHERE order_date BETWEEN '2023-01-01' AND '2023-03-31';
SELECT * FROM superstore1 WHERE order_date BETWEEN '2023-04-01' AND '2023-06-30';
SELECT * FROM superstore1 WHERE order_date BETWEEN '2023-07-01' AND '2023-09-30';
SELECT * FROM superstore1 WHERE order_date BETWEEN '2023-10-01' AND '2023-12-31';
SELECT * FROM superstore1 WHERE ship_date BETWEEN '2023-01-01' AND '2023-06-30';
SELECT * FROM superstore1 WHERE ship_date BETWEEN '2023-07-01' AND '2023-12-31';
SELECT city, COUNT(*) FROM superstore1 GROUP BY city;
SELECT category, COUNT(*) FROM superstore1 GROUP BY category;
SELECT city, SUM(sales) FROM superstore1 GROUP BY city;
SELECT category, SUM(sales) FROM superstore1 GROUP BY category;
SELECT city, AVG(sales) FROM superstore1 GROUP BY city;
SELECT category, AVG(sales) FROM superstore1 GROUP BY category;
SELECT city, MAX(sales) FROM superstore1 GROUP BY city;
SELECT city, MIN(sales) FROM superstore1 GROUP BY city;
SELECT city FROM superstore1 GROUP BY city HAVING COUNT(*) > 50;
SELECT category FROM superstore1 GROUP BY category HAVING AVG(sales) > 2000;
select * from superstore1



                --update condition--

			
UPDATE superstore1 SET city = 'Pune' WHERE order_id = 'ORD0001';
UPDATE superstore1 SET city = 'Mumbai' WHERE order_id = 'ORD0002';
UPDATE superstore1 SET category = 'Technology' WHERE order_id = 'ORD0003';
UPDATE superstore1 SET category = 'Furniture' WHERE order_id = 'ORD0004';
UPDATE superstore1 SET sales = 2500 WHERE order_id = 'ORD0005';
UPDATE superstore1 SET sales = 3200 WHERE city = 'Kolkata';
UPDATE superstore1 SET city = 'Delhi' WHERE city = 'Chennai';
UPDATE superstore1 SET city = 'Hyderabad' WHERE city = 'Bangalore';
UPDATE superstore1 SET sales = sales + 500 WHERE city = 'Pune';
UPDATE superstore1 SET sales = sales - 200 WHERE city = 'Mumbai';
UPDATE superstore1 SET sales = sales * 1.10 WHERE category = 'Technology';
UPDATE superstore1 SET sales = sales * 0.95 WHERE category = 'Furniture';
UPDATE superstore1 SET category = 'Office Supplies' WHERE sales < 1000;
UPDATE superstore1 SET category = 'Technology' WHERE sales > 4000;
UPDATE superstore1 SET city = 'Kolkata' WHERE sales BETWEEN 1000 AND 1500;
UPDATE superstore1 SET sales = 1800 WHERE city = 'Delhi' AND category = 'Furniture';
UPDATE superstore1 SET sales = 2200 WHERE city = 'Pune' AND category = 'Technology';
UPDATE superstore1 SET customer_name = 'VIP_Customer' WHERE sales > 4500;
UPDATE superstore1 SET customer_name = 'Regular_Customer' WHERE sales < 500;
UPDATE superstore1 SET ship_date = '2023-12-31' WHERE city = 'Mumbai';
UPDATE superstore1 SET order_date = '2023-01-01' WHERE city = 'Pune';
UPDATE superstore1 SET city = 'Nagpur' WHERE customer_name = 'Customer_10';
UPDATE superstore1 SET category = 'Furniture' WHERE customer_name = 'Customer_20';
UPDATE superstore1 SET sales = 999 WHERE customer_name = 'Customer_30';
UPDATE superstore1 SET city = 'Surat' WHERE order_id = 'ORD0010';
UPDATE superstore1 SET city = 'Jaipur' WHERE order_id = 'ORD0011';
UPDATE superstore1 SET city = 'Indore' WHERE order_id = 'ORD0012';
UPDATE superstore1 SET sales = sales + 100 WHERE order_id = 'ORD0013';
UPDATE superstore1 SET sales = sales - 50 WHERE order_id = 'ORD0014';
UPDATE superstore1 SET category = 'Technology' WHERE order_id = 'ORD0015';
UPDATE superstore1 SET category = 'Furniture' WHERE order_id = 'ORD0016';
UPDATE superstore1 SET category = 'Office Supplies' WHERE order_id = 'ORD0017';
UPDATE superstore1 SET customer_name = 'Updated_Name1' WHERE order_id = 'ORD0018';
UPDATE superstore1 SET customer_name = 'Updated_Name2' WHERE order_id = 'ORD0019';
UPDATE superstore1 SET ship_date = '2023-08-15' WHERE order_id = 'ORD0020';
UPDATE superstore1 SET ship_date = '2023-09-10' WHERE order_id = 'ORD0021';
UPDATE superstore1 SET order_date = '2023-03-05' WHERE order_id = 'ORD0022';
UPDATE superstore1 SET order_date = '2023-04-07' WHERE order_id = 'ORD0023';
UPDATE superstore1 SET city = 'Pune' WHERE sales > 3000;
UPDATE superstore1 SET city = 'Mumbai' WHERE sales < 700;
UPDATE superstore1 SET sales = 5000 WHERE category = 'Technology' AND city = 'Delhi';
UPDATE superstore1 SET sales = 1500 WHERE category = 'Furniture' AND city = 'Pune';
UPDATE superstore1 SET category = 'Luxury' WHERE sales > 4800;
UPDATE superstore1 SET category = 'Budget' WHERE sales < 600;
UPDATE superstore1 SET customer_name = 'Prime_User' WHERE city = 'Hyderabad';
UPDATE superstore1 SET customer_name = 'Gold_User' WHERE city = 'Kolkata';
UPDATE superstore1 SET sales = sales + 250 WHERE city IN ('Pune','Mumbai');
UPDATE superstore1 SET sales = sales - 100 WHERE city IN ('Delhi','Kolkata');
UPDATE superstore1 SET city = 'Ahmedabad' WHERE category = 'Office Supplies';
UPDATE superstore1 SET ship_date = '2023-11-11' WHERE sales > 4000;
select * from superstore1
