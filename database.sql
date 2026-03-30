CREATE DATABASE IF NOT EXISTS ecommerce_db;
USE ecommerce_db;

CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    is_admin TINYINT(1) DEFAULT 0
);

CREATE TABLE categories (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL
);

CREATE TABLE products (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    price DECIMAL(10, 2) NOT NULL,
    image VARCHAR(255),
    category_id INT,
    FOREIGN KEY (category_id) REFERENCES categories(id)
);

CREATE TABLE orders (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    total_amount DECIMAL(10, 2) NOT NULL,
    order_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id)
);

CREATE TABLE order_items (
    id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT NOT NULL,
    price DECIMAL(10, 2) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(id),
    FOREIGN KEY (product_id) REFERENCES products(id)
);

-- Insert dummy data
INSERT INTO categories (name) VALUES ('Electronics'), ('Clothing'), ('Home & Garden'), ('Books');

INSERT INTO products (name, description, price, image, category_id) VALUES
('Smartphone X', 'Latest smartphone with high-end features', 699.99, 'https://images.unsplash.com/photo-1511707171634-5f897ff02aa9?w=500&auto=format&fit=crop&q=60&ixlib=rb-4.0.3', 1),
('Laptop Pro', 'Powerful laptop for professionals', 1299.50, 'https://images.unsplash.com/photo-1496181133206-80ce9b88a853?w=500&auto=format&fit=crop&q=60&ixlib=rb-4.0.3', 1),
('Men\'s T-Shirt', 'Comfortable cotton t-shirt', 19.99, 'https://images.unsplash.com/photo-1521572163474-6864f9cf17ab?w=500&auto=format&fit=crop&q=60&ixlib=rb-4.0.3', 2),
('Women\'s Jeans', 'Stylish denim jeans', 49.99, 'https://images.unsplash.com/photo-1541099649105-f69ad21f3246?w=500&auto=format&fit=crop&q=60&ixlib=rb-4.0.3', 2),
('Coffee Maker', 'Automatic coffee maker with timer', 89.99, 'https://images.unsplash.com/photo-1517668808822-9ebb02f2a0e6?w=500&auto=format&fit=crop&q=60&ixlib=rb-4.0.3', 3),
('Office Chair', 'Ergonomic office chair', 150.00, 'https://images.unsplash.com/photo-1505797149-43b0ad766a6b?w=500&auto=format&fit=crop&q=60&ixlib=rb-4.0.3', 3),
('Java Programming Book', 'Comprehensive guide to Java programming', 35.00, 'https://images.unsplash.com/photo-1589998059171-988d887df646?w=500&auto=format&fit=crop&q=60&ixlib=rb-4.0.3', 4),
('Science Fiction Novel', 'Bestselling sci-fi novel', 15.99, 'https://images.unsplash.com/photo-1614544048536-0d28caf77f41?w=500&auto=format&fit=crop&q=60&ixlib=rb-4.0.3', 4);

-- Insert test accounts (passwords are 'admin123' and 'user123' respectively)
INSERT INTO users (name, email, password, is_admin) VALUES 
('System Admin', 'admin@eshop.com', '240be518fabd2724ddb6f0403f3d5dc2e290b39619150171759e3a9dc6312a02', 1),
('John Doe', 'user@eshop.com', '0b14d501a594442a01c6859541bcb3e8164d183d32937b851835442f69d5c94e', 0);
