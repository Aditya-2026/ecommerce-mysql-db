-- Step 13: Security & Constraints
-- Principle: Least Privilege (App should not be Root)

-- 1. Create a dedicated user for the Application (Backend)
-- Replace 'strong_password' with a real secret in production
CREATE USER IF NOT EXISTS 'app_user'@'localhost' IDENTIFIED BY 'StrongAppPass!2024';

-- 2. Grant Permissions
-- The App needs to Read/Write data, but NOT structure (Drop/Alter)

-- Allow CRUD on Data
GRANT SELECT, INSERT, UPDATE, DELETE ON ecommerce_db.* TO 'app_user'@'localhost';

-- Allow Execution of Stored Procedures
GRANT EXECUTE ON PROCEDURE ecommerce_db.place_order TO 'app_user'@'localhost';
GRANT EXECUTE ON PROCEDURE ecommerce_db.get_user_order_history TO 'app_user'@'localhost';

-- 3. Revoke Dangerous Permissions (Just in case)
REVOKE DROP, ALTER, CREATE, INDEX ON ecommerce_db.* FROM 'app_user'@'localhost';

-- 4. Apply Changes
FLUSH PRIVILEGES;

-- =============================================
-- Additional Security Checks (Concepts)
-- =============================================
-- 1. SQL Injection: Handled by using Prepared Statements in App Code (Java/Node/Python).
--    (In our stored procedures, we use parameters `IN p_user_id`, which is safe).
-- 2. Sensitive Data: Passwords in `Users` table should ALWAYS be hashed (Bcrypt/Argon2).
--    (We simulated this with 'hashed_pass_123' strings).
