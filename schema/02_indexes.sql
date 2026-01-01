-- Step 11: Indexing & Performance
-- Improving Query Speed

USE ecommerce_db;

-- =============================================
-- 1. Create Indexes
-- =============================================

-- A. Search Index for Products
-- Scenario: Users frequently search by product name.
-- Query: SELECT * FROM Products WHERE name LIKE '%Laptop%';
CREATE INDEX idx_products_name ON Products(name);

-- B. Filtering Index for Orders
-- Scenario: Admin wants to see all 'pending' orders quickly.
-- Query: SELECT * FROM Orders WHERE order_status = 'pending';
CREATE INDEX idx_orders_status ON Orders(order_status);

-- C. Composite Index for User Orders
-- Scenario: Find a specific user's orders sorted by date.
-- Query: SELECT * FROM Orders WHERE user_id = 5 ORDER BY order_date DESC;
CREATE INDEX idx_orders_user_date ON Orders(user_id, order_date);

-- D. Product Price Index
-- Scenario: Filtering products by price range.
-- Query: SELECT * FROM Products WHERE price BETWEEN 1000 AND 5000;
CREATE INDEX idx_products_price ON Products(price);

-- =============================================
-- 2. Performance Analysis (EXPLAIN)
-- =============================================
-- Run these lines manually to see the "Cost" of queries.

-- Before Index (Hypothetically, if we hadn't created idx_products_name):
-- EXPLAIN SELECT * FROM Products WHERE name = 'Dell XPS 13';
-- > Type: ALL (Full Table Scan) - Slow for large data.

-- After Index (Now):
-- EXPLAIN SELECT * FROM Products WHERE name = 'Dell XPS 13';
-- > Type: REF (Index Lookup) - Very Fast.
