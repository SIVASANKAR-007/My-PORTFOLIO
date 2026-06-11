create database simplilearn;
show databases;
use simplilearn;
CREATE TABLE employee_table(
	emp_id int not null,
    emp_name char(150) not null,
    emp_address char(500) default null,
    PRIMARY KEY (emp_id)
);
INSERT INTO employee_table(emp_id, emp_name, emp_address)VALUES
(1001,'sures', 'Hyderabad'),
(1002,'jack','jaipur'),
(1003,'regina','chennai'),
(1004,'karan','mumbai'),
(1005,'sam', 'pune'),
(1006,'jersey', 'delhi');

SELECT * FROM employee_table;
UPDATE employee_table
SET emp_address = 'Hyderabad'
WHERE emp_id = '1006';

# delete row

DELETE FROM employee_table
WHERE emp_id = '1006'


# delete column

ALTER TABLE employee_table ADD pincode CHAR(10);

SELECT * FROM employee_table;

ALTER TABLE employee_table DROP pincode;

# change Datatype
DESC employee_table;

ALTER TABLE employee_table
MODIFY pincode INTEGER

# insert multiple Rows

USE simplilearn;

SELECT * FROM employee_table;

INSERT INTO employee_table (emp_id, emp_name, emp_address, pincode)
VALUES 
(1008, 'clerk', 'vijayawada', 789392),
(1009, 'tony', 'delhi', 698374),
(1010, 'katy', 'trivandrum', 292043),
(1011, 'summer', 'hyderabad', 989303),
(1012, 'june', 'chennai', 398820),
(1013, 'gloria', 'punjab', 398920);

# Rename Column
SELECT * FROM employee_table;

ALTER TABLE employee_table
RENAME COLUMN emp_id to emp_ID;

# Delete duplicate

USE simplilearn;
DROP TABLE employee_table_2;

CREATE TABLE employee_table_2
(
	emp_id int,
	emp_name varchar(75) NOT NULL,
    emp_Address CHAR(100) NOT NULL,
    Pincode int,
    PRIMARY KEY (emp_id)
);

INSERT INTO employee_table_2 (emp_id, emp_name, emp_address, pincode) VALUES
(1001,'sures', 'Hyderabad', 554321),
(1002,'jack','jaipur' ,332546),
(1003,'regina','chennai' ,453421),
(1004,'karan','mumbai' ,546321),
(1005,'sam', 'pune' ,345678),
(1006,'jersey', 'delhi',342156),
(1007, 'clerk', 'vijayawada', 789392),
(1009, 'tony', 'delhi', 698374),
(1010, 'katy', 'trivandrum', 292043),
(1011, 'summer', 'hyderabad', 989303),
(1012, 'june', 'chennai', 398820),
(1013, 'gloria', 'punjab', 398920),
(1014, 'katy', 'trivandrum', 292043),
(1015, 'summer', 'hyderabad', 989303),
(1016, 'june', 'chennai', 398820),
(1017, 'gloria', 'punjab', 398920),
(1018, 'gloria', 'punjab', 398920),
(1019, 'gloria', 'punjab', 398920);

SELECT * FROM employee_table_2;

CREATE TABLE DUP_TABLE SELECT DISTINCT * FROM employee_table_2;

DROP TABLE employee_table_2;

ALTER TABLE DUP_TABLE RENAME TO employee_table_2;
TRUNCATE TABLE employee_table_2;

# ANOTHER METHOD

SELECT DISTINCT * FROM employee_table_2;

DELETE T1 FROM employee_table_2 T1
INNER JOIN employee_table_2 T2
WHERE T1.emp_id < T2.emp_id AND STRCMP(T1.emp_name,T2.emp_name) = 0;

DELETE T1 FROM employee_table_2 T1
INNER JOIN employee_table_2 T2
WHERE T1.emp_id > T2.emp_id AND T1.emp_name = T2.emp_name AND T1.emp_address = T2.emp_address AND T1.pincode = T2.pincode ;

# ADD Column

use simplilearn;

SELECT * FROM employee_table_2;

ALTER TABLE employee_table_2
ADD COLUMN Phone_Number varchar(15) NOT NULL DEFAULT 'N/A';


UPDATE employee_table_2
SET Phone_Number = '6151834466'
WHERE emp_id = '1006';


# Drop Particular Column
SELECT * FROM employee_table_2;

ALTER TABLE employee_table_2
DROP COLUMN Phone_Number;

# ALTER TABLE employee_table_2
#DROP COLUMN Date_of_Joining;

# insert Date

SELECT * FROM employee_table_2;

ALTER TABLE employee_table_2
ADD COLUMN Date_of_Joining date;

INSERT INTO employee_table_2 (emp_id, emp_name, emp_address, pincode, Date_of_Joining) VALUES
('1020','Naruto','Chennai',543234,'20-10-2020');

INSERT INTO employee_table_2 (emp_id, emp_name, emp_address, pincode, Date_of_Joining) VALUES
('1021','Naruto','Chennai',543234,'2020-10-20');

# get CUrrent Date

SELECT GETDATE();

SELECT CURRENT_DATE();

# between
USE SIMPLILEARN;

CREATE TABLE employee
(s_no int,
emp_name varchar(50),
domain varchar(50),
occupation varchar(50),
salary int)

INSERT INTO employee (s_no,emp_name,domain,occupation,salary) VALUES
(1,'Naruto','Finance','Associate',6000),
(2,'Minato','Marketing','Exeutive',10000),
(3,'Kakaashi','Sales','Manager',12000),
(4,'Madara','Management','TL','15000');

SELECT * FROM employee
WHERE salary between 10000 AND 15000;

# LIKE

SELECT * FROM employee
WHERE emp_name LIKE 'n%';

SELECT * FROM employee
WHERE emp_name LIKE '%n%';

SELECT * FROM employee
WHERE emp_name LIKE 'Madara';

# groupby
USE SIMPLILEARN;

SELECT * FROM employee;

SELECT avg(salary) FROM employee;

SELECT domain, avg(salary) FROM employee
GROUP BY domain;
# temp table

CREATE TEMPORARY TABLE student
(s_no int,
emp_name varchar(50),
domain varchar(50),
occupation varchar(50),
salary int)

INSERT INTO student(s_no,emp_name,domain,occupation,salary) VALUES
(1,'Naruto','Finance','Associate',6000),
(2,'Minato','Marketing','Exeutive',10000),
(3,'Kakaashi','Sales','Manager',12000),
(4,'Madara','Management','TL','15000');

SHOW TABLES;

SELECT * FROM student;

# FIND SEC HIGH values

SELECT * FROM employee
ORDER BY salary DESC LIMIT 3,1;

# PGSQL QUERY

CREATE TABLE employee_2(
emp_name varchar(100),
emp_id INT,
emp_department VARCHAR(100),
emp_salary FLOAT,
emp_address VARCHAR(300)
);

INSERT INTO employee_2(emp_id,emp_name,emp_department,emp_salary,emp_address) VALUES
(1001,'Naruto','Finance',12000,'Chennai'),
(1002,'Madara','Operations',24000,'hyderabad'),
(1003,'Kakashi','administrative',15000,'punjab'),
(1004,'minato','Executive','33000','bengaluru');

SELECT * FROM employee_2

UPDATE employee_2 SET emp_salary = 20000
WHERE emp_id = 1001;
