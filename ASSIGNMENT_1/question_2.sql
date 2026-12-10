create database Company2;

create table employees2(
Employee_Id int,
Employee_Name VARCHAR(50),
age int,
department VARCHAR(30),
salary decimal(10,2));


insert into  employees2 values(1,"karthik",21,"ECE",4.5);

alter table employees2 add Email varchar(100);

alter table employees2 add Joining_Date date;

alter table employees2 modify column Employee_Name VARCHAR(100);

alter table employees2 rename column Department to Department_Name;

desc employees2;

select * from employees2;

