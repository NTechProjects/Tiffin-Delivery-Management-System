-- DATABASE: tiffin_management_db

-- Table: users
CREATE TABLE users (
    id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(254) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    mobile_no VARCHAR(15) UNIQUE,
    address VARCHAR(255),
    role ENUM('admin', 'customer') NOT NULL DEFAULT 'customer'
);

-- Table: tiffin
CREATE TABLE tiffin (
    id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    type VARCHAR(20),
    description TEXT,
    price DECIMAL(10, 2)
);

-- Table: orders
CREATE TABLE orders (
    order_id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    customer_id INT,
    tiffin_id INT,
    order_amount DECIMAL(10, 2),
    order_datetime DATETIME,
    delivery_datetime DATETIME,
    delivery_status INT,
    FOREIGN KEY (customer_id) REFERENCES users(id),
    FOREIGN KEY (tiffin_id) REFERENCES tiffin(id)
);

-- Table: payment
CREATE TABLE payment (
    payment_id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    order_id INT,
    transaction_id INT,
    payment_method VARCHAR(20),
    amount_paid DECIMAL(10, 2),
    payment_datetime DATETIME,
    payment_status INT,
    FOREIGN KEY (order_id) REFERENCES orders(order_id)
);

-- Table: menu
CREATE TABLE menu (
    menu_id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    day VARCHAR(15),
    menu_description VARCHAR(100),
    image BLOB,
    menu_status INT
);

-- Table: feedback
CREATE TABLE feedback (
    feedback_id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    order_id INT,
    rating INT,
    comment TEXT,
    feedback_date DATE,
    FOREIGN KEY (order_id) REFERENCES orders(order_id)
);

-- Table: cart
CREATE TABLE cart (
    id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NOT NULL,
    tiffin_id INT NOT NULL,
    quantity INT NOT NULL,
    added_at TIMESTAMP,
    FOREIGN KEY (customer_id) REFERENCES users(id),
    FOREIGN KEY (tiffin_id) REFERENCES tiffin(id)
);
