-- Step 6: Insert Sample Data
-- Scope: Users, Categories, Products, Addresses, Orders (Preliminary)

USE ecommerce_db;

-- 1. Categories
INSERT INTO Categories (name, description, parent_category_id) VALUES
('Electronics', 'Gadgets and devices', NULL),
('Clothing', 'Men and Women fashion', NULL),
('Home & Kitchen', 'Essentials for home', NULL),
('Books', 'Physical and E-books', NULL),
('Laptops', 'Gaming and Business Laptops', 1), -- Sub-category of Electronics
('Smartphones', 'Android and iOS phones', 1), -- Sub-category of Electronics
('Men Fashion', 'Shirts, Trousers, etc.', 2),
('Women Fashion', 'Dresses, Tops, etc.', 2);

-- 2. Users (5 Users)
INSERT INTO Users (name, email, password_hash, phone_number, role) VALUES
('Aditya Sharma', 'aditya@example.com', 'hashed_pass_123', '9876543210', 'admin'),
('Rahul Verma', 'rahul@example.com', 'hashed_pass_456', '9876543211', 'customer'),
('Priya Singh', 'priya@example.com', 'hashed_pass_789', '9876543212', 'customer'),
('Amit Patel', 'amit@example.com', 'hashed_pass_101', '9876543213', 'customer'),
('Sneha Gupta', 'sneha@example.com', 'hashed_pass_202', '9876543214', 'customer');

-- 3. Addresses
INSERT INTO Addresses (user_id, address_line1, city, state, postal_code, is_default) VALUES
(1, '123 Tech Park', 'Bangalore', 'Karnataka', '560100', TRUE),
(2, '45 MG Road', 'Mumbai', 'Maharashtra', '400001', TRUE),
(3, '78 Civil Lines', 'Delhi', 'Delhi', '110054', TRUE),
(4, '99 Salt Lake', 'Kolkata', 'West Bengal', '700091', TRUE),
(5, '101 Cyber City', 'Hyderabad', 'Telangana', '500081', TRUE);

-- 4. Products (20 Products across categories)
INSERT INTO Products (category_id, name, description, price, stock_quantity, sku) VALUES
-- Laptops (Cat ID 5)
(5, 'Dell XPS 13', '13-inch compact laptop', 120000.00, 10, 'DELL-XPS-13'),
(5, 'MacBook Air M2', 'Apple M2 Chip, 8GB RAM', 115000.00, 15, 'APPL-MBA-M2'),
(5, 'HP Pavilion Gaming', 'Ryzen 5, GTX 1650', 65000.00, 8, 'HP-PAV-GMG'),
(5, 'Lenovo ThinkPad X1', 'Business ultrabook', 145000.00, 5, 'LNV-TP-X1'),

-- Smartphones (Cat ID 6)
(6, 'iPhone 15 Pro', 'Titanium build, A17 Pro', 134900.00, 20, 'APPL-IPH-15P'),
(6, 'Samsung S24 Ultra', 'AI Features, 200MP Camera', 129999.00, 12, 'SAMS-S24U'),
(6, 'OnePlus 12', 'Snapdragon 8 Gen 3', 64999.00, 25, 'OP-12-GEN3'),
(6, 'Pixel 8 Pro', 'Google Tensor G3', 106999.00, 10, 'GOOG-PIX-8P'),

-- Men Fashion (Cat ID 7)
(7, 'Levis Men Jeans', 'Slim fit blue jeans', 2999.00, 50, 'LEV-JEAN-M'),
(7, 'Allen Solly Shirt', 'Formal white shirt', 1899.00, 60, 'AS-SHIRT-W'),
(7, 'Nike Running Shoes', 'Air Zoom Pegasus', 9995.00, 30, 'NIKE-PEG-40'),

-- Women Fashion (Cat ID 8)
(8, 'Zara Floral Dress', 'Summer collection', 4590.00, 40, 'ZARA-DRS-FL'),
(8, 'H&M Top', 'Casual cotton top', 1299.00, 80, 'HM-TOP-CSL'),
(8, 'Puma Sneakers', 'Comfort walking shoes', 3499.00, 35, 'PUMA-SNK-W'),

-- Home & Kitchen (Cat ID 3)
(3, 'Philips Air Fryer', 'Digital HD9200', 6999.00, 15, 'PHIL-AF-9200'),
(3, 'Prestige Gas Stove', '3 Burner Glass Top', 4500.00, 20, 'PRES-GAS-3B'),
(3, 'Milton Water Bottle', 'Thermosteel 1L', 999.00, 100, 'MILT-BOT-1L'),
(3, 'Dyson Vacuum', 'V15 Detect Cordless', 55900.00, 5, 'DYS-VAC-V15'),

-- Books (Cat ID 4)
(4, 'Atomic Habits', 'James Clear', 450.00, 200, 'BK-ATOM-HAB'),
(4, 'Psychology of Money', 'Morgan Housel', 399.00, 150, 'BK-PSY-MON'),
(4, 'Ikigai', 'Hector Garcia', 350.00, 180, 'BK-IKIGAI');

-- 5. Orders (Manual creation to simulate history)
INSERT INTO Orders (user_id, order_status, total_amount, shipping_address_id) VALUES
(2, 'delivered', 134900.00, 2), -- Rahul bought iPhone
(3, 'shipped', 65450.00, 3),   -- Priya bought Laptop + Book
(2, 'pending', 2999.00, 2);    -- Rahul buying Jeans

-- 6. Order Items
INSERT INTO Order_Items (order_id, product_id, quantity, price_at_purchase) VALUES
(1, 5, 1, 134900.00),         -- iPhone for Order 1
(2, 3, 1, 65000.00),          -- HP Laptop for Order 2
(2, 18, 1, 450.00),           -- Atomic Habits for Order 2
(3, 9, 1, 2999.00);           -- Jeans for Order 3
