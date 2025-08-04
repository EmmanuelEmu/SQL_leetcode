USE leetcode;
Create table If Not Exists Customer (customer_id int, product_key int);
Create table Product_all_bought (product_key int);
Truncate table Customer;
insert into Customer (customer_id, product_key) values ('1', '5');
insert into Customer (customer_id, product_key) values ('2', '6');
insert into Customer (customer_id, product_key) values ('3', '5');
insert into Customer (customer_id, product_key) values ('3', '6');
insert into Customer (customer_id, product_key) values ('1', '6');
Truncate table Product_all_bought;
insert into Product_all_bought (product_key) values ('5');
insert into Product_all_bought (product_key) values ('6');


SELECT customer_id
FROM (SELECT customer_id, COUNT(distinct product_id) AS cnt FROM Customer GROUP BY customer_id) as single_customer
WHERE single_customer.cnt = (SELECT COUNT(distinct product_key) FROM Product_all_bought);