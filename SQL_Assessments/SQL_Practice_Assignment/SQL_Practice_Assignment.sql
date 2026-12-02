-- MySQL 8.0+ solutions for the 45 questions in the assignment.
-- Run CREATE TABLE questions before their dependent INSERT statements.
\n\n-- Question 1\nCREATE TABLE courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(100),
    duration_months INT,
    course_fee DECIMAL(10,2)
);\n\n-- Question 2\nCREATE TABLE patients (
    patient_id INT PRIMARY KEY,
    patient_name VARCHAR(100),
    age INT,
    gender VARCHAR(20),
    city VARCHAR(50)
);\n\n-- Question 3\nCREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(100),
    department VARCHAR(50),
    salary DECIMAL(10,2)
);\n\n-- Question 4\nCREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50),
    price DECIMAL(10,2)
);\n\n-- Question 5\nCREATE TABLE library_members (
    member_id INT PRIMARY KEY,
    member_name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    phone VARCHAR(20)
);\n\n-- Question 6\nCREATE TABLE bank_accounts (
    account_id INT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    account_number VARCHAR(20) NOT NULL UNIQUE,
    balance DECIMAL(12,2),
    status VARCHAR(20) DEFAULT 'Active'
);\n\n-- Question 7\nCREATE TABLE attendance (
    attendance_id INT PRIMARY KEY,
    employee_id INT NOT NULL,
    attendance_percentage DECIMAL(5,2) CHECK (attendance_percentage BETWEEN 0 AND 100),
    attendance_status VARCHAR(20) DEFAULT 'Present'
);\n\n-- Question 8\nCREATE TABLE customers (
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
);\n\n-- Question 9\nCREATE TABLE departments (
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
);\n\n-- Question 10\nCREATE TABLE students (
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
);\n\n-- Question 11\nINSERT INTO courses (course_id, course_name, duration_months, course_fee) VALUES
(101, 'Python Programming', 6, 25000.00),
(102, 'Data Science', 8, 35000.00),
(103, 'Machine Learning', 10, 45000.00);\n\n-- Question 12\nINSERT INTO patients (patient_id, patient_name, age, gender, city) VALUES
(201, 'Arun Kumar', 35, 'Male', 'Chennai'),
(202, 'Priya Sharma', 29, 'Female', 'Coimbatore'),
(203, 'Karthik Raj', 42, 'Male', 'Madurai');\n\n-- Question 13\nINSERT INTO employees (employee_id, employee_name, department, salary) VALUES
(301, 'Meena Krishnan', 'HR', 42000.00),
(302, 'Rahul Kumar', 'IT', 58000.00),
(303, 'Divya Raj', 'Finance', 51000.00);\n\n-- Question 14\nINSERT INTO bank_accounts (account_id, customer_name, account_number, balance) VALUES
(401, 'Suresh Kumar', 'ACC10001', 25000.00),
(402, 'Anitha Devi', 'ACC10002', 45000.00),
(403, 'Mohan Raj', 'ACC10003', 18000.00);\n\n-- Question 15\nINSERT INTO students (student_id, student_name, email, age) VALUES
(501, 'Arun Prakash', 'arun@example.com', 20),
(502, 'Kavya Devi', 'kavya@example.com', 19),
(503, 'Rohit Kumar', 'rohit@example.com', 21);
INSERT INTO courses (course_id, course_name, duration_months) VALUES
(601, 'Python Programming', 6),
(602, 'Data Science', 8);
INSERT INTO enrollments (enrollment_id, student_id, course_id) VALUES
(701, 501, 601),
(702, 502, 601),
(703, 503, 602);\n\n-- Question 16\nSELECT employee_id, employee_name, department
FROM employees
WHERE status = 'Active';\n\n-- Question 17\nSELECT employee_name, department, salary
FROM employees
WHERE department IN ('IT', 'Finance');\n\n-- Question 18\nSELECT product_name, price
FROM products
WHERE price BETWEEN 1000 AND 5000;\n\n-- Question 19\nSELECT customer_id, customer_name
FROM customers
WHERE customer_name LIKE 'A%';\n\n-- Question 20\nSELECT employee_name, department, salary
FROM employees
WHERE department IN ('IT', 'Finance')
AND salary BETWEEN 50000 AND 80000;\n\n-- Question 21\nSELECT product_name, category, price
FROM products
WHERE category IN ('Laptop', 'Mobile')
AND product_name LIKE '%Pro%';\n\n-- Question 22\nSELECT order_id, customer_name, total_amount
FROM orders
WHERE order_year = 2025
AND total_amount BETWEEN 2000 AND 10000;\n\n-- Question 23\nSELECT customer_id, customer_name, city
FROM customers
WHERE city IN ('Chennai', 'Coimbatore')
AND customer_name LIKE '%a';\n\n-- Question 24\nSELECT employee_name, department, experience_years, salary
FROM employees
WHERE department IN ('IT', 'Data Science', 'Engineering')
AND experience_years BETWEEN 3 AND 8
AND employee_name LIKE '%a%';\n\n-- Question 25\nSELECT product_id, product_name, category, price
FROM products
WHERE category IN ('Electronics', 'Accessories', 'Computer')
AND price BETWEEN 2000 AND 50000
AND (product_name LIKE 'Smart%' OR product_name LIKE 'Pro%');\n\n-- Question 26\nUPDATE patients
SET contact_number = '9876543212'
WHERE patient_id = 1003;\n\n-- Question 27\nUPDATE employees
SET department = 'Customer Success'
WHERE department = 'Support';\n\n-- Question 28\nUPDATE products
SET price = price * 1.08
WHERE category = 'Laptop';\n\n-- Question 29\nUPDATE orders
SET delivery_charge = 75.00
WHERE total_amount BETWEEN 1000.00 AND 5000.00;\n\n-- Question 30\nUPDATE customers
SET membership = 'Gold',
    discount = 15.00
WHERE total_spent >= 75000.00;\n\n-- Question 31\nUPDATE books
SET available_copies = 5
WHERE category IN ('Programming', 'Database');\n\n-- Question 32\nUPDATE employees
SET bonus = salary * 0.10
WHERE experience_years BETWEEN 3 AND 6;\n\n-- Question 33\nUPDATE flights
SET status = 'Delayed'
WHERE source_city IN ('Chennai', 'Coimbatore')
AND status = 'Scheduled';\n\n-- Question 34\nUPDATE employees
SET designation = 'Senior Software Engineer',
    salary = salary * 1.12
WHERE designation = 'Software Engineer'
AND experience_years >= 5;\n\n-- Question 35\nUPDATE inventory
SET stock_quantity = stock_quantity + 20,
    status = 'In Stock'
WHERE category IN ('Electronics', 'Accessories')
AND stock_quantity < 10;\n\n-- Question 36\nSELECT e.employee_name, d.department_name
FROM employees e
INNER JOIN departments d
ON e.department_id = d.department_id;\n\n-- Question 37\nSELECT c.customer_name, o.order_id
FROM customers c
LEFT JOIN orders o
ON c.customer_id = o.customer_id;\n\n-- Question 38\nSELECT department, COUNT(*) AS employee_count
FROM employees
GROUP BY department;\n\n-- Question 39\nSELECT department, COUNT(*) AS employee_count
FROM employees
GROUP BY department
HAVING COUNT(*) > 2;\n\n-- Question 40\nSELECT product_name, SUM(amount) AS total_sales
FROM sales
GROUP BY product_name;\n\n-- Question 41\nSELECT department, ROUND(AVG(salary), 2) AS average_salary
FROM employees
GROUP BY department
HAVING AVG(salary) > 60000;\n\n-- Question 42\nSELECT e.employee_name, d.department_name
FROM employees e
RIGHT JOIN departments d
ON e.department_id = d.department_id;\n\n-- Question 43\nSELECT c.customer_name,
       COUNT(o.order_id) AS order_count,
       ROUND(COALESCE(SUM(o.amount), 0), 2) AS total_spending
FROM customers c
LEFT JOIN orders o
ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name;\n\n-- Question 44\nSELECT d.department_name, SUM(s.amount) AS total_sales
FROM departments d
INNER JOIN employees e ON e.department_id = d.department_id
INNER JOIN sales s ON s.employee_id = e.employee_id
GROUP BY d.department_id, d.department_name
HAVING SUM(s.amount) > 50000;\n\n-- Question 45\nSELECT c.customer_id, c.customer_name, o.order_id, o.amount
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
UNION
SELECT c.customer_id, c.customer_name, o.order_id, o.amount
FROM customers c
RIGHT JOIN orders o ON c.customer_id = o.customer_id
WHERE c.customer_id IS NULL;
