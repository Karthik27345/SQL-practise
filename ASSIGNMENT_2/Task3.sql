CREATE DATABASE hospital;
USE hospital;
CREATE TABLE patients(
patient_id INT PRIMARY KEY ,
patient_name VARCHAR(50) NOT NULL,
gender VARCHAR(10),
disease VARCHAR(50),
doctor_name VARCHAR(50) NOT NULL,
treatment_cost DECIMAL(10,2),
admission_date DATE);
INSERT INTO patients
(patient_id, patient_name, gender, disease, doctor_name, treatment_cost, admission_date)
VALUES
(1, 'Arun', 'Male', 'Diabetes', 'Dr. Kumar', 15000, '2025-01-15'),
(2, 'Priya', 'Female', 'Heart Disease', 'Dr. Ravi', 45000, '2025-02-20'),
(3, 'Karthik', 'Male', 'Fever', 'Dr. Kumar', 3000, '2025-03-10'),
(4, 'Divya', 'Female', 'Diabetes', 'Dr. Meena', 18000, '2025-04-05'),
(5, 'Rahul', 'Male', 'Asthma', 'Dr. Ravi', 12000, '2024-11-12'),
(6, 'Sneha', 'Female', 'Heart Disease', 'Dr. Ravi', 55000, '2025-06-18'),
(7, 'Vijay', 'Male', 'Fever', 'Dr. Kumar', 2500, '2025-07-22'),
(8, 'Anitha', 'Female', 'Asthma', 'Dr. Meena', 10000, '2024-12-08'),
(9, 'Suresh', 'Male', 'Diabetes', 'Dr. Kumar', 20000, '2025-09-14'),
(10, 'Meena', 'Female', 'Fever', 'Dr. Meena', 3500, '2025-10-25'),
(11, 'Ramesh', 'Male', 'Heart Disease', 'Dr. Ravi', 48000, '2025-11-03'),
(12, 'Nisha', 'Female', 'Asthma', 'Dr. Meena', 14000, '2026-01-11');

SELECT * FROM patients;
SELECT UPPER(patient_name) AS result FROM patients;
SELECT admission_date,MONTH(admission_date) AS Admission_Month , YEAR(admission_date) AS Admission_Year FROM patients;
SELECT * FROM patients WHERE YEAR(admission_date)=2025;
SELECT disease , SUM(treatment_cost) AS Total_cost FROM patients GROUP BY disease;
SELECT doctor_name ,AVG(treatment_cost) AS Average_Cost FROM patients GROUP BY doctor_name;
SELECT doctor_name ,COUNT(*) AS Patient_Count  FROM patients GROUP BY doctor_name HAVING (Patient_Count>2);
SELECT MAX(treatment_cost) AS Highest_Cost ,MIN(treatment_cost) AS Lowest_Cost  FROM patients;


