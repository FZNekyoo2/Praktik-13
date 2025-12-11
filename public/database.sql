-- Script SQL untuk membuat database dan tabel produk

-- 1. Buat database
CREATE DATABASE IF NOT EXISTS product_db;

-- 2. Gunakan database
USE product_db;

-- 3. Buat tabel products
CREATE TABLE IF NOT EXISTS products (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    price DECIMAL(10, 2) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- 4. Insert data contoh (opsional)
INSERT INTO products (name, price) VALUES
('Laptop', 15000000.00),
('Mouse', 150000.00),
('Keyboard', 500000.00),
('Monitor', 2500000.00);
