
create database companydb;
use companydb;
create table employees(
Employee_ID int primary key,
Employee_Name varchar(50) not null,
Age int check(Age>=18),
Department varchar(30) default "Not Assigned",
salary int check(salary>0),
city varchar(50) not null,
joining_date date unique);

select * from employees;
desc employees;

insert into employees values(100,"karthik",19,"Developer","100000","chennai",'2026-03-27'),
(101,"surya",21,"Tester","200000","coimbatore",'2026-05-30'),
(102,"arun",24,"Devops","300000","Guindy",'2026-07-17'),
(103,"raj",35,"HR","250000","Alandur",'2026-05-24'),
(104,"radhima",30,"sales","50000","T_nagar",'2026-04-8'),
(105,"arya",45,"AI_engineer","400000","Banglore",'2026-02-16'),
(106,"sudhakar",32,"ML_engineer","900000","Hyderabad",'2025-06-28'),
(107,"raja",34,"Data_scientist","6000000","Noida",'2026-09-10'),
(108,"Vijay",37,"Data_engineering","8900000","Lucknow",'2024-03-27'),
(109,"Ajith",48,"Cyber_security","7000000","Manglore",'2023-05-29'),
(110,"karthikeyan",43,"Developer","500000","TamilNadu",'2025-09-28');


update employees set salary="800000" where Employee_id = 105;
delete from employees where Employee_id = 110;
select * from employees;
select * from employees where salary>30000;
select * from employees where department = "IT" and city="chennai";
select * from employees order by salary desc;
select count(department) from employees;


select max(salary) from employees;
select min(salary) from employees;
select avg(salary) from employees;


select department,salary from employees where salary>35000;
select department,salary from employees where salary>=2450000;