create DATABASE employee__analysis;
USE employee__analysis;
SELECT DATABASE();

CREATE TABLE employees(
       emp_id INT primary key,
       emp_name VARCHAR (50),
       department_id INT,
       joining_date DATE
);

INSERT INTO employees VALUES
(1, "Amit Sharma", 101, "2021-03-15"),
(2, "Neha Verma", 102, "2020-07-10"),
(3, "Rahul Mehta", 101, "2019-01-25"),
(4, "Pooja Singh", 103, "2022-11-05"),
(5, "Karan Patel", 102, "2018-06-18");

SELECT * FROM employees;

CREATE table DEPARTMENTS (
         department_id INT PRIMARY KEY,
         department_name VARCHAR (50)
);

INSERT INTO DEPARTMENTS VALUES 
(101, "HR"),
(102, "IT"),
(103, "FINANCE");

SELECT * FROM DEPARTMENTS;

SELECT 
     e.emp_name,
     d.department_name
FROM employees e
INNER JOIN departments d
ON e.department_id=d.department_id;

CREATE TABLE salaries (
        emp_id INT,
        salary INT
);

INSERT INTO salaries VALUES
(1,50000),
(2,65000),
(3,72000),
(4,48000),
(5,80000);

SELECT * FROM salaries;

SELECT 
     e.emp_name,
     s.salary
FROM employees e
INNER JOIN salaries s
ON e.emp_id=s.emp_id;

SELECT d.department_name,
     AVG(s.salary) AS avg_salary
FROM employees e
JOIN salaries s ON e.emp_id=s.emp_id
JOIN departments d ON e.department_id=d.department_id
GROUP BY d.department_name;

CREATE TABLE performance(
         emp_id INT,
         rating INT 
);

INSERT INTO performance VALUES
(1,3),
(2,4),
(3,5),
(4,2),
(5,5);

SELECT
     e.emp_name,
     d.department_name,
     s.salary,
     p.rating
FROM employees e
JOIN departments d ON e.department_id = d.department_id
JOIN salaries s ON e.emp_id=s.emp_id
JOIN performance p ON e.emp_id=p.emp_id;

SELECT 
    e.emp_name,
    s.salary,
    p.rating,
    CASE 
        WHEN p.rating >= 4 THEN 'High Performer'
        WHEN p.rating = 3 THEN 'Average Performer'
        ELSE 'Low Performer'
    END AS performance_category
FROM employees e
JOIN salaries s ON e.emp_id = s.emp_id
JOIN performance p ON e.emp_id = p.emp_id;


