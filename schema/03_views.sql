-- Step 12: Views
-- Virtual tables for simplified access.

USE ecommerce_db;

-- =============================================
-- View 1: Order Summary (The "Invoice" View)
-- =============================================
-- Usage: SELECT * FROM view_order_summary WHERE order_id = 2;
CREATE OR REPLACE VIEW view_order_summary AS
SELECT 
    o.order_id,
    o.order_date,
    o.order_status,
    u.name AS customer_name,
    u.email AS customer_email,
    p.name AS product_name,
    oi.quantity,
    oi.price_at_purchase,
    (oi.quantity * oi.price_at_purchase) AS line_total
FROM Orders o
JOIN Users u ON o.user_id = u.user_id
JOIN Order_Items oi ON o.order_id = oi.order_id
JOIN Products p ON oi.product_id = p.product_id;

-- =============================================
-- View 2: Product Sales Performance
-- =============================================
-- Usage: SELECT * FROM view_product_performance ORDER BY total_revenue DESC;
CREATE OR REPLACE VIEW view_product_performance AS
SELECT 
    p.product_id,
    p.name,
    c.name AS category,
    SUM(oi.quantity) AS total_units_sold,
    SUM(oi.quantity * oi.price_at_purchase) AS total_revenue
FROM Products p
LEFT JOIN Order_Items oi ON p.product_id = oi.product_id
LEFT JOIN Categories c ON p.category_id = c.category_id
GROUP BY p.product_id, p.name, c.name;

-- =============================================
-- View 3: Low Stock Alert
-- =============================================
-- Usage: SELECT * FROM view_low_stock_alert;
CREATE OR REPLACE VIEW view_low_stock_alert AS
SELECT 
    product_id,
    name,
    stock_quantity,
    price
FROM Products
WHERE stock_quantity < 10
ORDER BY stock_quantity ASC;
