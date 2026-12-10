CREATE DATABASE company;
USE company;
CREATE TABLE employees(
emp_id INT PRIMARY KEY AUTO_INCREMENT,
emp_name VARCHAR(50)NOT NULL ,
department VARCHAR(30) NOT NULL,
salary DECIMAL(10,2) CHECK (salary > 0),
joining_date DATE,
city VARCHAR(30) DEFAULT 'Chennai') ;

INSERT employees(emp_name,department,salary,joining_date,city) VALUES
('Arun','IT',60000,'2022-05-10','Banglore'),
('Ravi','HR',42000,'2023-08-15',DEFAULT),
('Priya','IT',75000,'2024-01-10','Mumbai'),
('Kumar','HR',40000,'2024-03-20',DEFAULT),
('Divya','Finance',55000,'2022-11-05','Banglore'),
('Suresh','IT',65000,'2025-02-12','Hyderabad'),
('Vignesh','Sales',38000,'2022-09-14','Mumbai'),
('Nisha','HR',35000,'2022-09-15',DEFAULT);

SELECT UPPER(emp_name) AS result from employees;
SELECT YEAR(joining_date) as result from employees;
SELECT emp_name FROM employees WHERE YEAR(joining_date)>'2023';
SELECT department ,SUM(salary) as Total_Salary FROM employees GROUP BY department;
SELECT department ,AVG(salary) as Average_Salary FROM employees GROUP BY department HAVING Average_Salary > 40000
SELECT department ,SUM(salary) as Total_Salary from employees GROUP BY department ORDER BY Total_Salary DESC LIMIT 1;




