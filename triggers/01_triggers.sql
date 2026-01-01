-- Step 10: Triggers
-- Automate logic on table events.

USE ecommerce_db;

-- =============================================
-- Trigger 1: Auto-Reduce Stock when Order Item is Added
-- =============================================
-- NOTE: If this trigger is active, your Application Code (or SP)
-- should NOT manually deduct stock, or it will be deducted TWICE.
-- This approach ensures stock is ALWAYS correct, even if someone
-- manually inserts into Order_Items.

DROP TRIGGER IF EXISTS after_order_item_insert;

DELIMITER //

CREATE TRIGGER after_order_item_insert
AFTER INSERT ON Order_Items
FOR EACH ROW
BEGIN
    UPDATE Products
    SET stock_quantity = stock_quantity - NEW.quantity
    WHERE product_id = NEW.product_id;
END //

DELIMITER ;

-- =============================================
-- Trigger 2: Audit Price Changes (History Tracking)
-- =============================================
-- We need a place to store the history first.
CREATE TABLE IF NOT EXISTS Product_Price_Logs (
    log_id INT AUTO_INCREMENT PRIMARY KEY,
    product_id INT,
    old_price DECIMAL(10,2),
    new_price DECIMAL(10,2),
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

DROP TRIGGER IF EXISTS before_product_price_update;

DELIMITER //

CREATE TRIGGER before_product_price_update
BEFORE UPDATE ON Products
FOR EACH ROW
BEGIN
    -- Only log if price actually changed
    IF OLD.price <> NEW.price THEN
        INSERT INTO Product_Price_Logs (product_id, old_price, new_price)
        VALUES (OLD.product_id, OLD.price, NEW.price);
    END IF;
END //

DELIMITER ;
