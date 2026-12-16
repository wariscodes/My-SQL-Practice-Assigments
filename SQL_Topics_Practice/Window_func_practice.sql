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
FROM employees
ORDER BY salary;