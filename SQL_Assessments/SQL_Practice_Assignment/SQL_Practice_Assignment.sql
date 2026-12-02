

CREATE TABLE courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(100),
    duration_months INT,
    course_fee DECIMAL(10,2)
);

CREATE TABLE patients (
    patient_id INT PRIMARY KEY,
    patient_name VARCHAR(100),
    age INT,
    gender VARCHAR(20),
    city VARCHAR(50)
);

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(100),
    department VARCHAR(50),
    salary DECIMAL(10,2)
);

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50),
    price DECIMAL(10,2)
);

CREATE TABLE library_members (
    member_id INT PRIMARY KEY,
    member_name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    phone VARCHAR(20)
);

CREATE TABLE bank_accounts (
    account_id INT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    account_number VARCHAR(20) NOT NULL UNIQUE,
    balance DECIMAL(12,2),
    status VARCHAR(20) DEFAULT 'Active'
);

CREATE TABLE attendance (
    attendance_id INT PRIMARY KEY,
    employee_id INT NOT NULL,
    attendance_percentage DECIMAL(5,2) CHECK (attendance_percentage BETWEEN 0 AND 100),
    attendance_status VARCHAR(20) DEFAULT 'Present'
);

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE
);
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT NOT NULL,
    order_amount DECIMAL(12,2) CHECK (order_amount >= 0),
    order_status VARCHAR(20) DEFAULT 'Pending',
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL UNIQUE,
    location VARCHAR(100)
);
CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    department_id INT NOT NULL,
    salary DECIMAL(12,2) CHECK (salary >= 0),
    employment_status VARCHAR(20) DEFAULT 'Active',
    FOREIGN KEY (department_id) REFERENCES departments(department_id)
);

CREATE TABLE students (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    age INT CHECK (age >= 17)
);
CREATE TABLE courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL UNIQUE,
    duration_months INT CHECK (duration_months > 0)
);
CREATE TABLE enrollments (
    enrollment_id INT PRIMARY KEY,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    enrollment_status VARCHAR(20) DEFAULT 'Active',
    UNIQUE (student_id, course_id),
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (course_id) REFERENCES courses(course_id)
);

INSERT INTO courses (course_id, course_name, duration_months, course_fee) VALUES
(101, 'Python Programming', 6, 25000.00),
(102, 'Data Science', 8, 35000.00),
(103, 'Machine Learning', 10, 45000.00);

INSERT INTO patients (patient_id, patient_name, age, gender, city) VALUES
(201, 'Arun Kumar', 35, 'Male', 'Chennai'),
(202, 'Priya Sharma', 29, 'Female', 'Coimbatore'),
(203, 'Karthik Raj', 42, 'Male', 'Madurai');

INSERT INTO employees (employee_id, employee_name, department, salary) VALUES
(301, 'Meena Krishnan', 'HR', 42000.00),
(302, 'Rahul Kumar', 'IT', 58000.00),
(303, 'Divya Raj', 'Finance', 51000.00);

INSERT INTO bank_accounts (account_id, customer_name, account_number, balance) VALUES
(401, 'Suresh Kumar', 'ACC10001', 25000.00),
(402, 'Anitha Devi', 'ACC10002', 45000.00),
(403, 'Mohan Raj', 'ACC10003', 18000.00);

INSERT INTO students (student_id, student_name, email, age) VALUES
(501, 'Arun Prakash', 'arun@example.com', 20),
(502, 'Kavya Devi', 'kavya@example.com', 19),
(503, 'Rohit Kumar', 'rohit@example.com', 21);
INSERT INTO courses (course_id, course_name, duration_months) VALUES
(601, 'Python Programming', 6),
(602, 'Data Science', 8);
INSERT INTO enrollments (enrollment_id, student_id, course_id) VALUES
(701, 501, 601),
(702, 502, 601),
(703, 503, 602);

SELECT employee_id, employee_name, department
FROM employees
WHERE status = 'Active';

SELECT employee_name, department, salary
FROM employees
WHERE department IN ('IT', 'Finance');

SELECT product_name, price
FROM products
WHERE price BETWEEN 1000 AND 5000;

SELECT customer_id, customer_name
FROM customers
WHERE customer_name LIKE 'A%';

SELECT employee_name, department, salary
FROM employees
WHERE department IN ('IT', 'Finance')
AND salary BETWEEN 50000 AND 80000;

SELECT product_name, category, price
FROM products
WHERE category IN ('Laptop', 'Mobile')
AND product_name LIKE '%Pro%';

SELECT order_id, customer_name, total_amount
FROM orders
WHERE order_year = 2025
AND total_amount BETWEEN 2000 AND 10000;

SELECT customer_id, customer_name, city
FROM customers
WHERE city IN ('Chennai', 'Coimbatore')
AND customer_name LIKE '%a';

SELECT employee_name, department, experience_years, salary
FROM employees
WHERE department IN ('IT', 'Data Science', 'Engineering')
AND experience_years BETWEEN 3 AND 8
AND employee_name LIKE '%a%';

SELECT product_id, product_name, category, price
FROM products
WHERE category IN ('Electronics', 'Accessories', 'Computer')
AND price BETWEEN 2000 AND 50000
AND (product_name LIKE 'Smart%' OR product_name LIKE 'Pro%');

UPDATE patients
SET contact_number = '9876543212'
WHERE patient_id = 1003;

UPDATE employees
SET department = 'Customer Success'
WHERE department = 'Support';

UPDATE products
SET price = price * 1.08
WHERE category = 'Laptop';

UPDATE orders
SET delivery_charge = 75.00
WHERE total_amount BETWEEN 1000.00 AND 5000.00;

UPDATE customers
SET membership = 'Gold',
    discount = 15.00
WHERE total_spent >= 75000.00;

UPDATE books
SET available_copies = 5
WHERE category IN ('Programming', 'Database');

UPDATE employees
SET bonus = salary * 0.10
WHERE experience_years BETWEEN 3 AND 6;

UPDATE flights
SET status = 'Delayed'
WHERE source_city IN ('Chennai', 'Coimbatore')
AND status = 'Scheduled';

UPDATE employees
SET designation = 'Senior Software Engineer',
    salary = salary * 1.12
WHERE designation = 'Software Engineer'
AND experience_years >= 5;

UPDATE inventory
SET stock_quantity = stock_quantity + 20,
    status = 'In Stock'
WHERE category IN ('Electronics', 'Accessories')
AND stock_quantity < 10;

SELECT e.employee_name, d.department_name
FROM employees e
INNER JOIN departments d
ON e.department_id = d.department_id;

SELECT c.customer_name, o.order_id
FROM customers c
LEFT JOIN orders o
ON c.customer_id = o.customer_id;

SELECT department, COUNT(*) AS employee_count
FROM employees
GROUP BY department;

SELECT department, COUNT(*) AS employee_count
FROM employees
GROUP BY department
HAVING COUNT(*) > 2;

SELECT product_name, SUM(amount) AS total_sales
FROM sales
GROUP BY product_name;

SELECT department, ROUND(AVG(salary), 2) AS average_salary
FROM employees
GROUP BY department
HAVING AVG(salary) > 60000;

SELECT e.employee_name, d.department_name
FROM employees e
RIGHT JOIN departments d
ON e.department_id = d.department_id;

SELECT c.customer_name,
       COUNT(o.order_id) AS order_count,
       ROUND(COALESCE(SUM(o.amount), 0), 2) AS total_spending
FROM customers c
LEFT JOIN orders o
ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name;

SELECT d.department_name, SUM(s.amount) AS total_sales
FROM departments d
INNER JOIN employees e ON e.department_id = d.department_id
INNER JOIN sales s ON s.employee_id = e.employee_id
GROUP BY d.department_id, d.department_name
HAVING SUM(s.amount) > 50000;

SELECT c.customer_id, c.customer_name, o.order_id, o.amount
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
UNION
SELECT c.customer_id, c.customer_name, o.order_id, o.amount
FROM customers c
RIGHT JOIN orders o ON c.customer_id = o.customer_id
WHERE c.customer_id IS NULL;
