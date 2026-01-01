# Step 4: Database Normalization (Up to 3NF)

We verify that our schema design satisfies the breakdown of Normal Forms to reduce redundancy and anomalies.

## 1. First Normal Form (1NF)
**Rules:**
*   Atomic values (No comma-separated lists like "red, blue, green").
*   Unique column names.
*   Every table has a Primary Key.

**Verification:**
*   **Failed Example**: Storing `order_items = "Laptop, Mouse"` in the `Orders` table.
*   **Our Solution**: We created a separate `Order_Items` table. Each row represents ONE item in an order.
*   **Result**: All tables (`Users`, `Products`, `Orders`...) have atomic columns and PKs. ✅

## 2. Second Normal Form (2NF)
**Rules:**
*   Must be in 1NF.
*   No Partial Dependencies (Non-key columns must depend on the *entire* Primary Key).

**Verification:**
*   **Potential Issue**: In `Order_Items` (PK: `order_item_id`), if we stored `product_name` here, it would depend on `product_id` (which is a FK), not the `order_item_id` directly (or rather, it's a transitive dependency, but usually 2NF is about composite keys).
*   **Strict Check**: If we had a composite PK (`order_id`, `product_id`) for `Order_Items`:
    *   If we stored `order_date` in `Order_Items`, it depends only on `order_id` (part of PK). That violates 2NF.
    *   **Our Solution**: `order_date` is in `Orders`. `product_name` is in `Products`. `Order_Items` only contains fields relevant to the specific line item (`quantity`, `price_at_purchase`). ✅

## 3. Third Normal Form (3NF)
**Rules:**
*   Must be in 2NF.
*   No Transitive Dependencies (Non-key columns must depend *only* on the Primary Key, not on other non-key columns).

**Verification:**
*   **Potential Issue**: Storing `category_name` in the `Products` table.
    *   `product_id` -> `category_id` -> `category_name`.
    *   `category_name` depends on `category_id`, not `product_id` directly.
*   **Our Solution**: We have a separate `Categories` table. `Products` only stores `category_id`.
*   **Another Check**: Storing `user_address_city` in `Orders`.
    *   `order_id` -> `user_id` -> `address`.
    *   **Our Solution**: `Orders` references `shipping_address_id`. The address details live in `Addresses` table.
*   **Exception (De-normalization for History)**: `price_at_purchase` in `Order_Items`.
    *   While `price` exists in `Products`, the price in `Order_Items` is a *snapshot* at the time of purchase. This is NOT a violation; it is a business requirement to preserve history.

## Conclusion
The Schema is normalized to 3NF.
*   Redundancy is minimized.
*   Data integrity is protected via Foreign Keys.
*   Anomalies (Insert/Update/Delete) are prevented.
