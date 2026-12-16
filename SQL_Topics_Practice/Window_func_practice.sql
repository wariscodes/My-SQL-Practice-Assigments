drop database if exists window_function_database;
create database window_function_database;
use window_function_database;
CREATE TABLE employees (
    emp_id INT,
    emp_name VARCHAR(50),
    department VARCHAR(20),
    salary INT
);

INSERT INTO employees VALUES
(1, 'Asha',  'IT', 3000),
(2, 'Sachin', 'HR', 6000),
(3, 'Akash', 'IT', 4500),
(4, 'Amit',  'HR', 7000),
(5, 'Kiran', 'Sales', 5000),
(6, 'Deepa', 'Sales', 2000),
(7, 'Sneha','Finance', 6500);

SELECT *,
	SUM(salary) OVER() AS all_dept_total
FROM employees;

SELECT *,
	SUM(salary) OVER(PARTITION BY department) AS DEPT_TOTAL
FROM employees;

-- ASCENDING ORDER--
SELECT *,
	SUM(salary) OVER(ORDER BY salary) AS running_total_salary
FROM employees;

-- DESCENDING ORDER
SELECT *,
	SUM(salary) OVER(ORDER BY salary DESC) AS running_total_salary
FROM employees;

SELECT *,
	SUM(salary) OVER(PARTITION BY department ORDER BY salary) AS running_total_salary
FROM employees;

-- DESCENDING ORDER PARTION + ORDER
SELECT *,
	SUM(salary) OVER(PARTITION BY department ORDER BY salary DESC) AS running_total_salary
FROM employees;

SELECT emp_name , department , salary,
	AVG(salary) OVER(PARTITION BY department) AS DEPT_AVG
FROM employees;

SELECT emp_name,
	department, salary,
    AVG(salary) OVER() AS overall_avg_salary,
    AVG(salary) OVER(PARTITION BY department) AS avg_salary
FROM employees;

SELECT emp_name,
	department , salary,
    SUM(salary) OVER(ORDER BY salary desc)
FROM employees;
-- A company wants to generate a salary report for all employees.

-- Q. Write an SQL query to display:
-- 1. Employee Name
-- 2. Department
-- 3. Salary
-- 4. Overall average salary of the company
-- 5. Average salary of the employee's department
-- 6. Total salary of the employee's department
SELECT emp_name,
	department , salary,
    AVG(salary) OVER() AS avg_salary_overall,
    AVG(salary) OVER(PARTITION BY department) AS department_salary,
    SUM(salary) OVER(PARTITION BY department) AS total_salary
FROM employees;

-- Q. A company wants to generate a salary report showing the cumulative salary total.
-- Write an SQL query to display:
-- 1. Employee Name
-- 2. Salary
-- 3. Running Total of Salary (from lowest salary to highest salary)
SELECT emp_name,
	salary, SUM(salary) OVER(ORDER BY salary) AS total_salary
FROM employees    # Running total c
ORDER BY salary;

-- Q. A company wants to calculate the running total of salaries separately for each department.
-- Write an SQL query to display:
-- 1. Employee Name
-- 2. Department
-- 3. Salary
-- 4. Department-wise Running Total of Salary
-- All employee records must remain visible.
SELECT emp_name,
	department, salary,
    SUM(salary) OVER(PARTITION BY department ORDER BY salary) AS running_total_sum
FROM employees
ORDER BY salary;

-- Q. A company wants to compare every employee's salary with the highest salary in their department.
-- Write an SQL query to display:
-- 1. Employee Name
-- 2. Department
-- 3. Salary
-- 4. Highest Salary in that Department
-- 5. Difference between the Highest Department Salary and Employee Salary
SELECT emp_name,
	department,
    salary, 
    MAX(salary) OVER(PARTITION BY department) AS heigest_salary,
    MAX(salary) OVER(PARTITION BY department) - salary AS salary_diff
FROM employees;

-- Q. A company wants to compare every employee's salary with their department's average salary.
-- Write an SQL query to display:
-- 1. Employee Name
-- 2. Department
-- 3. Employee Salary
-- 4. Average Salary of that Department
-- 5. Difference between Employee Salary and Department Average Salary
SELECT emp_name,
	department, salary,
    ROUND(AVG(salary) OVER(PARTITION BY department) , 2) AS avg_salary,
    salary - AVG(salary) OVER(PARTITION BY department) AS salary_diff
FROM employees;

-- Q. Write a SQL query to display:
-- 1. Employee Name
-- 2. Department
-- 3. Salary
-- 4. Department-wise Running Total
SELECT emp_name,
	department, salary,
    SUM(salary) OVER(PARTITION BY department
    ORDER BY salary
    ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS running_total
FROM employees
ORDER BY department, salary;

-- # FOLLOWING--  
SELECT emp_name ,
	department , salary,
    SUM(salary) OVER(ORDER BY salary
    ROWS BETWEEN CURRENT ROW AND 2 FOLLOWING) AS running_total
FROM employees;  -- Means - if current salary is 1st then add 2nd and 3rd in it 

-- PRECEDING
SELECT emp_name ,
	department , salary,
    SUM(salary) OVER(ORDER BY salary
    ROWS BETWEEN 2 PRECEDING AND CURRENT ROW) AS running_total
FROM employees;  -- Means - If current salary is 4th then add previous salary 3rd and 2nd in it

-- UNBOUNDED FOLLOWING - IF START SELECT START SALARY THEN THE ADD START FROM END TOTAL.
SELECT emp_name ,
	department , salary,
    SUM(salary) OVER(ORDER BY salary
    ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING) AS running_total
FROM employees; 

-- Write a SQL query to display:
-- 1. Employee Name
-- 2. Salary
-- 3. Moving Salary Total
-- Conditions:
-- - Include 1 previous employee, current employee and 1 next employee.
-- - Process employees in ascending order of salary.
-- - If salaries are equal, use emp_id to decide the order.
-- - Display the final result in ascending order of salary.
SELECT EMP_NAME,
	DEPARTMENT , SALARY,
    SUM(SALARY) OVER(ORDER BY salary , emp_id
    ROWS BETWEEN 1 PRECEDING AND 1 FOLLOWING) AS moving_salary_total
FROM EMPLOYEES
ORDER BY SALARY ,EMP_ID;