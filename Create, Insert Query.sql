#B2B Sales & Market Intelligence SQL Project
#creating database
create database NT_records;
use NT_records;
#Tables: Clients, Leads, Products, Sales, Competitors
create table Clients(
    client_id int primary key,
    client_name varchar(50),
    industry varchar(50),
    city varchar(50)
);
create table Leads(
    lead_id int primary key,
    source varchar(50),
    status varchar(50),
    created_date date 
);
create table Products(
    product_id int primary key,
    product_name varchar(50),
    category varchar(50),
    price decimal(10,2)
);
create table Sales(
    sale_id int primary key,
    client_id int,
    product_id int,
    revenue decimal (10,2),
    sale_date date
);
create table Competitors(
    competitor_id int primary key,
    product_name varchar(50),
    competitor_price decimal(10,2)
);
#inserting values in tables
INSERT INTO Clients VALUES
(1,'ABC Industries','Steel','Mumbai'),
(2,'XYZ Corp','Machinery','Pune'),
(3,'Global Metals','Steel','Delhi'),
(4,'Prime Tools','Manufacturing','Bangalore'),
(5,'Apex Pvt Ltd','Construction','Chennai'),
(6,'Nova Engineering','Machinery','Hyderabad'),
(7,'Delta Corp','Steel','Mumbai'),
(8,'Om Enterprises','Trading','Surat'),
(9,'Titan Industries','Manufacturing','Pune'),
(10,'Skyline Ltd','Construction','Delhi'),
(11,'Vertex Solutions','Machinery','Mumbai'),
(12,'Sigma Corp','Steel','Kolkata'),
(13,'Zenith Pvt Ltd','Construction','Pune'),
(14,'Orbit Ltd','Manufacturing','Chennai'),
(15,'Matrix Corp','Steel','Hyderabad'),
(16,'NextGen Ltd','Machinery','Bangalore'),
(17,'Fusion Pvt Ltd','Trading','Mumbai'),
(18,'Elite Corp','Construction','Delhi'),
(19,'Vision Ltd','Manufacturing','Pune'),
(20,'Core Industries','Steel','Chennai');
INSERT INTO Leads VALUES
(1,'LinkedIn','Converted','2024-01-01'),
(2,'Website','Lost','2024-01-02'),
(3,'Referral','Converted','2024-01-03'),
(4,'Email','Pending','2024-01-04'),
(5,'LinkedIn','Converted','2024-01-05'),
(6,'Website','Lost','2024-01-06'),
(7,'Referral','Converted','2024-01-07'),
(8,'Email','Pending','2024-01-08'),
(9,'LinkedIn','Converted','2024-01-09'),
(10,'Website','Lost','2024-01-10'),
(11,'Referral','Converted','2024-01-11'),
(12,'Email','Pending','2024-01-12'),
(13,'LinkedIn','Converted','2024-01-13'),
(14,'Website','Lost','2024-01-14'),
(15,'Referral','Converted','2024-01-15'),
(16,'Email','Pending','2024-01-16'),
(17,'LinkedIn','Converted','2024-01-17'),
(18,'Website','Lost','2024-01-18'),
(19,'Referral','Converted','2024-01-19'),
(20,'Email','Pending','2024-01-20');
INSERT INTO Products VALUES
(101,'Steel Pipe','Industrial',5000),
(102,'Valve','Machinery',2000),
(103,'Bearing','Machinery',1500),
(104,'Bolt','Hardware',200),
(105,'Nut','Hardware',150),
(106,'Sheet Metal','Industrial',3000),
(107,'Gear','Machinery',2500),
(108,'Rod','Industrial',1800),
(109,'Clamp','Hardware',500),
(110,'Wire','Industrial',800);
INSERT INTO Sales VALUES
(1,1,101,10000,'2024-01-10'),
(2,2,102,8000,'2024-01-12'),
(3,3,103,6000,'2024-01-15'),
(4,4,104,2000,'2024-01-18'),
(5,5,105,1500,'2024-01-20'),
(6,6,106,9000,'2024-01-22'),
(7,7,107,7000,'2024-01-25'),
(8,8,108,5000,'2024-01-28'),
(9,9,109,3000,'2024-02-01'),
(10,10,110,4000,'2024-02-03'),
(11,11,101,12000,'2024-02-05'),
(12,12,102,8500,'2024-02-07'),
(13,13,103,6500,'2024-02-10'),
(14,14,104,2500,'2024-02-12'),
(15,15,105,1800,'2024-02-15'),
(16,16,106,9500,'2024-02-18'),
(17,17,107,7200,'2024-02-20'),
(18,18,108,5200,'2024-02-22'),
(19,19,109,3200,'2024-02-25'),
(20,20,110,4200,'2024-02-28'),
(21,1,102,9000,'2024-03-01'),
(22,2,103,7000,'2024-03-03'),
(23,3,104,2200,'2024-03-05'),
(24,4,105,1700,'2024-03-07'),
(25,5,106,10000,'2024-03-10'),
(26,6,107,7500,'2024-03-12'),
(27,7,108,5500,'2024-03-15'),
(28,8,109,3500,'2024-03-18'),
(29,9,110,4500,'2024-03-20'),
(30,10,101,11000,'2024-03-22'),
(31,11,102,8800,'2024-03-25'),
(32,12,103,6800,'2024-03-27'),
(33,13,104,2600,'2024-03-29'),
(34,14,105,1900,'2024-04-01'),
(35,15,106,9800,'2024-04-03'),
(36,16,107,7800,'2024-04-05'),
(37,17,108,5800,'2024-04-07'),
(38,18,109,3600,'2024-04-09'),
(39,19,110,4600,'2024-04-11'),
(40,20,101,13000,'2024-04-13');
INSERT INTO Competitors VALUES
(1,'Steel Pipe',5200),
(2,'Valve',1800),
(3,'Bearing',1400),
(4,'Bolt',220),
(5,'Nut',130),
(6,'Sheet Metal',3100),
(7,'Gear',2400),
(8,'Rod',1700),
(9,'Clamp',480),
(10,'Wire',750);

