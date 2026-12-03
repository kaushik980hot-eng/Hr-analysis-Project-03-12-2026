CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    gender VARCHAR(10),
    department VARCHAR(50),
    job_role VARCHAR(50),
    salary INT,
    city VARCHAR(50),
    joining_date DATE,
    experience INT
);

--Insert sample dataset
INSERT INTO employees VALUES
(1, 'Rahul', 'Male', 'IT', 'Data Analyst', 45000, 'Delhi', '2023-01-10', 3),
(2, 'Priya', 'Female', 'HR', 'HR Executive', 35000, 'Mumbai', '2022-05-15', 4),
(3, 'Amit', 'Male', 'IT', 'SQL Developer', 60000, 'Delhi', '2021-08-20', 5),
(4, 'Neha', 'Female', 'Finance', 'Accountant', 55000, 'Pune', '2022-03-12', 4),
(5, 'Vikas', 'Male', 'Sales', 'Sales Executive', 40000, 'Delhi', '2024-06-01', 2),
(6, 'Anjali', 'Female', 'HR', 'HR Manager', 50000, 'Mumbai', '2023-07-15', 3),
(7, 'Karan', 'Male', 'Finance', 'Finance Manager', 70000, 'Pune', '2020-02-10', 6),
(8, 'Pooja', 'Female', 'IT', 'Power BI Analyst', 65000, 'Delhi', '2021-11-25', 5),
(9, 'Rohit', 'Male', 'Sales', 'Sales Manager', 75000, 'Mumbai', '2019-04-18', 7),
(10, 'Simran', 'Female', 'IT', 'Developer', 55000, 'Pune', '2022-09-10', 4),
(11, 'Mohit', 'Male', 'HR', 'Recruiter', 30000, 'Delhi', '2024-01-05', 2),
(12, 'Kavita', 'Female', 'Finance', 'Accountant', 48000, 'Mumbai', '2023-02-20', 3),
(13, 'Arjun', 'Male', 'IT', 'Data Analyst', 80000, 'Delhi', '2019-07-12', 7),
(14, 'Riya', 'Female', 'Sales', 'Sales Executive', 42000, 'Pune', '2024-03-15', 2),
(15, 'Sahil', 'Male', 'IT', 'SQL Developer', 90000, 'Mumbai', '2018-06-10', 8);

Select * from employees;

--Display all employees
Select * from employees;

--Find total number of employees.
SELECT COUNT(*) AS total_employees
FROM employees;

--Find employees working in IT department.
SELECT *
FROM employees
WHERE department = 'IT';

--Find employees earning more than ₹50,000.
SELECT emp_name, salary
FROM employees
WHERE salary > 50000;

--Display employees in descending salary order.
SELECT emp_name, salary
FROM employees
ORDER BY salary DESC;

--Level 2 – Intermediate Analysis
--Find department-wise employee count.
SELECT department,
       COUNT(*) AS total_employees
FROM employees
GROUP BY department;

--Calculate average salary department-wise.
SELECT department,
       ROUND(AVG(salary), 2) AS avg_salary
FROM employees
GROUP BY department;

--Find highest salary in the company.
SELECT MAX(salary) AS highest_salary
FROM employees;

--Find second-highest salary.
SELECT MAX(salary) AS second_highest_salary
FROM employees
WHERE salary < (
    SELECT MAX(salary)
    FROM employees
);

--Find department-wise total salary expenses.
SELECT department,
       SUM(salary) AS total_salary
FROM employees
GROUP BY department
ORDER BY total_salary DESC;

--Find gender-wise employee count.
SELECT gender,
       COUNT(*) AS total_employees
FROM employees
GROUP BY gender;

--Find employees who joined after 2022.
SELECT emp_name, joining_date
FROM employees
WHERE joining_date >= '2023-01-01';

--Find the top 5 highest-paid employees.
SELECT emp_name, department, salary
FROM employees
ORDER BY salary DESC
LIMIT 5;

--Find the highest-paid employee in each department.
SELECT emp_name, department, salary
FROM (
    SELECT *,
           DENSE_RANK() OVER (
               PARTITION BY department
               ORDER BY salary DESC
           ) AS salary_rank
    FROM employees
) AS ranked
WHERE salary_rank = 1;

--Find employees earning more than their department's average salary.
SELECT emp_name, department, salary
FROM employees e
WHERE salary > (
    SELECT AVG(salary)
    FROM employees
    WHERE department = e.department
);

--Rank employees based on salary.
SELECT emp_name,
       department,
       salary,
       DENSE_RANK() OVER (
           ORDER BY salary DESC
       ) AS salary_rank
FROM employees;

--Find department-wise employees with salary above ₹40,000.
SELECT department,
       COUNT(*) AS employee_count
FROM employees
WHERE salary > 40000
GROUP BY department;

--Find city-wise employee count.
SELECT city,
       COUNT(*) AS total_employees
FROM employees
GROUP BY city
ORDER BY total_employees DESC;