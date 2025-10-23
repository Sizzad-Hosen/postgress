-- 1️⃣ Create table
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    employee_name VARCHAR(100) NOT NULL,
    department_name VARCHAR(100) NOT NULL,
    hire_date DATE NOT NULL,
    salary INT NOT NULL  -- ✅ salary should be a number, not VARCHAR
);

-- 2️⃣ Insert data
INSERT INTO employees (employee_name, department_name, hire_date, salary)
VALUES 
    ('John Doe', 'Sales', '2022-01-15', 65000),
    ('Jane Smith', 'Marketing', '2021-11-23', 4500),
    ('Emily Johnson', 'IT', '2023-03-10', 5500);

-- 3️⃣ View data
SELECT * FROM employees;

-- 4️⃣ Example 1: Subquery — salary greater than max in IT department
SELECT * 
FROM employees 
WHERE salary > (
    SELECT MAX(salary) 
    FROM employees 
    WHERE department_name = 'IT'
);

-- 5️⃣ Example 2: Scalar subquery — show each employee and total salary sum
SELECT *, (SELECT SUM(salary) FROM employees) AS total_salary 
FROM employees;

-- 6️⃣ Example 3: Scalar subquery only
SELECT COUNT(*) AS total_employees FROM employees;

-- 7️⃣ Example 4: Row subquery — returns one row
SELECT employee_id, employee_name 
FROM employees 
WHERE employee_id = 1;

-- 8️⃣ Example 5: Table subquery — same as example 4 actually
SELECT * 
FROM employees 
WHERE salary > (
    SELECT MAX(salary)
    FROM employees 
    WHERE department_name = 'IT'
);

-- 9️⃣ Example 6: Correlated subquery — compare salary with department average
SELECT employee_name, salary 
FROM employees e 
WHERE salary > (
    SELECT AVG(salary) 
    FROM employees 
    WHERE department_name = e.department_name
);
