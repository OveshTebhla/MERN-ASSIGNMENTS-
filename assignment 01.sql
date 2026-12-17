CREATE DATABASE mern_web_db;
USE mern_web_db;
CREATE TABLE departments(
department_id INT PRIMARY KEY AUTO_INCREMENT,
department_name VARCHAR(50) UNIQUE NOT NULL,
location VARCHAR(50) NOT NULL
);

SHOW TABLES;

CREATE TABLE users(
    id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(15) UNIQUE,
    city VARCHAR(50) NOT NULL,
    role ENUM('ADMIN','STAFF') DEFAULT 'STAFF',
    is_active BOOLEAN DEFAULT TRUE,
    department_id INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_department FOREIGN KEY (department_id)
    REFERENCES departments(department_id)
);

INSERT INTO departments VALUES(1,'IT','PUNE');
INSERT INTO departments VALUES(2,'HR','MUMBAI');
INSERT INTO departments VALUES(3,'FINANCE','NASHIK');
INSERT INTO departments VALUES(4,'MARKETING','NAGPUR');
INSERT INTO departments VALUES(5,'SALES','KOLHAPUR');

SELECT*FROM departments;

INSERT INTO users(first_name,last_name,email,phone,city,role,is_active,department_id)
VALUES('RAHUL','PATIL','rahulpatil@gmail.com','900000001','PUNE','ADMIN',DEFAULT,1);

INSERT INTO users(first_name,last_name,email,phone,city,role,is_active,department_id)
VALUES('PRIYA','SHARMA','priya@gmail.com','900000002','MUMBAI','STAFF',DEFAULT,2),
 ('AMIT','DESHMUKH','amit@gmail.com','900000003','PUNE','STAFF',DEFAULT,1),
('ROHAN','SHINDE','rohan@gmail.com','900000005','MUMBAI','ADMIN',DEFAULT,2),
('NEHA','PAWAR','neha@gmail.com','900000006','PUNE','STAFF',DEFAULT,1),
('AKASH','KADAM','akash@gmail.com','900000007','NAGPUR','STAFF',DEFAULT,4),
('ADITYA','MOORE','aditya@gmail.com','900000008','KOLHAPUR','STAFF',DEFAULT,5),
('POOJA','JADHAV','pooja@gmail.com','900000009','PUNE','STAFF',DEFAULT,1),
('SAKSHI','KULKARNI','sakshi@gmail.com','900000010','KOLHAPUR','ADMIN',DEFAULT,5);
SELECT*FROM users; 

SELECT*FROM departments d
JOIN users u
WHERE d.department_id=u.department_id;

SELECT first_name,last_name,email,phone
FROM users;

SELECT*FROM users
WHERE city='PUNE';

SELECT*FROM users
WHERE is_active=1 AND role='STAFF' AND city='PUNE';

SELECT*FROM users
WHERE city='MUMBAI' OR city='NASHIK';

SELECT*FROM users
ORDER BY first_name;

SELECT first_name,last_name,department_name
FROM departments d
JOIN users u
WHERE d.department_id=u.department_id;

SELECT first_name,last_name,email
FROM users u
JOIN departments d
WHERE u.department_id=d.department_id
AND d.department_name = 'IT';

SELECT first_name, last_name,location
FROM users u
JOIN departments d
WHERE u.department_id = d.department_id
AND d.location = 'Mumbai';

SELECT first_name,last_name,department_name
FROM users u
JOIN departments d 
WHERE u.department_id=d.department_id
AND role='ADMIN'; 

SELECT first_name,last_name,city,department_name
FROM users u
JOIN departments d
WHERE u.department_id=d.department_id
AND city='PUNE';

SELECT*FROM departments d
JOIN users u
WHERE d.department_id=u.department_id
ORDER BY department_name;

































