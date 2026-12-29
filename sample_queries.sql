-- Sample SQL Queries

-- 1. Basic SELECT query
SELECT * FROM users;

-- 2. SELECT with WHERE clause
SELECT id, name, email FROM users WHERE status = 'active';

-- 3. SELECT with AND/OR conditions
SELECT name, age FROM employees WHERE age > 30 AND department = 'Engineering';

-- 4. SELECT with ORDER BY
SELECT name, salary FROM employees ORDER BY salary DESC;

-- 5. SELECT with LIMIT
SELECT * FROM orders LIMIT 10;

-- 6. SELECT with aggregate functions
SELECT COUNT(*) as total_users, AVG(age) as average_age FROM users;

-- 7. SELECT with GROUP BY
SELECT department, COUNT(*) as employee_count, AVG(salary) as avg_salary
FROM employees
GROUP BY department;

-- 8. SELECT with JOIN
SELECT u.name, o.order_id, o.order_date
FROM users u
INNER JOIN orders o ON u.id = o.user_id;

-- 9. SELECT with LEFT JOIN
SELECT u.name, COUNT(o.id) as order_count
FROM users u
LEFT JOIN orders o ON u.id = o.user_id
GROUP BY u.id, u.name;

-- 10. SELECT with DISTINCT
SELECT DISTINCT department FROM employees;

-- 11. SELECT with LIKE pattern matching
SELECT * FROM users WHERE email LIKE '%@gmail.com';

-- 12. INSERT single row
INSERT INTO users (name, email, status) VALUES ('John Doe', 'john@example.com', 'active');

-- 13. INSERT multiple rows
INSERT INTO users (name, email, status) VALUES
  ('Jane Smith', 'jane@example.com', 'active'),
  ('Bob Johnson', 'bob@example.com', 'inactive');

-- 14. UPDATE query
UPDATE employees SET salary = 75000 WHERE id = 5;

-- 15. UPDATE with condition
UPDATE orders SET status = 'shipped' WHERE order_date < '2026-01-01';

-- 16. DELETE query
DELETE FROM users WHERE status = 'inactive' AND last_login < '2025-12-01';

-- 17. SELECT with CASE statement
SELECT name,
  CASE
    WHEN salary > 100000 THEN 'Senior'
    WHEN salary > 75000 THEN 'Mid-level'
    ELSE 'Junior'
  END as level
FROM employees;

-- 18. SELECT with subquery
SELECT name FROM employees WHERE salary > (SELECT AVG(salary) FROM employees);

-- 19. SELECT with HAVING clause
SELECT department, COUNT(*) as count
FROM employees
GROUP BY department
HAVING COUNT(*) > 5;

-- 20. UNION query
SELECT name FROM employees WHERE department = 'Sales'
UNION
SELECT name FROM employees WHERE department = 'Marketing';
