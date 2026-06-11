create database Normalization;
use Normalization
create table student (id int primary key,
roll_no int,
stu_name varchar(30),
city varchar(30),dept_id int);

insert into student
values(1, 22, 'Arush', 'Delhi', 11),
(2,23,'Akash', 'Pune', 11),
(3, 24, 'Ajay','Kolkata', 22),
(4, 25, 'Naman', 'Delhi', 22),
(5, 26, 'Nishtha', 'UP', 33);
drop table department;
create table department(dept_id int primary key, dept_name varchar(30));

insert into department values
(11, 'IT'),
(22, 'Mechanical'),
(33, 'Electrical'),
(44, 'Aerospace');



