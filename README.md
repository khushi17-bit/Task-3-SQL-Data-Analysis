# Task 3: SQL for Data Analysis

## Project Overview

This project focuses on analyzing an E-commerce database using SQL. The objective is to extract, manipulate, and analyze structured data using SQL queries and understand how databases are used for data analysis.

The project uses an E-commerce dataset containing customer information, product details, and order records.

## Objective

To perform data analysis using SQL by applying queries, joins, aggregate functions, subqueries, views, and indexes.

## Tools & Technologies

- Database: SQLite
- Platform:MAITBOX Online SQL Editor
- Language: SQL
- Version Control: Git & GitHub

## Dataset Description

The project uses three tables:

| Table Name | Description |
|---|---|
| Customers | Contains customer details such as ID, name, city, and email. |
| Products | Contains product details such as ID, name, category, and price. |
| Orders | Contains order details such as order ID, customer ID, product ID, quantity, and order date. |

### Database Structure

1. Customers Table
- customer_id
- customer_name
- city
- email

2. Products Table
- product_id
- product_name
- category
- price

3. Orders Table
- order_id
- customer_id
- product_id
- quantity
- order_date

## SQL Concepts Implemented

The following SQL concepts were used in this project:

1. SELECT: Retrieve data from database tables.
2. WHERE: Filter records based on specific conditions.
3. ORDER BY: Sort records in ascending or descending order.
4. GROUP BY: Group records based on common values.
5. Aggregate Functions: Used COUNT(), SUM(), AVG(), and MAX().
6. JOINS: Implemented INNER JOIN, LEFT JOIN, and RIGHT JOIN.
7. Subqueries: Used nested queries to retrieve specific information.
8. views: Created an E-commerce sales view for simplified analysis.
9. Indexes:Created indexes to improve data retrieval efficiency.
10. HAVING: Filtered grouped data based on aggregate conditions.

## Analysis Performed

- Retrieved customer and product information.
- Identified customers from specific cities.
- Sorted products based on their prices.
- Calculated the total revenue generated from orders.
- Calculated the average product price.
- Counted customers and products by category.
- Combined customer, product, and order information using joins.
- Identified customers who had not placed any orders.
- Used subqueries to identify products above average price.
- Created a sales view to analyze revenue by product category.

## Key Insights

Based on the sample E-commerce dataset:

| Analysis | Result |
| Total Customers | 6 |
| Total Products | 5 |
| Total Orders | 8 |
| Total Revenue | ₹1,83,500 |
| Average Product Price | ₹16,400 |

### Revenue by Product Category

| Category | Revenue |
| Electronics | ₹1,73,000 |
| Fashion | ₹7,500 |
| Accessories | ₹3,000 |

Key Findings:
- Electronics generated the highest revenue.
- The average product price was ₹16,400.
- One customer had not placed any orders.
- SQL joins helped combine
