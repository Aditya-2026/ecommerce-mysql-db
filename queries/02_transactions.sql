-- Step 8: Implement Transactions (ACID)
-- Scenario: User 'Amit Patel' (ID 4) places an order for 'MacBook Air M2' (ID 2).
-- We must: 
-- 1. Create Order record.
-- 2. Create Order_Item record.
-- 3. Deduct Stock from Product.
-- All must succeed, or ALL must fail (Atomicity).

USE ecommerce_db;

-- Start the Transaction
START TRANSACTION;

    -- 1. Insert into Orders
    -- Assuming User 4, Total Amount 115000
    INSERT INTO Orders (user_id, order_status, total_amount, shipping_address_id) 
    VALUES (4, 'pending', 115000.00, 4);

    -- Capture the ID of the new order
    SET @new_order_id = LAST_INSERT_ID();

    -- 2. Insert into Order_Items
    -- ID 2 (MacBook Air), Qty 1, Price 115000
    INSERT INTO Order_Items (order_id, product_id, quantity, price_at_purchase)
    VALUES (@new_order_id, 2, 1, 115000.00);

    -- 3. Update Inventory (Deduct Stock)
    UPDATE Products 
    SET stock_quantity = stock_quantity - 1 
    WHERE product_id = 2;

    -- Verification (Optional, for manual debugging)
    -- SELECT stock_quantity FROM Products WHERE product_id = 2;

-- If no errors:
COMMIT;

-- ===========================================
-- ROLLBACK SCENARIO (For learning)
-- ===========================================
/*
START TRANSACTION;
    INSERT INTO Orders...;
    -- Something goes wrong (e.g., Insufficient Funds or Stock < 0)
    -- ERROR: Check constraint 'stock_positive' is violated!
ROLLBACK; -- Undoes everything in this block
*/
