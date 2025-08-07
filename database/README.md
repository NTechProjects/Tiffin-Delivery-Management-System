# Database Schema - Tiffin Delivery & Management System

## Database Name
`tiffin_management_db`

## Description
This database supports the backend for the Tiffin Delivery and Management System. It manages users, orders, payments, menus, feedback, and cart functionality.

## Tables
- `users`: Stores customer and admin details.
- `tiffin`: Information about available tiffins.
- `orders`: Stores order history.
- `payment`: Stores payment transactions.
- `menu`: Day-wise meal menu.
- `feedback`: Customer reviews and ratings.
- `cart`: Temporary user cart before placing order.

## Relationships
- `orders.customer_id` → `users.id`
- `orders.tiffin_id` → `tiffin.id`
- `payment.order_id` → `orders.order_id`
- `feedback.order_id` → `orders.order_id`
- `cart.customer_id` → `users.id`
- `cart.tiffin_id` → `tiffin.id`

## Usage
To set up the database:

1. Create the database:
    ```sql
    CREATE DATABASE tiffin_management_db;
    USE tiffin_management_db;
    ```

2. Run the script:
    ```bash
    source database/schema.sql
    ```

## Sample Admin User (optional)
```sql
INSERT INTO users (name, email, password, mobile_no, address, role)
VALUES ('Admin User', 'admin@tiffin.com', 'admin123', '9999999999', 'Office HQ', 'admin');
