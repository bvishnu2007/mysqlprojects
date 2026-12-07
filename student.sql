 create database student_db;
 use student_db1;se changed
mysql> CREATE TABLE students (
    ->     student_id INT PRIMARY KEY AUTO_INCREMENT,
    ->     student_name VARCHAR(100),
    ->     email VARCHAR(100) UNIQUE,
    ->     department VARCHAR(50),
    ->     age INT,
    ->     marks DECIMAL(5,2)
    -> ); INSERT INTO students (student_name, email, department, age, marks)
    -> VALUES
    -> ('Vishnu', 'vishnu@gmail.com', 'AI & DS', 21, 85.50),
    -> ('Rahul', 'rahul@gmail.com', 'CSE', 22, 90.25),
    -> ('Suresh', 'suresh@gmail.com', 'ECE', 21, 78.50),
    -> ('Pavan', 'pavan@gmail.com', 'IT', 22, 88.75),
    -> ('Kiran', 'kiran@gmail.com', 'AI & DS', 20, 92.00),
    -> ('Arjun', 'arjun@gmail.com', 'CSE', 21, 81.50),
    -> ('Praveen', 'praveen@gmail.com', 'EEE', 22, 75.25),
    -> ('Manoj', 'manoj@gmail.com', 'IT', 20, 89.50),
    -> ('Sanjay', 'sanjay@gmail.com', 'ECE', 21, 95.00),
    -> ('Ramesh', 'ramesh@gmail.com', 'CSE', 22, 80.75);
     SELECT * FROM students;

     =================================================================================

     CREATE DATABASE company_db;
     USE company_db;
     CREATE TABLE employees (
    employee_id INT PRIMARY KEY AUTO_INCREMENT,
    employee_name VARCHAR(100),
    designation VARCHAR(50),
    department VARCHAR(50),
    salary DECIMAL(10,2),
    joining_date DATE
);
INSERT INTO employees (employee_name, designation, department, salary, joining_date)
VALUES
('Rahul', 'Software Developer', 'IT', 45000.00, '2023-01-15'),
('Suresh', 'Manager', 'HR', 65000.00, '2022-05-10'),
('Kiran', 'Java Developer', 'IT', 50000.00, '2023-03-20'),
('Pavan', 'Data Analyst', 'Analytics', 55000.00, '2021-08-12'),
('Arjun', 'Team Leader', 'Development', 70000.00, '2020-06-25'),
('Manoj', 'Accountant', 'Finance', 40000.00, '2022-11-05'),
('Sanjay', 'HR Executive', 'HR', 35000.00, '2024-02-01'),
('Ramesh', 'Project Manager', 'IT', 85000.00, '2019-09-18'),
('Praveen', 'Tester', 'Testing', 42000.00, '2023-07-14'),
('Vijay', 'System Administrator', 'IT', 48000.00, '2022-12-22');
SELECT * FROM employees;

==================================================================================

CREATE DATABASE inventory_db;
USE inventory_db;
CREATE TABLE products (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10,2),
    quantity INT,
    supplier VARCHAR(100)
);
INSERT INTO products (product_name, category, price, quantity, supplier)
VALUES
('Laptop', 'Electronics', 55000.00, 10, 'Dell'),
('Mobile', 'Electronics', 25000.00, 20, 'Samsung'),
('Keyboard', 'Accessories', 1200.00, 30, 'HP'),
('Mouse', 'Accessories', 600.00, 50, 'Logitech'),
('Monitor', 'Electronics', 12000.00, 15, 'LG'),
('Printer', 'Electronics', 8500.00, 8, 'Canon'),
('Chair', 'Furniture', 4500.00, 12, 'Godrej'),
('Table', 'Furniture', 7000.00, 10, 'Woodland'),
('Headphones', 'Accessories', 2000.00, 25, 'Boat'),
('USB Cable', 'Accessories', 250.00, 100, 'Portronics');
SELECT * FROM products;
SELECT product_name, price FROM products;

====================================================================================

USE student_db1;
SELECT * FROM students WHERE marks > 80;
SELECT * FROM students WHERE age BETWEEN 18 AND 22;
SELECT * FROM students WHERE department = 'CSE';
SELECT * FROM students WHERE marks BETWEEN 60 AND 90;
SELECT * FROM students WHERE student_name LIKE 'A%';

====================================================================================

USE company_db;

SELECT * FROM employees WHERE salary > 40000;
SELECT * FROM employees WHERE department = 'IT';
SELECT * FROM employees WHERE salary BETWEEN 30000 AND 60000;
SELECT * FROM employees WHERE department IN ('HR', 'Finance');
SELECT * FROM employees WHERE joining_date > '2024-01-01';

========================================================================================

USE inventory_db;

SELECT * FROM products WHERE price > 1000;
SELECT * FROM products WHERE quantity < 10;
SELECT * FROM products WHERE category IN ('Electronics', 'Furniture');
SELECT * FROM products WHERE product_name LIKE '%Phone%';
SELECT * FROM products WHERE price BETWEEN 500 AND 5000;

==========================================================================================
USE company_db;

SELECT * FROM employees ORDER BY salary ASC;
SELECT * FROM employees ORDER BY salary DESC;
SELECT * FROM employees ORDER BY salary DESC LIMIT 5;
SELECT * FROM employees ORDER BY employee_name ASC;
SELECT * FROM employees ORDER BY joining_date DESC;


===========================================================================================
USE inventory_db;
UPDATE products SET price = price * 1.10;
UPDATE products SET quantity = 50 WHERE product_id = 1;
UPDATE products SET category = 'Electronics' WHERE product_id = 3;
DELETE FROM products WHERE quantity = 0;
SELECT * FROM products ORDER BY price ASC;

=========================================================================================

USE student_db;
UPDATE students SET marks = 95 WHERE student_id = 1;
UPDATE students SET department = 'CSE' WHERE student_id = 2;
DELETE FROM students WHERE student_id = 10;
UPDATE students SET marks = marks + 5;
SELECT * FROM students ORDER BY marks DESC;

=========================================================================================

USE student_db;

SELECT COUNT(*) AS total_students FROM students;
SELECT AVG(marks) AS average_marks FROM students;
SELECT MAX(marks) AS highest_marks FROM students;
SELECT MIN(marks) AS lowest_marks FROM students;
SELECT SUM(marks) AS total_marks FROM students;
SELECT department, COUNT(*) AS total_studentsFROM students GROUP BY department;
SELECT department, AVG(marks) AS average_marksFROM students GROUP BY department;

======================================================================================