use leetcode;
Create table If Not Exists Triangle (x int, y int, z int);
Truncate table Triangle;
insert into Triangle (x, y, z) values ('13', '15', '30');
insert into Triangle (x, y, z) values ('10', '20', '15');


select *, CASE
			when x>0 and y>0 and z>0 and x+y>z then "YES"
            else "NO"
			END AS triangle
from Triangle;