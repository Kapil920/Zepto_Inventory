# Zepto_Inventory

# Zepto – Inventory & Product Analysis | PostgreSQL

## Project Overview
This project focuses on analysing Zepto product inventory data using PostgreSQL. The objective is to understand product pricing, discount percentages, stock availability, estimated revenue, and inventory weight across different product categories.

## Data Exploration
- Explored product records using SELECT queries.
- Checked total row count and sample records.
- Identified missing values across important columns.
- Analysed distinct product categories.
- Compared in-stock and out-of-stock products.
- Identified product names associated with multiple SKUs.

## Data Cleaning
- Identified products with zero MRP or discounted selling price.
- Removed records with zero MRP.
- Converted MRP and discounted selling prices from paise to rupees.
- Checked important product fields for NULL values.

## Key Business Questions
1. Find the top 10 best-value products based on discount percentage.
2. Identify high-MRP products that are out of stock.
3. Calculate estimated revenue for each product category.
4. Find products with MRP above ₹500 and discounts below 10%.
5. Identify the top five categories offering the highest average discount.
6. Calculate price per gram for products weighing at least 100 grams.
7. Group products into Low, Medium, and Bulk weight categories.
8. Calculate total inventory weight for each category.

## SQL Concepts Used
- SELECT and DISTINCT
- WHERE and ORDER BY
- GROUP BY and HAVING
- Aggregate Functions: SUM, AVG, COUNT
- CASE Statements
- Data Cleaning and UPDATE
- DELETE
- NULL Value Handling
- ROUND and LIMIT

## Project Objective
The objective is to use SQL to explore inventory data, evaluate product pricing and discounts, and generate insights into category-wise revenue and stock management.

## Project Files
- `inventory_zepto.sql` – Database creation script.
- `Zepto_Project.sql` – Data exploration, cleaning, and business analysis queries.

## Tools
PostgreSQL | pgAdmin | SQL

## Author
Data Analytics Project | PostgreSQL
