# 🐘 PostgreSQL E-Commerce Store & Sales Analysis

<p align="center">
  <img src="https://cdn.jsdelivr.net/gh/devicons/devicon/icons/postgresql/postgresql-original.svg" width="120" alt="PostgreSQL Logo"/>
</p>

<h3 align="center">A Relational Database & SQL Querying Project</h3>

<p align="center">
  Building relational database skills through a practical shopping store scenario.
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Database-PostgreSQL-4169E1?style=for-the-badge&logo=postgresql&logoColor=white" alt="PostgreSQL"/>
  <img src="https://img.shields.io/badge/Language-SQL-4479A1?style=for-the-badge&logo=databricks&logoColor=white" alt="SQL"/>
  <img src="https://img.shields.io/badge/Tool-pgAdmin%204-326690?style=for-the-badge&logo=postgresql&logoColor=white" alt="pgAdmin 4"/>
</p>

---

## 📌 Project Overview

This project demonstrates the practical application of **PostgreSQL and SQL** by creating and querying a relational database for a fictional shopping store.

The database connects customers, their orders, the products they purchase, and the individual items within each order.

SQL queries are used to retrieve purchase details, calculate product-level billing amounts, filter customer transactions, and analyze customer spending and product quantities.

The project focuses on building practical skills in relational database design, table relationships, multi-table JOINs, filtering, calculated columns, and aggregate functions.

## 🎯 Project Objectives

- Design a relational database using PostgreSQL.
- Create tables with primary keys and foreign key relationships.
- Insert and retrieve sample customer, order, and product data.
- Join multiple tables to retrieve meaningful business information.
- Calculate product-level billing amounts using SQL expressions.
- Filter purchase records for a specific customer.
- Analyze customer spending using aggregate functions.
- Calculate total item quantities per customer and per product.

## 🛠️ Technology Stack

<p>
  <img src="https://cdn.jsdelivr.net/gh/devicons/devicon/icons/postgresql/postgresql-original.svg" width="42" alt="PostgreSQL"/>
  <img src="https://cdn.jsdelivr.net/gh/devicons/devicon/icons/git/git-original.svg" width="42" alt="Git"/>
  <img src="https://cdn.jsdelivr.net/gh/devicons/devicon/icons/github/github-original.svg" width="42" alt="GitHub"/>
</p>

| Technology / Tool | Purpose |
|---|---|
| PostgreSQL | Relational database management |
| SQL | Database creation, querying, and analysis |
| pgAdmin 4 | Database management and query execution |
| Git | Version control |
| GitHub | Source code hosting and project documentation |

## 🗂️ Database Schema

The database consists of **four related tables**.

### 1. 👥 Customers

Stores customer information.

| Column | Data Type | Constraint |
|---|---|---|
| `cust_id` | SERIAL | Primary Key |
| `cust_name` | VARCHAR(150) | NOT NULL |

### 2. 🧾 Orders

Stores order dates and the customers who placed the orders.

| Column | Data Type | Constraint |
|---|---|---|
| `order_id` | SERIAL | Primary Key |
| `order_date` | DATE | NOT NULL |
| `cust_id` | INT | NOT NULL, Foreign Key |

**Relationship:** `cust_id` references `customers(cust_id)`.

### 3. 📦 Products

Stores product names and their prices.

| Column | Data Type | Constraint |
|---|---|---|
| `product_id` | SERIAL | Primary Key |
| `product_name` | VARCHAR(200) | NOT NULL |
| `product_price` | INT | NOT NULL |

### 4. 🛒 Order Items

Stores the products included in each order and their quantities.

| Column | Data Type | Constraint |
|---|---|---|
| `items_id` | SERIAL | Primary Key |
| `quantity` | INT | NOT NULL |
| `order_id` | INT | NOT NULL, Foreign Key |
| `product_id` | INT | NOT NULL, Foreign Key |

**Relationships:**
- `order_id` references `orders(order_id)`.
- `product_id` references `products(product_id)`.

## 🔗 Entity Relationship Diagram

```mermaid
erDiagram
    CUSTOMERS ||--o{ ORDERS : places
    ORDERS ||--o{ ORDER_ITEMS : contains
    PRODUCTS ||--o{ ORDER_ITEMS : includes

    CUSTOMERS {
        int cust_id PK
        varchar cust_name
    }

    ORDERS {
        int order_id PK
        date order_date
        int cust_id FK
    }

    PRODUCTS {
        int product_id PK
        varchar product_name
        int product_price
    }

    ORDER_ITEMS {
        int items_id PK
        int quantity
        int order_id FK
        int product_id FK
    }
```

### 🔍 Understanding the Relationships

- **Customers → Orders:** A customer can place multiple orders.
- **Orders → Order Items:** An order can contain multiple order items.
- **Products → Order Items:** A product can appear in multiple order items.
- **Order Items:** Connects orders and products through foreign keys.

These relationships allow data from all four tables to be combined using SQL JOINs.

## 📊 Sample Data

The project uses fictional sample records to demonstrate SQL operations.

| Table | Records Inserted |
|---|---:|
| Customers | 4 |
| Orders | 4 |
| Products | 4 |
| Order Items | 6 |

### 👥 Sample Customers

- Raju
- Sham
- Paul
- Alex

### 📦 Sample Products

| Product | Price |
|---|---:|
| Laptop | 55,000 |
| Mouse | 500 |
| Keyboard | 800 |
| Cable | 250 |

The sample data includes multiple orders by Sham and product purchases made by Raju, Sham, and Paul.

## 💻 SQL Tasks & Implementation

The SQL script covers **13 practical SQL tasks**, along with database creation, sample data insertion, and table retrieval.

### 🟢 Database Creation & Data Insertion

- Created the Customers, Orders, Products, and Order Items tables.
- Defined primary keys and foreign key constraints.
- Inserted sample records into all four tables.
- Retrieved table contents using `SELECT *`.

### 🔵 TASK 1 — Join All Four Tables

Joined `order_items`, `products`, `orders`, and `customers` to retrieve combined information from the entire database.

**Concepts:** Multi-table JOINs, table aliases, foreign key relationships.

### 🔵 TASK 2 — Retrieve Product IDs and Product Names

Joined the order items and products tables to retrieve product information alongside order item records.

**Concepts:** INNER JOIN, related table data retrieval.

### 🔵 TASK 3 — Display Only Product ID and Product Name

Selected specific columns and used aliases to make the output more readable.

**Concepts:** Column selection, aliases, JOINs.

### 🔵 TASK 4 — Display Product Names and Quantities

Retrieved product names and their ordered quantities by joining the products and order items tables.

**Concepts:** INNER JOIN, column selection.

### 🔵 TASK 5 — Display Product Names, Purchase Dates, and Quantities

Combined product, order, and order item information to display when products were purchased and in what quantities.

**Concepts:** Multi-table JOINs, date columns, aliases.

### 🔵 TASK 6 — Display Product Names, Customer Names, and Quantities

Connected customers to their orders and purchased products to identify which customers purchased which items.

**Concepts:** Multi-table JOINs, relational data retrieval.

### 🔵 TASK 7 — Display Product Names, Customer Names, Purchase Dates, and Quantities

Combined customer, product, order date, and quantity information in one result set.

**Concepts:** Multi-table JOINs, column aliases.

### 🔵 TASK 8 — Include Product Prices

Displayed the customer name, product name, purchase date, product price, and quantity for each recorded order item.

**Concepts:** Multi-table JOINs, column selection, business data retrieval.

### 🔵 TASK 9 — Calculate Total Billing Amount

Calculated the billing amount for each product line by multiplying the product price by its purchased quantity.

```sql
(oi.quantity * p.product_price) AS Total_Billing_Amount
```

**Concepts:** Arithmetic expressions, calculated columns, SQL aliases.

### 🔵 TASK 10 — Filter Purchases for Raju

Used a `WHERE` clause to display purchase and billing details only for the customer named Raju.

```sql
WHERE c.cust_name = 'Raju';
```

**Concepts:** WHERE clause, filtering, multi-table JOINs.

### 🔵 TASK 11 — Calculate Total Purchase Amount per Customer

Used `SUM()` and `GROUP BY` to calculate the total spending of each customer across their recorded order items.

```sql
SUM(oi.quantity * p.product_price) AS Total_Purchase
```

**Concepts:** SUM(), GROUP BY, aggregate calculations, customer spending analysis.

### 🔵 TASK 12 — Calculate Total Item Quantity per Customer

Calculated the sum of recorded item quantities for each customer.

```sql
SUM(oi.quantity) AS Total_Quantity
```

**Concepts:** SUM(), GROUP BY, customer-level aggregation.

**Note:** This adds quantities across different product types. It represents total item units, not the number of distinct products.

### 🔵 TASK 13 — Calculate Total Quantity Purchased per Product

Grouped order items by product name and calculated the total recorded quantity for each product.

```sql
SUM(oi.quantity) AS Quantity_of_product
```

**Concepts:** SUM(), GROUP BY, product-level aggregation.

## 🧠 Key Skills Demonstrated

- Relational Database Design
- Primary Keys and Foreign Keys
- Database Relationships
- INNER JOIN and Multi-table JOINs
- SELECT Statements and Column Aliases
- WHERE Clause and Filtering
- Aggregate Functions: `SUM()`
- `GROUP BY`
- Arithmetic Expressions and Calculated Columns
- Customer Purchase Analysis
- Product Quantity Analysis
- SQL Query Writing and Formatting

## ▶️ How to Run the Project

1. Install PostgreSQL and pgAdmin 4.
2. Open pgAdmin 4 and connect to your PostgreSQL server.
3. Create a new database, for example, `shopping_store_db`.
4. Open the Query Tool for that database.
5. Open `SQL_Project_1_Shopping_Store.sql` from the project folder.
6. Execute the script in the Query Tool.
7. Run the SELECT queries and inspect the results.

**Important:** Run the script in a fresh database for the initial execution. Running the complete script again in the same database may cause errors because the tables and sample records already exist.

## 📁 Project Structure

```text
SQL-Project-1-PostgreSQL/
│
├── README.md
│
└── SQL Project-1 [PostgreSQL]/
    └── SQL_Project_1_Shopping_Store.sql
```

## 🚀 Future Improvements

- Add `CHECK` constraints to validate product prices and quantities.
- Use `NUMERIC` for prices and billing calculations where decimal precision is needed.
- Add order-level totals and customer purchase summaries.
- Practice subqueries, CTEs, and window functions.
- Extend the database with more sample data and analytical queries.

## 👨‍💻 Author

**Akshansh Savant**

Aspiring Data Analyst | PostgreSQL | SQL | Python | Advanced Excel | Power BI | Tableau

---

<p align="center">
  <b>Learning SQL by building practical projects, one query at a time. 🐘</b>
</p>
