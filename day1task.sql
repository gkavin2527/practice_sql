CREATE DATABASE OrderDB;

USE OrderDB;

CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    Name VARCHAR(50),
    Product VARCHAR(50),
    Price DECIMAL(10, 2),
    Quantity INT,
    Category VARCHAR(20),
    Email VARCHAR(100),
    AddressLine1 VARCHAR(50),
    AddressLine2 VARCHAR(50),
    City VARCHAR(50)
);

INSERT into Customers (CustomerID, Name, Product, Price, Quantity, Category, Email, AddressLine1, AddressLine2, City) values
(1,'harini','Laptop',999.99,1,'Electronics','harini@gmail.com','N0:3,kavery Street','Angaleshwari Nagar','Salem'),
(2,'Priya','Smartphone',499.99,2,'Electronics','priya@gmail.com','123,Main Street','Gandhi Nagar','Chennai'),
(3,'Arun','Headphones',199.99,1,'Electronics','arun@gmail.com','456,Second Street','Kochadai','Coimbatore'),
(4,'Divya','A Song of Ice and Fire',29.99,3,'Books','divya@gmail.com','789,Third Street','Anna Nagar','Trichy'),
(5,'Rahul','Clothing',49.99,4,'Clothing','rahul@gmail.com','101,Fourth Street','Pallavaram','Chennai'),
(6,'Sneha','Bed Cot',79.99,2,'Home Decor','sneha@gmail.com','102,Fifth Street','T Nagar','Chennai'),
(7,'Vijay','Racket',149.99,1,'Sports','vijay@gmail.com','103,Sixth Street','Anvinashi','Coimbatore'),
(8,'Anu','Hot Wheels',19.99,5,'Toys','anu@gmail.com','104,Seventh Street','Guindy','Trichy'),
(9,'Ramesh','Lamp',9.99,10,'Home Decor','ramesh@gmail.com','105,Eighth Street','Sholinganallur','Madurai'),
(10,'Keerthi','The Boys Comics',499.99,1,'Books','keerthi@gmail.com','106,Ninth Street','Korattur','Theni')
(11,'Kavin','Laptop',999.99,1,'Electronics','gkavin446@gmail.com','N0:3,Vaigai Street','Angaleshwari Nagar','Madurai');

--1. Display all records--

Select * from Customers;

--2. Calculate sales for each order--

alter table Customers add Sales DECIMAL(10, 2) AS (Price * Quantity) Stored;


--3. Find total revenue--

Select Sum(Sales) As TotalSales from Customers;


--4. Find revenue by category--

Select Category, Sum(Sales) As TotalSales from Customers Group By Category;

--5. Find the top customer by revenue--

select * from customers Where Sales = (select max(Sales) from customers);

--6. Find products sold more than once--

select product, count(*) as TotalOrders from  customers group by product having count(*) > 1;


