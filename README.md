# Café Management Database

## Project Overview
The Café Management Database is a SQL-based project designed to manage the basic operations of a café. It stores and organizes customer information, menu items, and order details using a relational database.

## Project Objectives
- Store and manage customer information.
- Maintain café menu items and prices.
- Record customer orders.
- Connect related information using primary and foreign keys.
- Perform database operations using SQL queries.

## Database Structure
The database consists of four main tables:

| Table | Description |
|---|---|
| `customers` | Stores customer information. |
| `menu_items` | Stores menu items, categories, and prices. |
| `orders` | Stores customer order information. |
| `order_details` | Stores the items and quantities included in each order. |

## Relationships
- One customer can place multiple orders.
- One order can contain multiple order details.
- One menu item can appear in multiple order details.

## SQL Concepts Used
- Database and table creation (`CREATE`)
- Data insertion (`INSERT`)
- Data retrieval (`SELECT`)
- Data modification (`UPDATE`)
- Data deletion (`DELETE`)
- Primary and foreign keys
- Joins (`INNER JOIN`, `LEFT JOIN`, `RIGHT JOIN`)
- Aggregate functions (`SUM`, `COUNT`, `AVG`)
- Database normalization (1NF, 2NF, and 3NF)

## Technologies Used
- SQL
- Relational Database Management System (specify your DBMS, e.g. MySQL)
- GitHub

## Project Files
- `cafe_management.sql` – SQL script containing the database implementation.
- `ER_Diagram.png` – Entity Relationship Diagram.
- `README.md` – Project documentation.

## Learning Outcomes
This project helped develop practical knowledge of relational database design, SQL commands, table relationships, data management, and database normalization.

## Author
Created as part of the Databases and Big Data university coursework.
