CREATE DATABASE ss07_tsu;
USE ss07_tsu;

-- Tạo bảng khách hàng trước
CREATE TABLE customers (
    customer_id VARCHAR(20) PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL
);

-- Tạo bảng đơn hàng có khóa ngoại liên kết tới bảng khách hàng
CREATE TABLE orders (
    order_id VARCHAR(20) PRIMARY KEY,
    order_date DATE NOT NULL,
    customer_id VARCHAR(20),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

-- Chèn dữ liệu vào bảng khách hàng
INSERT INTO customers (customer_id, customer_name) VALUES
('KH001', 'Nguyễn Văn A'),
('KH002', 'Trần Thị B'),
('KH003', 'Lê Hoàng C');

-- Chèn dữ liệu vào bảng đơn hàng (mã khách hàng phải tồn tại ở bảng trên)
INSERT INTO orders (order_id, order_date, customer_id) VALUES
('DH001', '2026-05-15', 'KH001'),
('DH002', '2026-05-16', 'KH002'),
('DH003', '2026-05-17', 'KH001'),
('DH004', '2026-05-17', 'KH003');


CREATE VIEW v_order_info AS
SELECT 
    o.order_id,
    o.order_date,
    c.customer_name
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id;

SELECT * from v_order_info;