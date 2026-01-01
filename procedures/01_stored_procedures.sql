-- Step 9: Stored Procedures
-- Encapsulate logic for reuse and security.

USE ecommerce_db;

DROP PROCEDURE IF EXISTS place_order;
DROP PROCEDURE IF EXISTS get_user_order_history;

DELIMITER //

-- =============================================
-- Procedure 1: Place Order (Complex Transactional Logic)
-- =============================================
CREATE PROCEDURE place_order(
    IN p_user_id INT,
    IN p_product_id INT,
    IN p_quantity INT,
    IN p_payment_method VARCHAR(50)
)
BEGIN
    DECLARE v_price DECIMAL(10,2);
    DECLARE v_stock INT;
    DECLARE v_order_id INT;
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        -- Rollback if any error occurs
        ROLLBACK;
        SELECT 'An error occurred, transaction rolled back.' AS Message;
    END;

    -- 1. Check Product Price and Stock
    SELECT price, stock_quantity INTO v_price, v_stock
    FROM Products WHERE product_id = p_product_id;

    -- 2. Validate Stock
    IF v_stock < p_quantity THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Insufficient Stock available for this product';
    ELSE
        -- 3. Start Transaction
        START TRANSACTION;

            -- Create Order (Pending)
            INSERT INTO Orders (user_id, order_status, total_amount, shipping_address_id)
            -- We assume default address for simplicity in this procedure
            VALUES (p_user_id, 'pending', (v_price * p_quantity), 
                   (SELECT address_id FROM Addresses WHERE user_id = p_user_id AND is_default = 1 LIMIT 1));
            
            SET v_order_id = LAST_INSERT_ID();

            -- Add Order Item
            INSERT INTO Order_Items (order_id, product_id, quantity, price_at_purchase)
            VALUES (v_order_id, p_product_id, p_quantity, v_price);

            -- Update Stock
            UPDATE Products 
            SET stock_quantity = stock_quantity - p_quantity 
            WHERE product_id = p_product_id;

            -- Record Payment Attempt
            INSERT INTO Payments (order_id, payment_method, payment_status, transaction_id)
            VALUES (v_order_id, p_payment_method, 'pending', UUID());

        COMMIT;
        
        SELECT v_order_id AS New_Order_ID, 'Order Placed Successfully' AS Status;
    END IF;
END //

-- =============================================
-- Procedure 2: Get User Order History (Reporting)
-- =============================================
CREATE PROCEDURE get_user_order_history(IN p_user_id INT)
BEGIN
    SELECT 
        o.order_id,
        o.order_date,
        o.order_status,
        p.name AS product_name,
        oi.quantity,
        oi.price_at_purchase,
        (oi.quantity * oi.price_at_purchase) AS item_total
    FROM Orders o
    JOIN Order_Items oi ON o.order_id = oi.order_id
    JOIN Products p ON oi.product_id = p.product_id
    WHERE o.user_id = p_user_id
    ORDER BY o.order_date DESC;
END //

DELIMITER ;
