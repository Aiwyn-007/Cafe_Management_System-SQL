create schema gisma ;
use gisma ;

CREATE TABLE Customers (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone_number VARCHAR(20),
    registration_date DATE,
    country VARCHAR(50)
);

INSERT INTO Customers (first_name, last_name, email, phone_number, registration_date, country) 
VALUES ('Shaq', 'Smith', 'shaqsmith@gmail.com', '9876512340', '2024-01-15', 'USA');

INSERT INTO Customers (first_name, last_name, email, phone_number, registration_date, country)
VALUES ('Maria', 'Paul', 'mariapaul@gmail.com', '1234567891', '2025-01-20', 'Germany');

INSERT INTO Customers (first_name, last_name, email, phone_number, registration_date, country)
VALUES ('Sana', 'Hussain', 'sanahusain@gmail.com', '1234987890', '2020-08-19', 'India');

select * from customers 

INSERT INTO Customers (first_name, last_name, email, phone_number, registration_date, country)
VALUES ('Sam', 'John', 'samjohn@gmail.com', '6789054321', '2020-04-20', 'Australia');

INSERT INTO Customers (first_name, last_name, email, phone_number, registration_date, country)
VALUES ('Mia', 'Drake', 'miadrake@gmail.com', '6767042001', '2024-01-15', 'Poland');

select * from customers

CREATE TABLE Employees (
    employee_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    job_role VARCHAR(20),
    hire_date DATE,
    salary decimal(10,2) 

select * from EMPLOYEES 

drop table employees

select * from customers

CREATE TABLE Orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    order_date DATE NOT NULL,
    total_amount DECIMAL(10, 2),
    o_status VARCHAR(20) DEFAULT 'Pending',
     customer_id INT,
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
    );

INSERT INTO Orders (order_id,customer_id, order_date, total_amount, o_status)
VALUES (109,1, '2025-10-01', 30.00, 'Completed');

INSERT INTO Orders (order_id,customer_id, order_date, total_amount, o_status)
VALUES (122,2, '2025-01-20', 25.00, 'Completed');

select * from customers

INSERT INTO Orders (order_id,customer_id, order_date, total_amount, o_status)
VALUES (144,3, '2024-01-20', 50.00, 'Completed');

INSERT INTO Orders (order_id,customer_id, order_date, total_amount, o_status)
VALUES (156,4, '2025-01-20', 59.00, 'Completed');

INSERT INTO Orders (order_id,customer_id, order_date, total_amount, o_status)
VALUES (129,5, '2025-01-01', 45.00, 'Completed');

select * from orders

drop table orders

select * form orders

CREATE TABLE Orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    order_date DATE NOT NULL,
    total_amount DECIMAL(10, 2),
    o_status VARCHAR(20) DEFAULT 'Pending',
     customer_id INT,
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
    );

INSERT INTO Orders (order_id,customer_id, order_date, total_amount, o_status)
VALUES (109,1, '2025-10-01', 30.00, 'Completed');

INSERT INTO Orders (order_id,customer_id, order_date, total_amount, o_status)
VALUES (122,2, '2025-01-20', 25.00, 'Completed');

INSERT INTO Orders (order_id,customer_id, order_date, total_amount, o_status)
VALUES (144,3, '2024-01-20', 50.00, 'Completed');

INSERT INTO Orders (order_id,customer_id, order_date, total_amount, o_status)
VALUES (156,4, '2025-01-20', 59.00, 'Completed');

INSERT INTO Orders (order_id,customer_id, order_date, total_amount, o_status)
VALUES (129,5, '2025-01-01', 45.00, 'Completed');

select * from orders

create table menu_items (
item_id INT AUTO_INCREMENT PRIMARY key,
item_name varchar(30),
category varchar(30),
price decimal(10,2)
);

iNSERT INTO menu_items (item_id,item_name, category, price)
VALUES (1,'Croissant','Bread',2.50);

iNSERT INTO menu_items (item_id,item_name, category, price)
VALUES (2,'Cappucino','Coffee',4.50);

iNSERT INTO menu_items (item_id,item_name, category, price)
VALUES (3,'Bagel','Bread',6.50);

iNSERT INTO menu_items (item_id,item_name, category, price)
VALUES (4,'Americano','Coffee',3.50);

iNSERT INTO menu_items (item_id,item_name, category, price)
VALUES (5,'Matcha Cake','Dessert',5.50);

iNSERT INTO menu_items (item_id,item_name, category, price)
VALUES (6,'Green Tea','Tea',2.50);

select * from menu_items

drop table orders

CREATE TABLE Orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    order_date DATE NOT NULL,
    total_amount DECIMAL(10, 2),
    o_status VARCHAR(20) DEFAULT 'Pending',
     customer_id INT,
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
    );

drop table orders

CREATE TABLE Orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    order_date date ,
   o_status VARCHAR(20) DEFAULT 'Pending',
     customer_id INT,
     payment_method varchar(30),
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
    );

insert into orders(order_id, customer_id, order_date, o_status, payment_method)
values (101,1,'2026-01-02', 'Completed', 'Card')

insert into orders(order_id, customer_id, order_date, o_status, payment_method)
values (102,2,'2025-04-12', 'Cancelled', 'None')

insert into orders(order_id, customer_id, order_date, o_status, payment_method)
values (103,2,NOW(), 'Pending', 'Card')

select * from orders

insert into orders(order_id, customer_id, order_date, o_status, payment_method)
values (104,3,'2025-10-12', 'Completed', 'Cash')

insert into orders(order_id, customer_id, order_date, o_status, payment_method)
values (105,4,'2024-09-08', 'Completed', 'Cash')

insert into orders(order_id, customer_id, order_date, o_status, payment_method)
values (106,5,'2026-10-01', 'Completed', 'Card')

select * from orders

CREATE TABLE Order_Details (
    order_detail_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT,
    item_id INT,
    quantity INT NOT NULL,
    price_each DECIMAL(10, 2) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    FOREIGN KEY (item_id) REFERENCES menu_items(item_id)
    );

insert into order_details(order_detail_id , order_id ,item_id , quantity , price_each)
values (1,101,1,2,2.50);

insert into order_details(order_detail_id , order_id ,item_id , quantity , price_each)
values (2,102,3,3,6.50);

insert into order_details(order_detail_id , order_id ,item_id , quantity , price_each)
values (3,103,4,1,3.50);

insert into order_details(order_detail_id , order_id ,item_id , quantity , price_each)
values (4,104,6,1,2.50);

insert into order_details(order_detail_id , order_id ,item_id , quantity , price_each)
values (5,105,5,1,5.50);

insert into order_details(order_detail_id , order_id ,item_id , quantity , price_each)
values (6,106,4,2,3.50);

insert into order_details(order_detail_id , order_id ,item_id , quantity , price_each)
values (7,101,4,1,3.50);

insert into order_details(order_detail_id , order_id ,item_id , quantity , price_each)
values (8,103,5,1,5.50);

use gisma





















 





 