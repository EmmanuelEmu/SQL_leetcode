-- Use LeetCode database
USE leetcode;

-- Create tables
CREATE TABLE IF NOT EXISTS SalesPerson (
    sales_id INT,
    name VARCHAR(255),
    salary INT,
    commission_rate INT,
    hire_date DATE
);

CREATE TABLE IF NOT EXISTS Company (
    com_id INT,
    name VARCHAR(255),
    city VARCHAR(255)
);

CREATE TABLE IF NOT EXISTS Orders (
    order_id INT,
    order_date DATE,
    com_id INT,
    sales_id INT,
    amount INT
);

-- Clear previous data
TRUNCATE TABLE SalesPerson;
TRUNCATE TABLE Company;
TRUNCATE TABLE Orders;

-- Insert data into SalesPerson
INSERT INTO SalesPerson (sales_id, name, salary, commission_rate, hire_date) VALUES 
(1, 'John', 100000, 6, '2006-04-01'),
(2, 'Amy', 12000, 5, '2010-05-01'),
(3, 'Mark', 65000, 12, '2008-12-25'),
(4, 'Pam', 25000, 25, '2005-01-01'),
(5, 'Alex', 5000, 10, '2007-02-03');

-- Insert data into Company
INSERT INTO Company (com_id, name, city) VALUES
(1, 'RED', 'Boston'),
(2, 'ORANGE', 'New York'),
(3, 'YELLOW', 'Boston'),
(4, 'GREEN', 'Austin');

-- Insert data into Orders
INSERT INTO Orders (order_id, order_date, com_id, sales_id, amount) VALUES 
(1, '2014-01-01', 3, 4, 10000),
(2, '2014-02-01', 4, 5, 5000),
(3, '2014-03-01', 1, 1, 50000),
(4, '2014-04-01', 1, 4, 25000);



-- Run the LEFT JOIN query
with red_sale as (
	SELECT ord.order_id, ord.order_date, ord.com_id, com.name as com_name, ord.sales_id as red_id, amount
	FROM Orders AS ord
	LEFT JOIN Company AS com
	ON ord.com_id = com.com_id
)


select name 
from salesperson as slp
where slp.sales_id not in (select red_id from red_sale where com_name = "RED");



drop table Salesperson, Company, Orders;