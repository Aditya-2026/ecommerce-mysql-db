# Step 2: Identify Entities & Attributes

We have identified the following entities based on the requirements. Here is the detailed attribute list for each.

## 1. User Management
*   **Users**
    *   `user_id` (PK)
    *   `name`: Full name
    *   `email`: Unique login credential
    *   `password_hash`: Encrypted password
    *   `phone_number`
    *   `role`: Enum('customer', 'admin') or FK to Roles table
    *   `created_at`, `updated_at`
*   **Addresses**
    *   `address_id` (PK)
    *   `user_id` (FK)
    *   `address_line1`, `address_line2`
    *   `city`, `state`, `postal_code`, `country`
    *   `is_default`: Boolean

## 2. Product Catalog
*   **Categories**
    *   `category_id` (PK)
    *   `name`
    *   `parent_category_id` (FK): Self-referencing for sub-categories (e.g., Electronics > Laptops)
    *   `description`
*   **Products**
    *   `product_id` (PK)
    *   `category_id` (FK)
    *   `name`, `description`
    *   `price`: Decimal for currency
    *   `stock_quantity`: Current inventory
    *   `sku`: Stock Keeping Unit (Unique)
    *   `is_active`: Soft delete flag
*   **Product_Images**
    *   `image_id` (PK)
    *   `product_id` (FK)
    *   `image_url`
    *   `is_primary`: Main display image
    *   `alt_text`

## 3. Shopping Cart
*   **Cart**
    *   `cart_id` (PK)
    *   `user_id` (FK): One active cart per user
    *   `created_at`, `updated_at`
*   **Cart_Items**
    *   `cart_item_id` (PK)
    *   `cart_id` (FK)
    *   `product_id` (FK)
    *   `quantity`

## 4. Orders & Payments
*   **Orders**
    *   `order_id` (PK)
    *   `user_id` (FK)
    *   `order_status`: Enum('pending', 'shipped', 'delivered', 'cancelled')
    *   `total_amount`: Final calculated price
    *   `shipping_address_id` (FK)
    *   `order_date`
*   **Order_Items**
    *   `order_item_id` (PK)
    *   `order_id` (FK)
    *   `product_id` (FK)
    *   `quantity`
    *   `price_at_purchase`: Snapshot of price (Crucial if product price changes later)
*   **Payments**
    *   `payment_id` (PK)
    *   `order_id` (FK)
    *   `payment_method`: Enum('card', 'paypal', 'cod')
    *   `payment_status`: Enum('pending', 'completed', 'failed')
    *   `transaction_id`: From payment gateway
    *   `payment_date`

## 5. Feedback
*   **Reviews**
    *   `review_id` (PK)
    *   `product_id` (FK)
    *   `user_id` (FK)
    *   `rating`: 1-5 stars
    *   `comment`
    *   `created_at`
