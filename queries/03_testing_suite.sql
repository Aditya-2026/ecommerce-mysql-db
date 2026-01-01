-- Step 14: Testing & Validation
-- Purpose: Verify Constraints and Transaction Logic
-- Execute these blocks one by one to see the expected errors.

USE ecommerce_db;

-- =============================================
-- TEST 1: Unique Constraint Violation (Email)
-- Expectation: ERROR 1062 (Duplicate entry)
-- =============================================
-- Trying to register a user with an existing email 'rahul@example.com'
INSERT INTO Users (name, email, password_hash)
VALUES ('Rahul Imposter', 'rahul@example.com', 'hack123');

-- =============================================
-- TEST 2: Check Constraint Violation (Negative Price)
-- Expectation: ERROR 3819 (Check constraint violated)
-- =============================================
INSERT INTO Products (category_id, name, price, stock_quantity, sku)
VALUES (1, 'Bad Product', -500.00, 10, 'BAD-PROD-01');

-- =============================================
-- TEST 3: Transaction Logic (Ordering more than stock)
-- Expectation: Custom Error 'Insufficient Stock' (from our Stored Procedure)
-- =============================================
-- Product 3 (HP Laptop) has Stock 8 (from sample data, or less if tests ran).
-- Try to order 100 units.
CALL place_order(1, 3, 100, 'card');

-- =============================================
-- TEST 4: Trigger Validation (Stock Reduction)
-- Expectation: Stock should decrease automatically
-- =============================================
-- Check current stock of Product 4
SELECT name, stock_quantity FROM Products WHERE product_id = 4;

-- Insert an Order Item manually (as if by system)
INSERT INTO Orders (user_id, total_amount, shipping_address_id) VALUES (1, 145000, 1);
SET @test_oid = LAST_INSERT_ID();
INSERT INTO Order_Items (order_id, product_id, quantity, price_at_purchase) VALUES (@test_oid, 4, 2, 145000);

-- Check stock again. Should be (Old Stock - 2).
SELECT name, stock_quantity FROM Products WHERE product_id = 4;

-- =============================================
-- TEST 5: Referential Integrity (Foreign Key)
-- Expectation: ERROR 1452 (Cannot add or update a child row)
-- =============================================
-- Trying to add an order for a User ID that doesn't exist (e.g., 999)
INSERT INTO Orders (user_id, total_amount) VALUES (999, 500.00);
