CREATE DATABASE CollegeDB;

USE CollegeDB;

CREATE TABLE Departments (
    dept_id INT,
    dept_name VARCHAR(50),
    hod_name VARCHAR(50),
    location VARCHAR(50)
);

CREATE TABLE Students (
    student_id INT,
    student_name VARCHAR(50),
    age INT,
    gender VARCHAR(10),
    city VARCHAR(50),
    dept_id INT,
    marks INT,
    admission_date DATE
);


INSERT INTO Departments VALUES
(101, 'Computer Science', 'Arun Kumar', 'Block A'),
(102, 'Information Technology', 'Priya', 'Block B'),
(103, 'Electronics', 'Karthik', 'Block C'),
(104, 'Mechanical', 'Ramesh', 'Block D'),
(105, 'Commerce', 'Divya', 'Block E');

INSERT INTO Students VALUES
(1, 'Arun', 21, 'Male', 'Chennai', 101, 92, '2025-06-10'),
(2, 'Priya', 22, 'Female', 'Bangalore', 102, 85, '2025-06-12'),
(3, 'Kavin', 20, 'Male', 'Chennai', 101, 76, '2025-06-15'),
(4, 'Divya', 21, 'Female', 'Madurai', 103, 89, '2025-06-18'),
(5, 'Rahul', 23, 'Male', 'Coimbatore', 104, 65, '2025-06-20'),
(6, 'Sneha', 20, 'Female', 'Chennai', 102, 95, '2025-06-22'),
(7, 'Vijay', 22, 'Male', 'Salem', 105, 55, '2025-06-25'),
(8, 'Meena', 21, 'Female', 'Bangalore', 103, 82, '2025-06-28'),
(9, 'Ajay', 23, 'Male', 'Madurai', 101, 45, '2025-07-01'),
(10, 'Nisha', 20, 'Female', 'Chennai', 105, 88, '2025-07-05');

SELECT * FROM Departments;

SELECT * FROM Students;

SELECT student_name,city,marks FROM students;

SELECT DISTINCT(city) AS Unique_cities FROM students;

SELECT student_name,marks FROM students WHERE marks>80;

SELECT student_name,marks FROM students WHERE marks BETWEEN 60 AND 90;

SELECT student_name FROM students WHERE city = 'Chennai' OR 'Bangalore';

SELECT student_name FROM students WHERE student_name LIKE "A%";

SELECT student_name FROM students WHERE student_name LIKE "%i%";

SELECT * FROM students ORDER BY marks DESC;

SELECT COUNT(student_id) AS Total_Students FROM students;

SELECT AVG(marks) AS Average_mark , MAX(marks) AS Maximum_mark ,MIN(marks) AS Minimum_mark FROM students;

SELECT city,COUNT(*) AS Total_students FROM students GROUP BY city;


SELECT UPPER(student_name) AS Upper FROM students;

SELECT students.student_name,departments.dept_name FROM students INNER JOIN departments ON students.dept_id = departments.dept_id;

SELECT departments.dept_name,students.student_name 
FROM departments LEFT JOIN students
 ON students.dept_id = departments.dept_id;

SELECT departments.dept_name , COUNT(students.student_id) AS Total_students
 FROM students INNER JOIN departments 
 ON students.dept_id = departments.dept_id GROUP BY departments.dept_name
 HAVING Total_students>1;


SELECT student_name AS Student_Name , marks AS Total_Marks FROM students;



