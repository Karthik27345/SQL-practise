create database CompanyDB;
use CompanyDB;
create table employees_1(
Employee_Id int,
Employee_Name VARCHAR(50),
age int,
department VARCHAR(30),
salary decimal(10,2));
insert into  employees_1 values(1,"vijay",23,"HR",6.5),
(2,"ajay",25,"IT",5.5),
(3,"karthik",32,"Finance",6.0),
(4,"Rahul",35,"HR",4.5),
(5,"Vishal",45,"Sales",3.5);

SELECT * FROM employees_1;