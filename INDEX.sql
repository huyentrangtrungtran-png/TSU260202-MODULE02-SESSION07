CREATE DATABASE ss07_tsu;
USE ss07_tsu;

CREATE TABLE employees (
    employee_id VARCHAR(20) PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    department VARCHAR(50) NOT NULL,
    salary DECIMAL(15, 2) NOT NULL
);
INSERT INTO employees (employee_id, full_name, department, salary) VALUES
('NV001', 'Nguyễn Văn An', 'Hành chính', 12000000.00),
('NV002', 'Trần Thị Bình', 'Kinh doanh', 15500000.00),
('NV003', 'Lê Hoàng Cường', 'Kỹ thuật', 18000000.00),
('NV004', 'Phạm Minh Đức', 'Kinh doanh', 14000000.00),
('NV005', 'Vũ Thị Em', 'Kế toán', 13500000.00);

CREATE INDEX idx_department ON employees(department);
SHOW INDEX FROM employees;


SELECT * from employees;