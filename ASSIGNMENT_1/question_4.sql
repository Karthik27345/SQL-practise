create database Product_company;
use Product_company;

create table Products(
Product_Id int,
Product_name varchar(50),
category varchar(30),
price decimal(10,2),
Stock_quantity int );
desc products;

insert into products values(1,"Laptop","Electronics",55000.00,10),(2,"Keyboards","Accessories",1200.00,30),(3,"Headphones","Acessories",1500.00,10),(4,"Chair","Furniture",3500.00,15),(5,"Mobile","Electronics",35000.00,20)
update products set price=500 where Product_Id =2;

update products set Stock_quantity=40 where Product_Id =3;

update products set Stock_quantity=5 where Product_Id =5;

delete from products where product_id =2;

select * from products;
