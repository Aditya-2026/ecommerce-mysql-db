# Step 3: Entity Relationships & ER Diagram

## Relationship Definitions

| Parent Entity | Relationship | Child Entity | Logic / Business Rule |
| :--- | :---: | :--- | :--- |
| **Users** | 1 : N | **Addresses** | A user can have multiple saved addresses (Home, Work), but an address belongs to one user. |
| **Users** | 1 : N | **Orders** | A user places multiple orders over time. An order belongs to exactly one user. |
| **Users** | 1 : N | **Reviews** | A user can write review for multiple products. |
| **Users** | 1 : 1 | **Cart** | Each user has exactly one active shopping cart (Conceptually 1:1 for active state). |
| **Cart** | 1 : N | **Cart_Items** | A cart contains many line items (products). |
| **Categories** | 1 : N | **Products** | A category (e.g., "Laptops") has many products. A product belongs to one primary category. |
| **Categories** | 1 : N | **Categories** | **Self-Join**: A category can have sub-categories (Electronics -> Laptops). |
| **Products** | 1 : N | **Product_Images** | A product can have multiple gallery images. |
| **Products** | 1 : N | **Order_Items** | A product can appear in many different order line items. |
| **Products** | 1 : N | **Cart_Items** | A product can appear in users' carts. |
| **Orders** | 1 : N | **Order_Items** | An order consists of multiple items. |
| **Orders** | 1 : 1 | **Payments** | An order has one payment transaction record (simplified for this scope). |

## ER Diagram (Mermaid)

```mermaid
erDiagram
    USERS ||--o{ ADDRESSES : "has"
    USERS ||--o{ ORDERS : "places"
    USERS ||--o{ REVIEWS : "writes"
    USERS ||--|| CART : "has active"
    
    CART ||--o{ CART_ITEMS : "contains"
    PRODUCTS ||--o{ CART_ITEMS : "is in"
    
    CATEGORIES ||--o{ PRODUCTS : "contains"
    CATEGORIES ||--o{ CATEGORIES : "sub-category of"
    
    PRODUCTS ||--o{ PRODUCT_IMAGES : "has"
    PRODUCTS ||--o{ ORDER_ITEMS : "referenced in"
    PRODUCTS ||--o{ REVIEWS : "receives"
    
    ORDERS ||--o{ ORDER_ITEMS : "includes"
    ORDERS ||--|| PAYMENTS : "paid via"
    
    USERS {
        int user_id PK
        string email
        string password_hash
        enum role
    }
    
    ORDERS {
        int order_id PK
        int user_id FK
        datetime order_date
        enum status
    }

    ORDER_ITEMS {
        int order_item_id PK
        int order_id FK
        int product_id FK
        decimal price_at_purchase
        int quantity
    }
```

## Detailed Diagram Logic
1.  **Normalization Check**: 
    *   `Order_Items` resolves the Many-to-Many relationship between `Orders` and `Products`.
    *   `Users` and `Orders` are strictly linked; we do not store customer info in the order table (redundancy removed), only the `user_id`.
2.  **Constraint Enforcement**:
    *   Foreign Keys will enforce referential integrity (cannot have an order for a non-existent user).
