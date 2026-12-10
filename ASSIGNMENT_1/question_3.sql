create database college;
use college;
create table Students(Student_Id int,
Student_Name varchar(50),
course varchar(50),
marks int,
city varchar(30))
desc students;
insert into students values(1,"karthik","genai",80,"chennai"),(2,"vijay","DataScience",75,"pune"),(3,"arun","developer",85,"andhra"),(4,"Surya","CyberSecurity",70,"mumbai"),(5,"Ashwin","Machine Learning",65,"kerala")
update students SET course="python" WHERE Student_Id = "2";
update students set marks = 90 where Student_Id = "3";
update students set marks = 100 where Student_Id = "2";
update students set city = "Bangalore" where Student_Name = "vijay";
select * from students;

