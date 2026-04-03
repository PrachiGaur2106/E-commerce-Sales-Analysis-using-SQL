# 📊 E-commerce Sales Analysis (SQL Project)

## 📌 Project Overview
This project focuses on analyzing an e-commerce dataset using SQL.  
The goal is to extract meaningful insights related to customer behavior, sales performance, and product trends.

---

## 🗂️ Dataset Description

The project consists of three tables:

### 1. customers
- customer_id  
- customer_name  
- city  

### 2. orders
- order_id  
- customer_id  
- order_date  
- total_amount  

### 3. order_items
- order_item_id  
- order_id  
- product_name  
- quantity  
- price  

---

## 🎯 Objectives

- Calculate total revenue  
- Identify top customers based on spending  
- Find most sold products  
- Analyze revenue by city  
- Detect repeat customers  
- Calculate average order value  

---

## 🛠️ Tools & Technologies

- SQL (MySQL / PostgreSQL)
- Joins (INNER JOIN)
- Aggregate Functions (SUM, COUNT, AVG)
- GROUP BY, ORDER BY, HAVING

---

## 📊 SQL Queries Performed

- Total Revenue Calculation  
- Top Customers Analysis  
- Product Sales Analysis  
- City-wise Revenue  
- Monthly Sales Trend  
- Customer Order Frequency  

---

## 📈 Key Insights

- Laptop is the most sold product  
- Delhi generates the highest revenue  
- Some customers placed multiple orders (repeat customers)  
- Average order value helps understand spending behavior  

---

## 🚀 How to Run the Project

1. Create a database:
```sql
CREATE DATABASE ecommerce_db;
USE ecommerce_db;
