CREATE DATABASE practice;
USE practice;
create table employees(
id INT PRIMARY KEY,
first_name VARCHAR(100),
last_name VARCHAR(100),
department VARCHAR(100),
salary INT,
Hire_date DATE
);
-- insert into employees values
INSERT INTO employees (id, first_name, last_name, department, salary, hire_date) VALUES
(1, 'John', 'Smith', 'Sales', 60000, '2019-03-15'),
(2, 'Alice', 'Brown', 'Marketing', 72000, '2021-08-20'),
(3, 'Robert', 'White', 'IT', 90000, '2018-12-05'),
(4, 'Emily', 'Davis', 'Sales', 48000, '2022-04-10'),
(5, 'Michael', 'Johnson', 'Finance', 55000, '2020-10-01'),
(6, 'Sophia', 'Lee', 'IT', 78000, '2023-02-12');

create table departments(
dept_id INT,
dept_name VARCHAR(100),
location VARCHAR(100)
);

INSERT INTO departments (dept_id, dept_name, location) VALUES
(1, 'Sales', 'New York'),
(2, 'Marketing', 'London'),
(3, 'IT', 'Singapore'),
(4, 'Finance', 'Houston');

CREATE table projects(
project_id INT,
project_name VARCHAR(100),
dept_id INT);

INSERT INTO projects (project_id, project_name, dept_id) VALUES
(101, 'Product Launch', 2),
(102, 'Network Upgrade', 3),
(103, 'Q4 Sales Campaign', 1),
(104, 'Audit Review', 4);

select concat(first_name," ",last_name) AS FULL_NAME,department,salary
from employees 
where salary >= (select distinct salary from employees order by salary asc limit 0,1);

-- find Top 2 Earners by Department

SELECT 
    t.department,
    t.first_name,
    t.last_name,
    t.salary
FROM (
    SELECT 
        e.*,
        (
            SELECT COUNT(*) 
            FROM employees e2
            WHERE e2.department = e.department
              AND e2.salary > e.salary
        ) AS higher_count
    FROM employees e
) AS t
WHERE t.higher_count < 2
ORDER BY t.department, t.salary DESC;

select t.department,t.salary,t.first_name,t.last_name from
(select e.*,( SELECT count(*) from employees e2 where e2.department = e.department
and e2.salary > e.salary) AS higher_count from employees e ) as t
where t.higher_count < 2 order by t.department, t.salary desc;

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100)
);

CREATE TABLE regions (
    region_id INT PRIMARY KEY,
    region_name VARCHAR(100)
);

CREATE TABLE sales (
    sale_id INT PRIMARY KEY,
    product_id INT,
    region_id INT,
    quantity INT,
    price DECIMAL(10,2),
    sale_date DATE,
    FOREIGN KEY (product_id) REFERENCES products(product_id),
    FOREIGN KEY (region_id) REFERENCES regions(region_id)
);

INSERT INTO regions VALUES
(1, 'North'),
(2, 'South'),
(3, 'East'),
(4, 'West');

INSERT INTO products VALUES
(1, 'Laptop'),
(2, 'Smartphone'),
(3, 'Headphones'),
(4, 'Monitor'),
(5, 'Router'),
(6, 'Keyboard');

INSERT INTO sales VALUES
(1, 1, 3, 120, 900.00, '2024-01-15'),
(2, 2, 3, 300, 500.00, '2024-02-12'),
(3, 4, 3, 200, 250.00, '2024-03-10'),
(4, 5, 3, 150, 150.00, '2024-03-20'),
(5, 3, 3, 500, 80.00, '2024-04-05'),

(6, 1, 4, 180, 900.00, '2024-01-20'),
(7, 2, 4, 400, 500.00, '2024-02-25'),
(8, 4, 4, 300, 250.00, '2024-03-18'),
(9, 5, 4, 200, 150.00, '2024-04-08'),
(10, 3, 4, 600, 80.00, '2024-04-18'),

(11, 1, 1, 40, 900.00, '2024-01-05'),
(12, 2, 1, 70, 500.00, '2024-02-07'),
(13, 4, 1, 50, 250.00, '2024-03-09'),

(14, 1, 2, 60, 900.00, '2024-01-14'),
(15, 2, 2, 100, 500.00, '2024-02-17'),
(16, 4, 2, 80, 250.00, '2024-03-11');

show databases;
use practice;

SELECT 
    r.region_id,
    p.product_id,
    SUM(s.quantity * s.price) AS revenue
FROM sales s
JOIN regions r ON s.region_id = r.region_id
JOIN products p ON s.product_id = p.product_id
GROUP BY r.region_id, p.product_id
HAVING revenue >= 200000;

# Write ONE SQL query that: Calculates total revenue per product per region
# Finds only the regions with total revenue > 2,000,000 
# Within those regions, selects the top 3 revenue products
SELECT 
    pr.region_name,
    pr.product_name,
    pr.total_revenue AS revenue,
    (
        SELECT COUNT(*)
        FROM (
                SELECT s2.region_id,
                       s2.product_id,
                       SUM(s2.quantity * s2.price) AS total_rev
                FROM sales s2
                GROUP BY s2.region_id, s2.product_id
             ) x
        WHERE x.region_id = pr.region_id
          AND x.total_rev > pr.total_revenue
    ) + 1 AS rank_no
FROM (
        -- Revenue per product per region
        SELECT 
            r.region_id,
            r.region_name,
            p.product_name,
            SUM(s.quantity * s.price) AS total_revenue
        FROM sales s
        JOIN products p ON s.product_id = p.product_id
        JOIN regions r  ON s.region_id = r.region_id
        GROUP BY r.region_id, r.region_name, p.product_name
     ) pr
WHERE 
    (
        -- Filter only top 3 products per region
        SELECT COUNT(*)
        FROM (
                SELECT s2.region_id,
                       s2.product_id,
                       SUM(s2.quantity * s2.price) AS total_rev
                FROM sales s2
                GROUP BY s2.region_id, s2.product_id
             ) x
        WHERE x.region_id = pr.region_id
          AND x.total_rev > pr.total_revenue
    ) < 3
ORDER BY 
    pr.region_name,
    revenue DESC;

select * from employees;
select * from departments;

select first_name, last_name, salary
FROM employees where salary > 50000;

select * from employees
order by hire_date desc;

select count(*) as emp_count, department 
from employees
group by department;

select distinct dept_name 
FROM departments
order by dept_name;

select concat(first_name," ",last_name) AS full_name ,department
from employees 
where department = 'sales' AND salary >= 60000;


select concat(first_name," ",last_name) AS full_name ,department, location
from employees join departments on department = dept_name
where location = 'New York';

select first_name, last_name, department, salary 
from employees
order by department asc ,salary desc;

select first_name, last_name, salary
from employees
where salary >(select avg(salary) from employees) limit 3;

select concat(first_name," ",last_name) AS full_name ,department, location
from employees join departments on department = dept_name
where location in ('New York','chicago'); 

use practice;
select d.dept_name,d.location, sum(e.salary) as total_salary_exp, 
count(*) as total_employees,
AVG(e.salary)as avg_salary
from employees e 
join departments d
on e.department = d.dept_name
group by d.dept_name, d.location
having avg_salary > (select avg(salary)from employees);

# gpt version

SELECT 
    d.dept_name,
    d.location,
    SUM(e.salary) AS total_salary_expense,
    COUNT(*) AS employee_count,
    AVG(e.salary) AS avg_dept_salary
FROM employees e
JOIN departments d 
    ON e.department = d.dept_name
GROUP BY d.dept_name, d.location
HAVING AVG(e.salary) > (
        SELECT AVG(salary) 
        FROM employees
    );
    
-- Write a query that returns each employee’s name, department, and salary,
-- and also shows the average salary of their department in another column,
-- but only include employees whose salary is below their own department’s average.

SELECT e.first_name, e.last_name, e.department, e.salary,
(select avg(e2.salary) from employees e2 where e2.department = e.department) as avg_dept_salary
from employees e
where e.salary < (select avg(e3.salary) from employees e3 where e3.department = e.department);

SELECT 
    e.first_name,
    e.last_name,
    e.department,
    e.salary,
    (
        SELECT AVG(e2.salary)
        FROM employees e2
        WHERE e2.department = e.department
    ) AS dept_avg_salary
FROM employees e
WHERE e.salary < (
    SELECT AVG(e3.salary)
    FROM employees e3
    WHERE e3.department = e.department
);

USE PRACTICE;
-- List each department, its total salary, and number of employees,
-- but only include departments where total salary > 150,000.

select department, 
count(*) as total_employees,
sum(salary) as total_salary
FROM employees join departments on department = dept_name
group by department
having total_salary > 150000;

-- Find all employees who earn more than the average salary of their department.

SELECT 
    e.first_name,
    e.last_name,
    e.department,
    e.salary,
    (
        SELECT AVG(e2.salary)
        FROM employees e2
        WHERE e2.department = e.department
    ) AS dept_avg_salary
FROM employees e
WHERE e.salary > (
    SELECT AVG(e3.salary)
    FROM employees e3
    WHERE e3.department = e.department
);

-- gpt version
SELECT e.first_name, 
       e.last_name, 
       e.department, 
       e.salary, 
       d.dept_avg_salary
FROM employees e
JOIN (
    SELECT department, AVG(salary) AS dept_avg_salary
    FROM employees
    GROUP BY department
) d ON e.department = d.department
WHERE e.salary > d.dept_avg_salary;

-- Find departments where the total salary of employees exceeds 
-- the overall company average salary per department.

SELECT d.department,
       d.department_salary,
       COUNT(*) AS num_employees
FROM employees e
JOIN (
    SELECT department, SUM(salary) AS department_salary
    FROM employees
    GROUP BY department
) d ON e.department = d.department
GROUP BY d.department, d.department_salary
HAVING d.department_salary > (
    SELECT AVG(department_salary) 
    FROM (
        SELECT SUM(salary) AS department_salary
        FROM employees
        GROUP BY department
    ) dept_totals
);

# gpt version
-- Step 1: Compute total salary per department
WITH dept_totals AS (
    SELECT department,
           SUM(salary) AS department_salary,
           COUNT(*) AS num_employees
    FROM employees
    GROUP BY department
)

-- Step 2: Filter departments whose total exceeds the average of all departments
SELECT department,
       department_salary,
       num_employees
FROM dept_totals
WHERE department_salary > (
    SELECT AVG(department_salary) 
    FROM dept_totals
)
ORDER BY department_salary DESC;

-- Top 2 Employees by Salary per Department (No Window Functions)

SELECT e.department,
       e.first_name,
       e.last_name,
       e.salary
FROM employees e
WHERE (
    SELECT COUNT(*) 
    FROM employees e2
    WHERE e2.department = e.department
      AND e2.salary > e.salary
) < 2
ORDER BY e.department, e.salary DESC;

-- gpt version
 
SELECT department,
       first_name,
       last_name,
       salary
FROM (
    SELECT *,
           RANK() OVER (PARTITION BY department ORDER BY salary DESC) AS salary_rank
    FROM employees
) ranked_employees
WHERE salary_rank <= 2
ORDER BY department, salary DESC;

SELECT department,
       first_name,
       last_name,
       salary
FROM (
    SELECT *,
           DENSE_RANK() OVER (PARTITION BY department ORDER BY salary DESC) AS salary_rank
    FROM employees
) ranked_employees
WHERE salary_rank <= 2
ORDER BY department, salary DESC;

-- Products
CREATE TABLE Product (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(50)
);

INSERT INTO product (product_id, product_name) VALUES
(1, 'Laptop'),
(2, 'Phone'),
(3, 'Monitor'),
(4, 'Router');

-- Regions
CREATE TABLE region (
    region_id INT PRIMARY KEY,
    region_name VARCHAR(50)
);

INSERT INTO region (region_id, region_name) VALUES
(1, 'East'),
(2, 'West'),
(3, 'South'),
(4, 'North');

-- Sales
CREATE TABLE sale (
    sale_id INT PRIMARY KEY,
    product_id INT,
    region_id INT,
    quantity INT,
    price DECIMAL(10,2),
    sale_date DATE,
    FOREIGN KEY (product_id) REFERENCES products(product_id),
    FOREIGN KEY (region_id) REFERENCES regions(region_id)
);

INSERT INTO sale (sale_id, product_id, region_id, quantity, price, sale_date) VALUES
(101, 1, 1, 50, 1500.00, '2025-01-15'),
(102, 2, 1, 100, 650.00, '2025-02-10'),
(103, 3, 1, 30, 1000.00, '2025-03-05'),
(104, 2, 2, 120, 650.00, '2025-01-20'),
(105, 1, 2, 70, 1500.00, '2025-02-18'),
(106, 4, 2, 50, 400.00, '2025-03-10'),
(107, 1, 3, 20, 1500.00, '2025-01-25'),
(108, 3, 3, 25, 1000.00, '2025-02-14'),
(109, 2, 4, 60, 650.00, '2025-01-30'),
(110, 4, 4, 40, 400.00, '2025-03-12');


-- Step 1: Compute total revenue per product per region
WITH product_region_revenue AS (
    SELECT 
        s.region_id,
        r.region_name,
        s.product_id,
        p.product_name,
        SUM(s.quantity * s.price) AS revenue
    FROM sales s
    JOIN products p ON s.product_id = p.product_id
    JOIN regions r ON s.region_id = r.region_id
    GROUP BY s.region_id, r.region_name, s.product_id, p.product_name
),

-- Step 2: Compute total revenue per region
region_totals AS (
    SELECT 
        region_id,
        SUM(revenue) AS total_region_revenue
    FROM product_region_revenue
    GROUP BY region_id
    HAVING SUM(revenue) > 200000
)

-- Step 3: Select top 3 products per high-revenue region
SELECT pr.region_name,
       pr.product_name,
       pr.revenue
FROM product_region_revenue pr
JOIN region_totals rt ON pr.region_id = rt.region_id
WHERE (
    SELECT COUNT(*) 
    FROM product_region_revenue pr2
    WHERE pr2.region_id = pr.region_id
      AND pr2.revenue > pr.revenue
) < 3
ORDER BY pr.region_name, pr.revenue DESC;

-- usinf window function

-- Step 1: Compute total revenue per product per region
WITH product_region_revenue AS (
    SELECT 
        s.region_id,
        r.region_name,
        s.product_id,
        p.product_name,
        SUM(s.quantity * s.price) AS revenue
    FROM sales s
    JOIN products p ON s.product_id = p.product_id
    JOIN regions r ON s.region_id = r.region_id
    GROUP BY s.region_id, r.region_name, s.product_id, p.product_name
),

-- Step 2: Compute total revenue per region
region_totals AS (
    SELECT 
        region_id,
        SUM(revenue) AS total_region_revenue
    FROM product_region_revenue
    GROUP BY region_id
    HAVING SUM(revenue) > 200000
)

-- Step 3: Assign ranks using window function
SELECT region_name,
       product_name,
       revenue
FROM (
    SELECT pr.*,
           RANK() OVER (PARTITION BY pr.region_id ORDER BY pr.revenue DESC) AS revenue_rank
    FROM product_region_revenue pr
    JOIN region_totals rt ON pr.region_id = rt.region_id
) ranked_products
WHERE revenue_rank <= 3
ORDER BY region_name, revenue DESC;
 









 