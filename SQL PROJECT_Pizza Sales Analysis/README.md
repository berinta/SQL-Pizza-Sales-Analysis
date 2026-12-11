# 🍕 Pizza Sales Analysis using MySQL

## 📌 Project Overview

This project focuses on analyzing pizza sales data using MySQL to understand sales performance, customer ordering patterns, and revenue distribution. SQL queries are used to extract meaningful insights from the dataset and identify popular pizza types, sales trends, and business performance.

## 🎯 Project Objectives

- Calculate total orders and revenue generated.
- Identify the highest-priced and most popular pizzas.
- Analyse pizza size and category-wise sales.
- Understand customer ordering patterns by hour.
- Calculate average daily pizza sales.
- Identify top-performing pizza types based on revenue.
- Analyse revenue contribution and cumulative revenue over time.

## 🗂️ Dataset Description

The project uses four CSV files containing pizza sales information.

| Dataset | Description |
|---|---|
| `orders.csv` | Contains order IDs, dates, and order times. |
| `order_details.csv` | Contains order details, pizza IDs, and quantities. |
| `pizzas.csv` | Contains pizza IDs, sizes, and prices. |
| `pizza_types.csv` | Contains pizza names, categories, and ingredients. |

## 🛠️ Technologies Used

- **Database:** MySQL
- **IDE:** MySQL Workbench
- **Data Format:** CSV

## 📚 SQL Concepts Used

- SELECT and WHERE
- ORDER BY and GROUP BY
- Aggregate Functions (COUNT, SUM, AVG)
- INNER JOIN
- Subqueries
- ROUND() and LIMIT
- Window Functions
- RANK()
- SUM() OVER()

## 📊 Analysis Performed

The project includes 13 SQL queries covering the following analysis:

1. Retrieve the total number of orders placed.
2. Calculate the total revenue generated from pizza sales.
3. Identify the highest-priced pizza.
4. Identify the most common pizza size ordered.
5. Find the top 5 most ordered pizza types.
6. Calculate the total quantity ordered for each pizza category.
7. Analyse order distribution by hour of the day.
8. Find the category-wise distribution of pizza types.
9. Calculate the average number of pizzas ordered per day.
10. Identify the top 3 pizza types based on revenue.
11. Calculate the percentage contribution of each pizza category to total revenue.
12. Analyse cumulative revenue generated over time.
13. Identify the top 3 pizza types by revenue within each category.

## 📁 Project Structure

```text
Pizza-Sales-Analysis/
│
├── Dataset/
│   ├── orders.csv
│   ├── order_details.csv
│   ├── pizzas.csv
│   └── pizza_types.csv
│
├── pizza_sales_analysis.sql
│
└── README.md
```

## 🚀 How to Run the Project

1. Clone or download this repository.
2. Open MySQL Workbench.
3. Create a database named `pizza_sales`.
4. Import the four CSV files into their respective tables.
5. Open `pizza_sales_analysis.sql` in MySQL Workbench.
6. Select the `pizza_sales` database.
7. Execute the SQL queries to view the analysis results.

## 💡 Key Learnings

- Practised writing SQL queries to solve real-world business problems.
- Gained experience working with multiple related tables using JOINs.
- Improved understanding of data aggregation and filtering.
- Applied subqueries and window functions for advanced analysis.
- Developed the ability to extract insights from structured datasets.

---

**Project:** Pizza Sales Analysis

**Database:** MySQL

**Author:** Berinta R.