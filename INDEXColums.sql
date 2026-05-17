CREATE DATABASE ss07_tsu;
USE ss07_tsu;

CREATE TABLE products (
    product_id VARCHAR(20) PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50) NOT NULL,
    price DECIMAL(15, 2) NOT NULL
);
INSERT INTO products (product_id, product_name, category, price) VALUES
('SP001', 'Điện thoại iPhone 15', 'Điện tử', 22000000.00),
('SP002', 'Laptop Dell XPS', 'Điện tử', 35000000.00),
('SP003', 'Áo sơ mi nam', 'Thời trang', 350000.00),
('SP004', 'Tủ lạnh Samsung', 'Gia dụng', 12000000.00),
('SP005', 'Tai nghe Bluetooth', 'Điện tử', 1500000.00),
('SP006', 'Váy nữ dáng dài', 'Thời trang', 450000.00);

CREATE INDEX idx_category_price ON products(category, price);
SHOW INDEX FROM products;


SELECT * from products;