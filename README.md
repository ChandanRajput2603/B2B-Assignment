# 📚 MySQL JOINs Practice Assignment

A hands-on MySQL assignment focused on understanding and implementing SQL JOIN operations using a Customer Order Management Database.

This project demonstrates how to retrieve and combine data from multiple tables using **INNER JOIN, LEFT JOIN, RIGHT JOIN, and multiple-table JOINs**.

## 🎯 Project Objective

The main objective of this assignment is to practice SQL JOIN operations and understand how relational tables are connected using Primary Keys and Foreign Keys.

## 🛠️ Technologies Used

- MySQL
- MySQL Workbench
- SQL

## 🗄️ Database Information

**Database Name:** `Customer`

### Database Tables

| Table Name | Description | Records |
|---|---|---:|
| customers | Stores customer details | 10 |
| products | Stores product details | 8 |
| orders | Stores customer orders | 15 |
| employees | Stores employee details | 6 |

## 📊 Database Schema

### 1. Customers Table

| Column | Data Type | Key |
|---|---|---|
| customer_id | INT | Primary Key |
| customer_name | VARCHAR(50) | |
| city | VARCHAR(50) | |
| email | VARCHAR(100) | |

### 2. Products Table

| Column | Data Type | Key |
|---|---|---|
| product_id | INT | Primary Key |
| product_name | VARCHAR(50) | |
| category | VARCHAR(50) | |
| price | DECIMAL(10,2) | |

### 3. Orders Table

| Column | Data Type | Key |
|---|---|---|
| order_id | INT | Primary Key |
| customer_id | INT | Foreign Key |
| product_id | INT | Foreign Key |
| order_date | DATE | |
| quantity | INT | |

### 4. Employees Table

| Column | Data Type | Key |
|---|---|---|
| emp_id | INT | Primary Key |
| emp_name | VARCHAR(50) | |
| emp_age | INT | |

## 🔗 Table Relationships

- `customers.customer_id` → `orders.customer_id`
- `products.product_id` → `orders.product_id`

The Orders table connects customers and products.

## 📚 Assignment Questions — 15 JOIN Queries

### Part 1: INNER JOIN

1. Display customer names along with their order IDs.
2. Display customer name, city, order ID and order date.
3. Display product names along with their order IDs.
4. Display customer name, product name, quantity and product price.
5. Display customer name, order ID, product name, category and order date by joining all three tables.

### Part 2: LEFT JOIN

6. Display all customers along with their order IDs, including customers without orders.
7. Display all customers with their names, cities and order dates.
8. Display all products along with their order IDs, including products never ordered.
9. Display all customers and their total order quantities.
10. Display all customers with order IDs and product names, including customers without orders.

### Part 3: RIGHT JOIN

11. Display all orders along with customer names using RIGHT JOIN.
12. Display all products along with their order IDs, including products never ordered.
13. Display all products with categories, prices and order quantities.
14. Display all orders along with product names and prices using RIGHT JOIN.
15. Display all products along with customer names and order IDs, including products never ordered.

## ▶️ How to Run This Project

**Step 1:** Install MySQL Server and MySQL Workbench.

**Step 2:** Open MySQL Workbench and connect to your MySQL server.

**Step 3:** Open the SQL script file.

**Step 4:** Execute the database creation command.

```sql
CREATE DATABASE Customer;
USE Customer;
```

**Step 5:** Create all four tables.

**Step 6:** Insert the provided dataset into the respective tables.

**Step 7:** Verify the records.

```sql
SELECT * FROM customers;
SELECT * FROM products;
SELECT * FROM orders;
SELECT * FROM employees;
```

**Step 8:** Execute all 15 JOIN queries individually.

## 📌 Important Concepts Practiced

- Database Creation
- Table Creation
- Primary Key and Foreign Key
- INSERT and SELECT statements
- INNER JOIN
- LEFT JOIN
- RIGHT JOIN
- Multiple Table JOIN
- Aggregate Functions
- SUM()
- GROUP BY
- COALESCE()
- NULL Value Handling
- Table Aliases

## 📂 Project Structure

```text
MySQL-JOINs-Assignment/
│
├── README.md
│
└── MySQL_Joins_Assignment.sql
```

## 💡 Learning Outcomes

After completing this assignment, I gained practical experience in:

- Understanding relationships between relational database tables.
- Combining records from multiple tables.
- Identifying matching and non-matching records.
- Handling NULL values using LEFT JOIN and RIGHT JOIN.
- Calculating customer-wise order quantities.
- Writing SQL queries for real-world database scenarios.

## 👨‍💻 Author

**Chandan Rajput**

GitHub: [ChandanRajput2603](https://github.com/ChandanRajput2603)

**Project:** MySQL JOINs Practice Assignment

**Database:** MySQL

---

⭐ If you find this project useful, feel free to explore and learn from it.

*This project was created for SQL learning and hands-on database practice.*
