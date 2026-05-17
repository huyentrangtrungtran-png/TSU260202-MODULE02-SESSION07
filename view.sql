CREATE DATABASE ss07_tsu;
USE ss07_tsu;

CREATE TABLE students (
    student_id VARCHAR(20) PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    birth_year INT CHECK (birth_year > 1900),
    class_name VARCHAR(50) NOT NULL,
    address VARCHAR(255)
);
INSERT INTO students (student_id, full_name, birth_year, class_name, address) 
VALUES 
('SV001', 'Nguyễn Văn A', 2004, 'CNTT1', 'Hà Nội'),
('SV002', 'Trần Thị B', 2005, 'CNTT2', 'Đà Nẵng'),
('SV003', 'Lê Hoàng C', 2004, 'KTPM1', 'TP.HCM'),
('SV004', 'Phạm Minh D', 2006, 'CNTT1', 'Cần Thơ'),
('SV005', 'Vũ Thị E', 2005, 'KTPM2', 'Hải Phòng');

CREATE VIEW v_student_basic AS
SELECT student_id, full_name, class_name
FROM students;
SELECT * from v_student_basic;