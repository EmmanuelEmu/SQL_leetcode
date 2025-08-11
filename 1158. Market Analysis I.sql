USE leetcode;

CREATE TABLE IF NOT EXISTS Users (
    user_id INT PRIMARY KEY,
    join_date DATE,
    favorite_brand VARCHAR(10)
);

CREATE TABLE IF NOT EXISTS Orders (
    order_id INT PRIMARY KEY,
    order_date DATE,
    item_id INT,
    buyer_id INT,
    seller_id INT
);

CREATE TABLE IF NOT EXISTS Items (
    item_id INT PRIMARY KEY,
    item_brand VARCHAR(10)
);

TRUNCATE TABLE Users;
INSERT INTO Users (user_id, join_date, favorite_brand) VALUES
(1, '2018-01-01', 'Lenovo'),
(2, '2018-02-09', 'Samsung'),
(3, '2018-01-19', 'LG'),
(4, '2018-05-21', 'HP');

TRUNCATE TABLE Orders;
INSERT INTO Orders (order_id, order_date, item_id, buyer_id, seller_id) VALUES
(1, '2019-08-01', 4, 1, 2),
(2, '2018-08-02', 2, 1, 3),
(3, '2019-08-03', 3, 2, 3),
(4, '2018-08-04', 1, 4, 2),
(5, '2018-08-04', 1, 3, 4),
(6, '2019-08-05', 2, 2, 4);

TRUNCATE TABLE Items;
INSERT INTO Items (item_id, item_brand) VALUES
(1, 'Samsung'),
(2, 'Lenovo'),
(3, 'LG'),
(4, 'HP');


with filtered_table as (
	select od.buyer_id as buyer, usr.join_date as joining_date, count(od.order_id) as order_count
	from Orders as od
	inner join Users as usr
	on od.buyer_id = usr.user_id
    where od.order_date like "2019-%"
	group by usr.user_id
)

select t2.buyer as buyer_id, t2.joining_date as join_date, case
															when filtered_table.order_count is null then 0
                                                            else filtered_table.order_count
														end as orders_in_2019
from (
				select od.buyer_id as buyer, usr.join_date as joining_date, count(od.order_id) as order_count
				from Orders as od
				inner join Users as usr
				on od.buyer_id = usr.user_id
				group by usr.user_id
		) as t2
left join filtered_table
on filtered_table.buyer = t2.buyer;



select od.buyer_id as buyer, usr.join_date as joining_date, count(od.order_id) as order_count
				from Orders as od
				inner join Users as usr
				on od.buyer_id = usr.user_id
				group by usr.user_id;
drop table Users, Orders, Items;



-- Write your MySQL query statement below
-- optimized code 
WITH filtered_table AS (
    SELECT 
        od.buyer_id AS buyer, 
        COUNT(od.order_id) AS order_count
    FROM Orders AS od
    WHERE YEAR(od.order_date) = 2019 -- extraction of year instead using like operator
    GROUP BY od.buyer_id
)

SELECT 
    usr.user_id AS buyer_id,
    usr.join_date AS join_date,
    COALESCE(ft.order_count, 0) AS orders_in_2019 -- using COALESCE but i don't have the depth idea about that
FROM Users AS usr
LEFT JOIN filtered_table AS ft
    ON usr.user_id = ft.buyer
ORDER BY usr.user_id;

