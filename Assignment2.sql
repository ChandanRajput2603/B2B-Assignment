
-- ==========================================
-- ecommerce database practical assignment
-- date and time functions
-- ==========================================

-- create database

create database EcommerceDB;
use EcommerceDB;


-- ==========================================
-- 1. create tables
-- ==========================================

-- create customers table

create table Customers (
    customer_id int primary key,
    customer_name varchar(50),
    city varchar(50),
    email varchar(100),
    registration_date date
);


-- create products table

create table Products (
    product_id int primary key,
    product_name varchar(100),
    category varchar(50),
    price decimal(10,2),
    stock int
);


-- create orders table

create table Orders (
    order_id int primary key,
    customer_id int,
    order_date date,
    delivery_date date,
    order_amount decimal(10,2) default 0,
    order_status varchar(30),
    foreign key(customer_id) references Customers(customer_id)
);


-- create order_items table

create table Order_Items (
    item_id int primary key,
    order_id int,
    product_id int,
    quantity int,
    unit_price decimal(10,2),
    foreign key(order_id) references Orders(order_id),
    foreign key(product_id) references Products(product_id)
);


-- ==========================================
-- 2. insert customer records
-- ==========================================

insert into Customers values
(1,'Aditya Joshi','Pune','aditya@gmail.com','2023-11-15'),
(2,'Varun Shah','Mumbai','varun@gmail.com','2023-12-20'),
(3,'Simran Kaur','Delhi','simran@gmail.com','2024-01-12'),
(4,'Nikhil More','Nashik','nikhil@gmail.com','2024-02-18'),
(5,'Aarav Deshmukh','Pune','aarav@gmail.com','2024-03-22'),
(6,'Kritika Rao','Bangalore','kritika@gmail.com','2024-04-10'),
(7,'Siddharth Jain','Jaipur','siddharth@gmail.com','2024-05-14'),
(8,'Diya Kulkarni','Mumbai','diya@gmail.com','2024-06-19'),
(9,'Yash Thakur','Indore','yash@gmail.com','2024-07-25'),
(10,'Mansi Gupta','Delhi','mansi@gmail.com','2024-08-30'),
(11,'Rohan Pawar','Pune','rohan@gmail.com','2024-09-12'),
(12,'Ira Mehta','Surat','ira@gmail.com','2024-10-16'),
(13,'Kabir Sinha','Hyderabad','kabir@gmail.com','2025-01-05'),
(14,'Avni Iyer','Chennai','avni@gmail.com','2025-02-11'),
(15,'Dhruv Nair','Kochi','dhruv@gmail.com','2025-03-17'),
(16,'Myra Reddy','Hyderabad','myra@gmail.com','2025-04-21'),
(17,'Reyansh Bose','Kolkata','reyansh@gmail.com','2025-06-09'),
(18,'Sana Sheikh','Bhopal','sana@gmail.com','2025-08-13'),
(19,'Atharv Patil','Pune','atharv@gmail.com','2026-01-08'),
(20,'Anaya Verma','Lucknow','anaya@gmail.com','2026-03-14');


-- ==========================================
-- 3. insert product records
-- ==========================================

insert into Products values
(201,'Lenovo Laptop','Electronics',62000,18),
(202,'OnePlus Mobile','Electronics',32000,30),
(203,'Gaming Keyboard','Accessories',2200,45),
(204,'Gaming Mouse','Accessories',1200,55),
(205,'LG Monitor','Electronics',15000,22),
(206,'JBL Earbuds','Accessories',4500,35),
(207,'Samsung Tablet','Electronics',38000,14),
(208,'HD Webcam','Accessories',2800,28),
(209,'Fitness Band','Electronics',5500,40),
(210,'Portable Speaker','Electronics',4200,32),
(211,'Gaming Chair','Furniture',11000,16),
(212,'Computer Desk','Furniture',8500,20),
(213,'Casual Shoes','Fashion',3500,42),
(214,'Travel Bag','Fashion',2500,48),
(215,'LED Television','Electronics',48000,12);


-- ==========================================
-- 4. insert order records
-- ==========================================

insert into Orders values
(2001,1,'2024-01-15','2024-01-18',64200,'Delivered'),
(2002,2,'2024-02-12','2024-02-16',36500,'Delivered'),
(2003,3,'2024-03-20','2024-03-23',4600,'Delivered'),
(2004,4,'2024-04-08','2024-04-14',15000,'Delivered'),
(2005,5,'2024-05-17','2024-05-20',11000,'Delivered'),
(2006,6,'2024-06-11','2024-06-15',38000,'Delivered'),
(2007,7,'2024-07-22','2024-07-27',9600,'Delivered'),
(2008,8,'2024-08-19','2024-08-22',3500,'Delivered'),
(2009,9,'2024-10-13','2024-10-17',13400,'Delivered'),
(2010,10,'2024-12-05','2024-12-09',48000,'Delivered'),
(2011,11,'2025-01-19','2025-01-22',32000,'Delivered'),
(2012,12,'2025-02-24','2025-03-02',7300,'Delivered'),
(2013,13,'2025-03-15','2025-03-18',62000,'Delivered'),
(2014,14,'2025-04-12','2025-04-16',13500,'Delivered'),
(2015,15,'2025-05-23','2025-05-28',15000,'Delivered'),
(2016,16,'2025-06-14','2025-06-17',9700,'Delivered'),
(2017,17,'2025-07-09','2025-07-14',7000,'Delivered'),
(2018,18,'2025-09-18','2025-09-21',38000,'Delivered'),
(2019,19,'2025-10-25',NULL,4500,'Shipped'),
(2020,20,'2025-12-10',NULL,2200,'Cancelled'),
(2021,1,'2026-01-12','2026-01-16',62000,'Delivered'),
(2022,2,'2026-02-18','2026-02-25',48000,'Delivered'),
(2023,3,'2026-03-09','2026-03-12',5900,'Delivered'),
(2024,4,'2026-04-17','2026-04-21',15000,'Delivered'),
(2025,5,'2026-06-08','2026-06-13',38000,'Delivered'),
(2026,6,'2026-07-21','2026-07-24',11000,'Delivered'),
(2027,7,'2026-08-14',NULL,8500,'Pending'),
(2028,8,'2026-09-11','2026-09-15',32000,'Delivered'),
(2029,9,'2026-10-19',NULL,2500,'Shipped'),
(2030,10,'2026-11-07','2026-11-11',5500,'Delivered');


-- ==========================================
-- 5. insert order item records
-- ==========================================

insert into Order_Items values
(1,2001,201,1,62000),
(2,2001,203,1,2200),
(3,2002,202,1,32000),
(4,2002,206,1,4500),
(5,2003,204,2,1200),
(6,2003,208,1,2200),
(7,2004,205,1,15000),
(8,2005,209,2,5500),
(9,2006,207,1,38000),
(10,2007,210,2,4200),
(11,2007,204,1,1200),
(12,2008,213,1,3500),
(13,2009,211,1,11000),
(14,2009,204,2,1200),
(15,2010,215,1,48000),
(16,2011,202,1,32000),
(17,2012,206,1,4500),
(18,2012,208,1,2800),
(19,2013,201,1,62000),
(20,2014,212,1,8500),
(21,2014,214,2,2500),
(22,2015,205,1,15000),
(23,2016,209,1,5500),
(24,2016,210,1,4200),
(25,2017,213,2,3500),
(26,2018,207,1,38000),
(27,2019,206,1,4500),
(28,2020,203,1,2200),
(29,2021,201,1,62000),
(30,2022,215,1,48000),
(31,2023,204,2,1200),
(32,2023,208,1,3500),
(33,2024,205,1,15000),
(34,2025,207,1,38000),
(35,2026,211,1,11000),
(36,2027,212,1,8500),
(37,2028,202,1,32000),
(38,2029,214,1,2500),
(39,2030,209,1,5500);


-- ==========================================
-- 6. display table records
-- ==========================================

select * from Customers;

select * from Products;

select * from Orders;


select * from Order_Items;


-- ==========================================
-- assignment questions
-- date and time functions
-- ==========================================


-- 1. display today's date

select current_date();


-- 2. display the current date and time

select current_timestamp();


-- 3. display order id and order year

select order_id,
year(order_date) as order_year
from Orders;


-- 4. display order id and order month

select order_id,
month(order_date) as order_month
from Orders;


-- 5. display order id and order day

select order_id,
day(order_date) as order_day
from Orders;


-- 6. display all orders placed in 2025

select *
from Orders
where year(order_date) = 2025;


-- 7. display all orders placed in june

select *
from Orders
where month(order_date) = 6;


-- 8. display orders placed between january and june 2024

select *
from Orders
where order_date between '2024-01-01' and '2024-06-30';


-- 9. calculate delivery days for every order

select order_id,
datediff(delivery_date, order_date) as delivery_days
from Orders;


-- 10. find orders delivered within 5 days

select *
from Orders
where delivery_date is not null
and order_status = 'Delivered'
and datediff(delivery_date, order_date) between 0 and 5;


-- 11. add 15 days to every order date

select order_id,
order_date,
date_add(order_date, interval 15 day) as new_order_date
from Orders;


-- 12. subtract 10 days from every delivery date

select order_id,
delivery_date,
date_sub(delivery_date, interval 10 day) as new_delivery_date
from Orders;


-- 13. calculate the difference between order date and delivery date in days

select order_id,
datediff(delivery_date, order_date) as date_difference
from Orders;


-- 14. display order dates in dd-mm-yyyy format

select order_id,
date_format(order_date, '%d-%m-%Y') as formatted_date
from Orders;


-- 15. display order dates in month-year format

select order_id,
date_format(order_date, '%M-%Y') as month_year
from Orders;


-- 16. find the total number of orders placed in each month

select year(order_date) as order_year,
       monthname(min(order_date)) as order_month,
       count(*) as total_orders
from orders
group by year(order_date), month(order_date)
order by order_year, min(order_date);


-- 17. calculate total sales for every year

select year(order_date) as order_year,
sum(order_amount) as total_sales
from Orders
group by year(order_date)
order by order_year;


-- 18. find the month with the highest sales

select year(order_date) as order_year,
       monthname(min(order_date)) as order_month,
       sum(order_amount) as total_sales
from Orders
group by year(order_date), month(order_date)
order by total_sales desc
limit 1;


-- 19. find the average delivery time for every year

select year(order_date) as order_year,
avg(datediff(delivery_date, order_date)) as average_delivery_days
from Orders
where delivery_date is not null
group by year(order_date)
order by order_year;


-- 20. display customer names and order dates using join
-- calculate how many days they took to receive their orders

select c.customer_name,
o.order_date,
o.delivery_date,
datediff(o.delivery_date, o.order_date) as delivery_days
from Customers c
inner join Orders o
on c.customer_id = o.customer_id;
