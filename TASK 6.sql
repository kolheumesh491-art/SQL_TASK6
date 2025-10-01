CREATE DATABASE DAY6;
USE  DAY6;
-- Departments
CREATE TABLE department (
  dept_id INT PRIMARY KEY,
  name VARCHAR(50)
);

INSERT INTO department VALUES
(1,'Sales'), (2,'Engineering'), (3,'HR');

-- Employees
CREATE TABLE employee (
  emp_id INT PRIMARY KEY,
  name VARCHAR(50),
  dept_id INT,
  salary DECIMAL(10,2),
  hire_date DATE,
  FOREIGN KEY (dept_id) REFERENCES department(dept_id)
);

INSERT INTO employee VALUES
(101,'Alice',1,70000,'2020-03-01'),
(102,'Bob',1,60000,'2019-07-15'),
(103,'Carol',2,95000,'2018-02-20'),
(104,'Dave',2,88000,'2021-11-10'),
(105,'Eve',3,50000,'2022-01-05');

-- Products and Orders (for IN / EXISTS examples)
CREATE TABLE product (
  product_id INT PRIMARY KEY,
  name VARCHAR(50),
  price DECIMAL(8,2)
);

INSERT INTO product VALUES
(201,'Widget',25.00),
(202,'Gadget',45.00),
(203,'Thingamajig',100.00);

CREATE TABLE orders (
  order_id INT PRIMARY KEY,
  customer VARCHAR(50),
  product_id INT,
  qty INT,
  order_date DATE,
  FOREIGN KEY (product_id) REFERENCES product(product_id)
);

INSERT INTO orders VALUES
(301,'Kumar',201,2,'2024-09-10'),
(302,'Anita',202,1,'2024-09-11'),
(303,'Kumar',203,1,'2024-09-12');

SELECT e.emp_id, e.name, e.salary, e.dept_id
FROM employee e
WHERE e.salary > (
  SELECT AVG(salary)
  FROM employee x
  WHERE x.dept_id = e.dept_id
);

SELECT p.product_id, p.name
FROM product p
WHERE EXISTS (
  SELECT 1 FROM orders o WHERE o.product_id = p.product_id
);

SELECT DISTINCT o.customer
FROM orders o
WHERE o.product_id IN (
  SELECT P.product_id FROM product p WHERE P.price > 40
);
SELECT dept_id, name
FROM department
WHERE dept_id NOT IN (SELECT dept_id FROM employee);