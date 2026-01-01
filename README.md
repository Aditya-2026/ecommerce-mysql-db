# E-Commerce Database Management System

## 📌 Project Overview
**Industry-grade MySQL database project** designed for a scalable E-Commerce platform.
This project focuses purely on the **Backend Database Layer**, handling data integrity, complex transactions, security, and performance optimization without Reliance on application-level logic.

*   **Database Engine**: MySQL
*   **Normalization**: 3rd Normal Form (3NF)
*   **Key Features**: ACID Transactions, Stored Procedures, Triggers, Views, RBAC Security.

---

## 📂 Project Structure
```
/MySQL_Project
│
├── /docs                   # Documentation (Requirements, Entities, ER Diagram, Normalization)
├── /schema                 # DDL Scripts (Create DB, Tables, Indexes, Views, Security)
├── /sample_data            # DML Scripts (Insert Dummy Data)
├── /queries                # Analysis Queries & Transaction Logic
├── /procedures             # Stored Procedures
└── /triggers               # Database Triggers
```

---

## 🚀 Setup & Installation
Run the SQL scripts in the following strict order to avoid dependency errors.

### 1. Initialize Database
Create schema and tables.
```bash
mysql -u root -p < schema/01_init.sql
```

### 2. Insert Sample Data
Populate with Users, Products, and Categories.
```bash
mysql -u root -p < sample_data/01_insert_dummy_data.sql
```

### 3. Deploy Business Logic
Install Procedures, Triggers, Indexes, and Views.
```bash
mysql -u root -p < procedures/01_stored_procedures.sql
mysql -u root -p < triggers/01_triggers.sql
mysql -u root -p < schema/02_indexes.sql
mysql -u root -p < schema/03_views.sql
```

### 4. Setup Security (Optional)
Create `app_user` with limited privileges.
```bash
mysql -u root -p < schema/04_security.sql
```

---

## ⚡ Key Features Implemented

### 1. ACID Transactions (`queries/02_transactions.sql`)
*   Fully atomic 'Place Order' workflow.
*   Ensures `Order` creation, `Order_Items` insertion, and `Stock` deduction happen simultaneously or not at all (Rollback).

### 2. Automation (Triggers)
*   **Auto-Stock Reduction**: Stock decreases automatically when items are added to an order.
*   **Price Audit**: Tracks price changes in `Product_Price_Logs` automatically.

### 3. Optimized Performance (Indexes & Views)
*   **Indexes**: Enabled on high-traffic columns (`product_name`, `order_status`, `user_id`).
*   **Views**: Pre-built reports like `view_order_summary` and `view_product_performance`.

### 4. Security
*   **RBAC**: Dedicated `app_user` with execution rights on Procedures but NO `DROP` privileges.
*   **Data Integrity**: Enforced via Foreign Keys and Constraints (e.g., Price cannot be negative).

---

## 📊 Sample Analysis
You can run the full suite of 30+ analysis queries found in:
`queries/01_analysis_queries.sql`

**Example: Monthly Revenue Report**
```sql
SELECT DATE_FORMAT(order_date, '%Y-%m') AS Month, SUM(total_amount) AS Revenue
FROM Orders GROUP BY Month;
```

---

## 👤 Author
**Aditya**
*   **Tech Stack**: MySQL, Relational Database Design, SQL Optimization.
*   **Goal**: Building robust backend systems.
