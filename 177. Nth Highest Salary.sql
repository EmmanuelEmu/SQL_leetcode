use leetcode;

drop table Employee;
Create table If Not Exists Employee (id int, Salary int);
Truncate table Employee;
insert into Employee (id, salary) values ('1', '100');
insert into Employee (id, salary) values ('2', '200');
insert into Employee (id, salary) values ('3', '300');



CREATE FUNCTION getNthHighestSalary(N INT) RETURNS INT

BEGIN
  RETURN (
    WITH employee_and_count AS (
      SELECT id, salary, COUNT(id) OVER () AS emp_count
      FROM Employee
      ORDER BY salary DESC
    )
    SELECT CASE
             WHEN N >= emp_count THEN NULL
             ELSE salary
           END
    FROM employee_and_count
    LIMIT N-1, 1;
  );
END;
