# Step 1: Requirements Analysis & Scope Definition

## Project Overview
Design and implement an industry-grade MySQL database for a detailed E-Commerce application. The project focuses solely on the database layer (Backend/DB Logic), covering schema design, data integrity, transactions, and performance optimization.

## Core Features (Functional Requirements)
1.  **User Management**: Registration, Login, Role-based access (Customer, Admin).
2.  **Product Catalog**: Hierarchical categories, Product details, Inventory (Stock) management.
3.  **Shopping Cart**: Persistent cart for users, Managing cart items.
4.  **Order Processing**: Order placement, Order status tracking, Order items retention.
5.  **Payments**: Payment records and status tracking.
6.  **Reviews & Ratings**: User feedback on products.

## Scope (Non-Functional & Constraints)
*   **Database Engine**: MySQL.
*   **Interface**: SQL Scripts only (No Frontend/Backend App code).
*   **Normalization**: Up to 3rd Normal Form (3NF).
*   **Data Integrity**: Use of Foreign Keys, Constraints (NOT NULL, UNIQUE, CHECK).
*   **Transactions**: ACID properties for critical actions (e.g., Placing Order).
*   **Performance**: Indexing and optimized queries.

## Entities (Preliminary List)
*   `Users`
*   `Roles`
*   `Addresses`
*   `Categories`
*   `Products`
*   `Product_Images`
*   `Cart`
*   `Cart_Items`
*   `Orders`
*   `Order_Items`
*   `Payments`
*   `Reviews`

## Deliverables
*   ER Diagram (Step 3).
*   SQL Scripts for Schema Creation.
*   SQL Scripts for Stored Procedures, Triggers, and Views.
*   Documentation of design choices.
