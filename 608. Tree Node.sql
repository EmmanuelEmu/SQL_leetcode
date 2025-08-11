use leetcode;

Create table If Not Exists Tree (id int, p_id int);
Truncate table Tree;
insert into Tree (id, p_id) values ('1', NULL);
insert into Tree (id, p_id) values ('2', '1');
insert into Tree (id, p_id) values ('3', '1');
insert into Tree (id, p_id) values ('4', '2');
insert into Tree (id, p_id) values ('5', '2');



-- selecting unique parent node 
WITH prt AS (
    SELECT DISTINCT p_id AS parent_nodes
    FROM Tree
    WHERE p_id IS NOT NULL
)

SELECT 
    id, 
    CASE 
        WHEN p_id IS NULL THEN 'ROOT'
        WHEN id IN (SELECT parent_nodes FROM prt) THEN 'INNER'
        ELSE 'LEAF'
    END AS type
FROM Tree;
