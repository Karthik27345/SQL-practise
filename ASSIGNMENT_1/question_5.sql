create database TrainingDB;

create table Courses(
courses_id int,
courses_name varchar(50),
duration int,
course_fee decimal(10,2));

insert into courses values(1,'genai',30,10000.00),(2,'aids',30,10000.00),(3,'aiml',30,10000.00),(4,'cybersecurity',30,10000.00),(5,'developer',30,10000.00)
rename table courses to Courses_Details;

alter table Courses_Details add Trainer_Name varchar(50);

create table Old_courses(
courses_id int,
courses_name varchar(50),
duration int,
course_fee decimal(10,2));

truncate table old_courses;
drop table old_courses;
show tables;
desc courses_details;
select * from Courses_Details;