create database Data_Engineer ;
use Data_Engineer;
create table test_demo
(id int);

insert into test_demo values (1);
select * from test_demo;

# how to create a table
create table test (
sno int,
name varchar(100));

# how to insert data into table

insert into test values
(1,'lee'),
(2,'sankar'),
(3,'sivasankar');

# how to update  the values

update test set name='sankar_lee' where sno = 3;

# select all values 

select * from test;

# how to delete from table

delete from test where sno=3;

# where 

create table ride(
ride_id int,
driver_id int,
rider_id int,
pickup_location varchar(100),
drop_location varchar(100),
ride_date datetime,
fare decimal(10, 2));

insert into ride values
(1,101,201,'chennai','coimbatore','2024-12-29 08:00:00',500.00),
(2,102,202,'coimbatore','bangalore','2024-12-29 10:00:00',800.00),
(3,103,203,'chennai','madurai','2024-12-29 12:00:00',600.00),
(4,104,204,'coimbatore','chennai','2024-12-29 09:00:00',700.00),
(5,101,205,'chennai','hyderabad','2024-12-29 07:00:00',900.00);

select * from  data_engineer.ride where fare >= 700.00;

create table drivers (
driver_id int,
driver_name varchar(100),
license_number varchar(100));

insert into drivers values
(101,'john doe', 'xyz12345'),
(102,'jane Smith', 'ABC67890');

## foreign key example 
##
drop table if exists rides;

drop table if exists drivers;
create table drivers (
driver_id int primary key,
driver_name varchar(100),
license_number varchar(50) unique
);

create table rides (
ride_id int primary key,
driver_id int,
pickup_location varchar(100),
dropoff_loc varchar(100),
ride_date datetime,
fare decimal(10,2),
foreign key (driver_id) references drivers(driver_id)); ##

# default example 

create table demo1 (
sno int,
name varchar(100),
country varchar(3) default 'ind');

select * from demo1;

desc demo1;

insert into demo1 (sno,name)values
(1,'sankar');
insert into demo1 (sno,name,country) values
(2,'sankarlee','USA');

# aggregations

create table customer_Transactions(
id int primary key,
login_device varchar(50),
customer_name varchar(50),
ip_address varchar (50),
product varchar(50),
amount decimal(10, 2),
is_placed Boolean,
is_viewed boolean,
transaction_status varchar(20));

insert into customer_Transactions values
(1,'Mobile','Siva','192.168.1.1','laptop',50000.00,TRUE, FALSE, 'completed'),
(2,'desktop','sankar','192.168.1.2','smartphone',20000.00,TRUE, TRUE, 'completed'),
(3,'Tablet','naruto','192.168.1.3','Headphone',1500.00,FALSE,TRUE, 'Failed'),
(4,'Mobile','pain','192.168.1.4','shoes',2500.00,TRUE, FALSE, 'completed'),
(5,'Desktop','itachi','192.168.1.5','watch',5000.00,TRUE, TRUE, 'completed'),
(6,'Mobile','Kakashi','192.168.1.6','Tablet',15000.00,TRUE, TRUE, 'completed'),
(7,'Tablet','sasuke','192.168.1.7','smartphone',25000.00,FALSE,TRUE ,'Failed'),
(8,'Desktop','rocklee','192.168.1.8','laptop',60000.00,TRUE, FALSE, 'completed'),
(9,'Mobile','Hinata','192.168.1.9','smartwatch',12000.00,TRUE, TRUE, 'completed'),
(10,'Tablet','Nezuko','192.168.1.0','laptop',55000.00,FALSE, FALSE, 'Pending');

select * from customer_Transactions;

update customer_Transactions set ip_address = '192.168.1.10' where customer_name = 'Nezuko';

# total revenue

select count(*) from customer_Transactions;

select count(*) from customer_Transactions where transaction_status = 'Completed';
select count(*) from customer_Transactions where transaction_status = 'Pending';
select count(*) from customer_Transactions where transaction_status = 'Failed';

select count(*) from customer_Transactions where transaction_status = 'Failed' and product = 'Laptop';

select count(*) from customer_Transactions where transaction_status in ('Failed','pending');

select count(*) from customer_Transactions where transaction_status not in ('Failed','pending');

# revenue of all transactions 

select sum(amount) from customer_Transactions;

#  revenue of completed

select sum(amount) as total_revenue from customer_Transactions where transaction_status = 'completed';

# min trasaction

select Min(amount) as Min_transaction from customer_Transactions;

# Max  transaction

select max(amount) as Max_transaction from customer_Transactions;

# average
select avg(amount) as Avg_transaction from customer_Transactions;

# group by

select login_device, sum(amount) as total_revenue
from customer_Transactions group by login_device;

# having
select login_device, sum(amount) as total_revenue
from customer_Transactions group by login_device having sum(amount) > 80000;

# case when

select 
case
	when 8 > 10 then 'TRUE'
    when 10 > 8 then 'YES'
    else 'FALSE'
end as test;

create table customers (
id int,
customer_name varchar(100),
email varchar(100),
phone_number int,
address varchar(100),
amount decimal(10,2));

insert into customers values (id,customer_name,email,phone_number,address,amount),
(1,'Naruto','naruto@ex.com',1234567890,'chennai',5000.00),
(2,'obito',null,1212231222,'bangalore', null), 
(3,'hinata','hinata@ex.com',null,'hyderabad',1500.00), 
(4,'sasuke',null,null,'mumbai',2500.00), 
(5,'Pain','pain@ex.com',1234567892,null,5000.00);

ALTER TABLE customers 
MODIFY phone_number BIGINT;

## case operator

select
case
	when 8 > 10 then 'True'
    else 'False'
end as test;


# ex for case

select
	customer_name,
    amount,
    case
		when amount > 4000 then 'High spender'
        when amount between 2000 and 4000 then 'Medium spender'
        when amount <= 2000 then 'low spender'
	else 'no data'
    end as spending
from customers;

select 
	customer_name,
case
	when phone_number is null then email
else phone_number
end as contact
from customers;

## we would lyk 2 change values we have order our change query first 
select 
	customer_name,
case
	when email is null and phone_number is null then '9999'
    when phone_number is null then email
else phone_number
end as contact
from customers;

## limit 

select * from customers limit 3;

## null handling

USE data_engineer;

select * from customers;

select count(*) from customers where phone_number is null;

select count(*) from customers where phone_number is not null;

insert into customers values
(6,'sakura','sakura@ex.com',1234567892,'null',5000.00);

select count(*) from customers where address = 'null'; ## this null is string value 'null'

# multi type null

select id, customer_name,
email,
phone_number,
address
from
customers
where email is null or phone_number is null or address is null;

## using and 

select id, customer_name,
email,
phone_number,
address
from
customers
where email is null and phone_number is null and address is null;

## coalesce
select id, customer_name, amount, coalesce(amount,'0.00') from customers;

# if null

select id, customer_name, amount, ifnull(amount,'0.00') from customers;

## string handiling

create table customers_details(
id int,
customer_name varchar(100),
email varchar(100),
city varchar(100),
phone_number bigint);

insert into customers_details values
(1, 'naruto uzumaki', 'naruto@example.com', 'chennai', 42310),
(2, 'boruto uzumaki', 'boruto@example.com', 'bangalore', 45321),
(3, 'hinata hyuga', 'hinata@example.com', 'hyderabad', 45543),
(4, 'sarada uchiha', 'sarada@example.com', 'mumbai', 42350),
(5, 'sasuke uchiha', 'sasuke@example.com', 'chennai', 42324);

## length

select length(customer_name) as name_length from customers_details;

# upper 
select length(customer_name) as name_length, upper(city) as city_upper
from customers_details;

# lower
select length(customer_name) as name_length, upper(city) as city_upper,
lower(customer_name) as lower
from customers_details;

#  concat

select length(customer_name) as name_length, upper(city) as city_upper,
lower(customer_name) as lower, concat(customer_name,'_',city) as concat_name
from customers_details;

# hardcode TN

select length(customer_name) as name_length, upper(city) as city_upper,
lower(customer_name) as lower, concat(customer_name,'_',city,'_','TN') as concat_name
from customers_details;

# substring
select length(customer_name) as name_length, upper(city) as city_upper,
lower(customer_name) as lower, concat(customer_name,'_',city,'_','TN') as concat_name,
substring(customer_name, 1, 5)
from customers_details;

# extract
select length(customer_name) as name_length, upper(city) as city_upper,
lower(customer_name) as lower, concat(customer_name,'_',city,'_','TN') as concat_name,
extract(customer_name 1, 5)
from customers_details;

# TRIM use to remove extra space

select length(customer_name) as name_length, upper(city) as city_upper,
lower(customer_name) as lower, concat(customer_name,'_',city,'_','TN') as concat_name,
substring(customer_name, 1, 5) as name_profile,
trim('  chennai ') as trimmed_city
from customers_details;

#Padding

select length(customer_name) as name_length, upper(city) as city_upper,
lower(customer_name) as lower, concat(customer_name,'_',city,'_','TN') as concat_name,
substring(customer_name, 1, 5) as name_profile,
trim('  chennai ') as trimmed_city,
rpad(customer_name,15, "*") as left_padded_name
from customers_details;

# replace

select length(customer_name) as name_length, upper(city) as city_upper,
lower(customer_name) as lower, concat(customer_name,'_',city,'_','TN') as concat_name,
substring(customer_name, 1, 5) as name_profile,
trim('  chennai ') as trimmed_city,
rpad(customer_name,15, "*") as left_padded_name,
replace(customer_name," ","_") as updated_name
from customers_details;

# instr
select length(customer_name) as name_length, upper(city) as city_upper,
lower(customer_name) as lower, concat(customer_name,'_',city,'_','TN') as concat_name,
substring(customer_name, 1, 5) as name_profile,
trim('  chennai ') as trimmed_city,
rpad(customer_name,15, "*") as left_padded_name,
replace(customer_name," ","_") as updated_name,
instr(customer_name, "a") as position_of_a
from customers_details;

# left & right

select length(customer_name) as name_length, upper(city) as city_upper,
lower(customer_name) as lower, concat(customer_name,'_',city,'_','TN') as concat_name,
substring(customer_name, 1, 5) as name_profile,
trim('  chennai ') as trimmed_city,
rpad(customer_name,15, "*") as left_padded_name,
replace(customer_name," ","_") as updated_name,
instr(customer_name, "a") as position_of_a,
left(customer_name, 5) as left_name
from customers_details;

# reversed
select length(customer_name) as name_length, upper(city) as city_upper,
lower(customer_name) as lower, concat(customer_name,'_',city,'_','TN') as concat_name,
substring(customer_name, 1, 5) as name_profile,
trim('  chennai ') as trimmed_city,
rpad(customer_name,15, "*") as left_padded_name,
replace(customer_name," ","_") as updated_name,
instr(customer_name, "a") as position_of_a,
left(customer_name, 5) as left_name,
reverse(customer_name) as reversed_name
from customers_details;


# format 
select rpad(customer_name,15, "*") as left_padded_name,
replace(customer_name," ","_") as updated_name,
instr(customer_name, "a") as position_of_a,
left(customer_name, 5) as left_name,
reverse(customer_name) as reversed_name,
format(9944776633,2) as formated_numbers
from customers_details;

# multifunction
select length(upper(concat(customer_name,'_',city,'_','TN'))) as concat_name
from customers_details;

# subquries

select customer_name,
(select max(amount) from customers) as max_order_amount
from customers;

# subquery in where 
select customer_name
from customers
where id in(
select distinct id from customers
where amount >= 3000);

select distinct id from customers
where amount >= 3000;

select customer_name,id
from customers
where id in(
select distinct id from customers
where amount >= 3000);

# exist
select customer_name from customers
where exists(select * from customers where id = 1);

# subquries type 2

select customer_name ,city,
(select sum(amount)
from customers c
where c.id = o.id) as total_orders
from customers_details o;

# subquery aft from
select name_length from(
select id,customer_name, length(customer_name) as name_length, upper(city) as city_upper,
lower(customer_name) as lower, concat(customer_name,'_',city,'_','TN') as concat_name,
substring(customer_name, 1, 5) as name_profile,
trim('  chennai ') as trimmed_city,
rpad(customer_name,15, "*") as left_padded_name,
replace(customer_name," ","_") as updated_name,
instr(customer_name, "a") as position_of_a,
left(customer_name, 5) as left_name,
reverse(customer_name) as reversed_name
from customers_details) as subquery;

# using case on subquery

select customer_name,
	case
		when(select sum(amount) from customers where 
        customers.id = customers_details.id) >
        (select avg(amount) from customers) then 'Above average'
        else 'below average'
	END as order_category
from customers_details;

show databases;
use data_engineer;

# view

create table employee(
emp_id int,
first_name varchar(100),
last_name varchar(100),
email varchar(100),
hire_date DATE,
job_title varchar(100),
salary decimal(10,2));

insert into employee values
(1,'john','doe','johndoe@example.com','2022-05-01','software engineer',85000.00),
(2,'jane','smith','janesmith@example.com','2023-03-15','Data scientist',92000.00),
(3,'light','yagami','lightyagami@example.com','2024-05-01','engineer',95000.00),
(4,'sung','jinwoo','sungjinwoo@example.com','2022-11-15','Manager',100000.00),
(5,'siva','sankar','sivasankar@example.com','2022-11-15','Data engineer',100000.00),
(6,'peter','parker','peterparker@example.com','2022-11-15','Data engineer',120000.00);


create view salary_above_90k as 
select emp_id,first_name,last_name,salary from employee
where salary > 90000;

select * from salary_above_90k;

insert into employee values
(7,'naruto','uzumaki','narutouzumaki@gmail.com','2022-12-25','Data scientist','12000.00');

update employee set salary = '120000.00' where emp_id = 7;

# JOINS

CREATE TABLE Restaurent(
id int primary key,
name varchar (100) NOT null,
location varchar(100) NOT NULL);

CREATE TABLE Orders (
irder_id int primary key,
restaurent_id int NOT NULL,
order_date date NOT NULL);

insert into Restaurent values
(1,'ABC batro', 'NEW york'),
(2, 'The foodie', 'Los Angels'),
(3,'Tasty Treat', 'chicago');

TRUNCATE Orders;

insert into Orders values
(1,1,'2023-01-01'),
(2,1,'2023-01-02'),
(3,2,'2023-01-05'),
(4,4,'2023-01-07');

select r.name as restaurent_name,
o.order_date
FROM Restaurent r
join Orders o on r.id = o.restaurent_id;

# left join

select r.name as restaurent_name,
o.order_date
FROM Restaurent r
left join Orders o on r.id = o.restaurent_id;

# right join

select r.name as restaurent_name,
o.order_date
FROM Restaurent r
Right join Orders o on r.id = o.restaurent_id;

# self join

CREATE TABLE EMPLOYEES (
id int primary key,
name varchar(100),
manager_id int null);

insert into EMPLOYEES values
(1,'naruto',3),
(2,'Sasuke',3),
(3,'Itachi',null),
(4,'madara',3);

select 
e.name as employee_name,
m.name as manager_name
from employees e 
left join employees m
on e.manager_id = m.id;


# window function
create table sales(
transaction_id int,
store varchar(100),
salesamount decimal(10,2));

insert into sales values
(1,'A',100.00),
(2,'A',200.00),
(3,'A',150.00),
(4,'B',250.00),
(5,'B',300.00);

# normal function
select store, sum(salesamount)
from sales group by store;

# using window function

select transaction_id,store,salesamount,
sum(salesamount) over (partition by store) as totalsales
from sales;

# sum

select transaction_id,store,salesamount,
sum(salesamount) over (partition by store order by transaction_id desc) as totalsales
from sales;

# row_number

select transaction_id,store,salesamount,
row_number() over (partition by store order by salesamount desc) as ROWNUM
from sales;

create table employe(
emp_id int,
name varchar(100),
department varchar(50),
hiredate date);

insert into employe values
(1,'Alice','HR','2020-05-05'),
(1,'Alice','HR','2022-06-15'),
(2,'Bob','IT','2021-07-10'),
(3,'Charlie','Finance','2020-09-20'),
(3,'Charlie','Finance','2020-05-22');


Use data_engineer;

# ranking
create table students(
student_id int,
studnet_name varchar(100),
Examscore int);

insert into students values
(1,'Alice', 95),
(2,'Bob',90),
(3,'charlie', 95),
(4,'David', 85),
(5,'Eva',90);

select * from students; 

# rank
select student_id,studnet_name,Examscore,
rank()over(order by Examscore) as score_rank from students;

# dense_rank
select student_id,studnet_name,Examscore,
dense_rank()over(order by Examscore) as score_rank from students;

# row number
select student_id,studnet_name,Examscore,
row_number()over(order by Examscore) as score_rank from students;

# percent_rank
select student_id,studnet_name,Examscore,
rank()over(order by Examscore) as score_rank from students;

create table product_sales(
product_id int,
product_name varchar(100),
sales_amount int);

insert into product_sales values
(1,'Product 1', 500),
(2,'Product 2', 600),
(3,'Product 3', 550),
(4,'Product 4', 700),
(5,'Product 5', 800),
(6,'Product 6', 850),
(7,'Product 7', 900),
(8,'Product 8', 950),
(9,'Product 9', 750),
(10,'Product 10', 1000),
(11,'Product 11', 400),
(12,'Product 12', 200),
(13,'Product 13', 980),
(14,'Product 14', 700),
(15,'Product 15', 100),
(16,'Product 16', 300),
(17,'Product 17', 900),
(18,'Product 18', 560),
(19,'Product 19', 580),
(20,'Product 20', 340),
(21,'Product 21', 220),
(22,'Product 22', 500),
(23,'Product 23', 100),
(24,'Product 24', 890),
(25,'Product 25', 657),
(26,'Product 26', 230),
(27,'Product 27', 456),
(28,'Product 28', 890),
(29,'Product 29', 760),
(30,'Product 30', 540),
(31,'Product 31', 330),
(32,'Product 32', 230),
(33,'Product 33', 340),
(34,'Product 34', 1000),
(35,'Product 35', 990),
(36,'Product 36', 620),
(37,'Product 37', 640),
(38,'Product 38', 220),
(39,'Product 39', 120),
(40,'Product 40', 880),
(41,'Product 41', 770),
(42,'Product 42', 1000),
(43,'Product 43', 550),
(44,'Product 44', 650),
(45,'Product 45', 750),
(46,'Product 46', 800),
(47,'Product 47', 650),
(48,'Product 48', 740),
(49,'Product 49', 890),
(50,'Product 50', 100);


# percent_rank

select product_id, product_name,sales_amount,
percent_rank () over (order by sales_amount desc) as percentrank
from product_sales;

select product_id, product_name,sales_amount,
percent_rank () over (order by sales_amount desc) as percentrank,
rank () over (order by sales_amount desc) as rank_s
from product_sales;


create table customers_ntile (
customer_id int,
customer_name varchar(100),
total_spent int);

insert into customers_ntile values
(9,'naruto',8000.00),
(18,'kakashi',8000.00),
(4,'hinata',9000.00),
(2,'sasuke',7000.00),
(3,'gaara',4000.00),
(1,'madara',10000.00),
(5,'itachi',9000.00),
(6,'pain',6000.00),
(7,'yahiho',6000.00),
(8,'konan',6000.00),
(10,'hidan',5000.00),
(11,'obito',10000.00),
(12,'minato',7000.00),
(13,'kushina',7000.00),
(14,'might guy',4000.00),
(15,'Assuma',2000.00),
(16,'Hashirama',8000.00),
(17,'tobirama',1000.00),
(19,'neji',3000.00),
(20,'rock_lee',6000.00);

select customer_id, customer_name, total_spent,
Ntile(10) over (order by total_spent desc) as spendingdecile
from customers_ntile;

# lag
drop  table employee_salaries ;
create table employee_salaries(
emp_id int,
employee_name varchar(100),
salary decimal(10,1),
year int);

insert into employee_salaries values
(1,'Naruto',5000.00,2023),
(1,'Naruto',5500.00,2024),
(2,'Sasuke',4500.00,2023),
(2,'Sasuke',4800.00,2024),
(3,'itachi',4000.00,2023),
(3,'itachi',2000.00,2024),
(4,'Pain',4600.00,2023),
(4,'Pain',4900.00,2024),
(5,'Obito',5000.00,2023),
(5,'Obito',5300.00,2024);

select * from employee_salaries;
 
select * , 
lag(salary) over (partition by emp_id order by year) as prev_salary,
salary - lag(salary) over (partition by emp_id order by year) as salary_salary
from employee_salaries;

# lead

create table productsales(
product_id int,
product_name varchar(100),
sales_amount decimal(10,2),
sale_date date);
insert into productsales values
(1,'Product A',500.00,'2025-01-01'),
(2,'Product A',400.00,'2025-02-02'),
(3,'Product A',700.00,'2025-03-01'),
(4,'Product A',500.00,'2025-04-02');

select *,
lead(sales_amount) over (order by sale_date) as nextsaleAmount
from productsales;

use data_engineer;

select product_id,product_name,sales_amount,sale_date,
lead(sales_amount) over (order by sale_date) as nextmonthsales,
lead(sales_amount) over (order by sale_date) - sales_amount as sales_difference
from productsales;

# first_value

select * ,
first_value (salary) over (partition by emp_id order by year) as first_salary
from employee_salaries;

# last_value

select * ,
last_value (salary) over (partition by emp_id order by year
						ROWS BETWEEN CURRENT ROW AND unbounded FOLLOWING) as last_salary
from employee_salaries;

# last_value

select * ,
last_value (salary) over (partition by emp_id order by year
						ROWS BETWEEN CURRENT ROW AND unbounded FOLLOWING) as last_salary,
last_value (salary) over (partition by emp_id order by year
						ROWS BETWEEN CURRENT ROW AND unbounded FOLLOWING) - salary as Difference_salary
from employee_salaries;

# Nth_value
create table emp_salaries (
emp_id int,
employee_name varchar(100),
department varchar(100),
salary decimal(10,2),
date date);

insert into emp_salaries values
(1,'Alice','HR',5000.00,'2025-01-01'),
(2,'bob','Engineering',7000.00,'2025-01-02'),
(3,'Charlie','Engineering',8000.00,'2025-01-03'),
(4,'David','HR',6000.00,'2025-01-04'),
(5,'Eva','Engineering',7500.00,'2025-01-05'),
(6,'Frank','Engineering',6000.00,'2025-01-06'),
(7,'Grace','HR',5500.00,'2025-01-07'),
(8,'Hank','Engineering',8500.00,'2025-01-08');

select *,
nth_value (salary,3) over (partition by department order by salary desc
	rows between unbounded preceding and unbounded following) as NTH
from emp_salaries;

# union & unionall

drop table if exists employeee;
drop table if exists contract;

create table employeee(
emp_id int,
first_name varchar(100),
last_name varchar(100),
position varchar(100),
salary decimal(10,2));

create table contractors(
contractor_id int auto_increment primary key,
first_name varchar(100),
last_name varchar(100),
position varchar(100),
hourly_rate decimal(10,2));

insert into employeee (first_name,last_name,position,salary) values
('Naruto','uzumaki','hokage', 70000.00),
('sasuke','Uchiha','king',75000.00),
('hinata','hyuga','queen',90000.00);

insert into contractors (first_name,last_name,position,hourly_rate)values
('itachi','uchiha','hero',40.00),
('nagato','uzumaki','pain',35.00),
('madara','Uchiha','ghost',45.00);

select * from employeee
union all
select * from contractors;

select * from employeee
union
select * from contractors;

select first_name,last_name from employeee
union
select first_name,last_name from contractors;

# index
create table customers1 (
first_name varchar(50) not null,
last_name varchar(50) not null,
email varchar (50) not null,
city varchar(100) not null);

create index idx_email ON customers1 (email);

insert into customers1 values
('John','Doe','John@example.com','New York'),
('Jane','Smith','Jane.Smith@example.com','Los Angels'),
('Michael','Brown','Michael.brown@example.com','chicago'),
('Emily','Johnson','Emily.Johnson@example.com','Houston'),
('Robert','Green','Robert.Green@example.com','Houston');

select * from customers1;

select * from customers1 where email= 'John@example.com';

explain select * from customers1 where email= 'John@example.com';

explain analyze select * from customers1 where email= 'John@example.com';

explain	format=json select * from customers1 where email= 'John@example.com';

use data_engineer;

# partition

create table orderz (
order_id int AUTO_INCREMENT,
order_date date not null,
customer_name varchar(50),
amount decimal(10,2),
primary key(order_id,order_date)
)
partition by range (year(order_date)) (
partition p_before_2020 values less than (2020),
partition p_2020   values less than(2021),
partition p_2021 values less than(2022),
partition p_2022 values less than(2023),
partition p_future values less than maxvalue
); 

INSERT INTO orderz (order_date,customer_name,amount) VALUES
('2019-05-10','ALICE',100.00),
('2020-01-15','BOB', 200.50),
('2020-12-01','CHARLIE', 300.00),
('2021-07-20','DIANA', 150.75),
('2022-03-02','EDWARD', 500.00),
('2025-06-18','FUTUREMAN', 9999.99);

SELECT * FROM ORDERZ;

SELECT
PARTITION_NAME,
PARTITION_METHOD,
PARTITION_EXPRESSION,
SUBPARTITION_METHOD,
SUBPARTITION_EXPRESSION
FROM INFORMATION_SCHEMA.PARTITIONS
WHERE TABLE_SCHEMA = 'data_engineer'
AND TABLE_NAME = 'ORDERZ';

# INVALID FORMAT

SELECT * FROM ORDERZ WHERE YEAR(ORDER_DATE) = 2021;

# VALID FORMAT

SELECT * FROM ORDERZ WHERE ORDER_DATE = '2021-07-20';

explain format=json
SELECT * FROM ORDERZ WHERE ORDER_DATE = '2021-07-20';

# list partition
 
create table empz (
employee_id int auto_increment,
first_name varchar(100),
last_name varchar(100),
department varchar(100),
primary key(employee_id,department)
)
partition by list columns (department) (
partition p_sales  values in ('Sales'),
partition p_hr     values in ('HR'),
partition p_engieering values in ('Engineering','Devops'),
partition p_other values in ('Finance','Marketing','Operations')
);

insert into empz (first_name,last_name,department) values
('Alice','Smith','Sales'),
('Bob','Johnson','HR'),
('Charlie','Lee','Engineering'),
('Diane','Lpoez','Devops'),
('Eve','Turner','Marketing');

# list prooning

select * from empz where department = 'Sales';

select * from empz where department in ('Sales','HR');

explain format= json 
select * from empz where department in ('Sales','HR');
 
# partition

drop table if exists sessor_data;

create table sensor_data(
sensor_id int not null,
reading_time datetime not null,
reading_value decimal(10,2),
primary key(sensor_id,reading_time)
)
partition by HASH (sensor_id)
partitions 2;

use data_engineer;

insert into sensor_data (sensor_id,reading_time,reading_value) values
(101,'2025-01-01 10:00:00' , 23.50),
(102,'2025-01-01 10:05:00' , 24.10),
(103,'2025-01-01 10:10:00' , 22.75),
(104,'2025-01-01 10:15:00' , 25.00),
(105,'2025-01-01 10:20:00' , 20.00),
(106,'2025-01-01 10:25:00' , 21.60);

select * from sensor_data where sensor_id = 101;

explain format= json select * from sensor_data where sensor_id = 101;

explain format= json select * from sensor_data where sensor_id = 102;

create table events (
event_id int auto_increment primary key,
event_name varchar (100),
event_date datetime,
created_at timestamp default current_timestamp);

insert into events (event_name,event_date) values
('Team Meeting', '2025-01-15 10:30:00'),
('Conference', '2025-02-10 09:00:00'),
('Online webinar', '2025-03-15 15:45:00'),
('Workshop', '2025-03-20 13:30:00');

select * from events;

select event_id,event_name, year(event_date) as event_year from events;

select event_id,event_name,event_date, DAY(event_date) as event_year from events;

select event_id,event_name,event_date,event_date + interval 30 day as date_plus_30 from events;

select event_id,event_name,event_date,event_date - interval 30 day as date_minus_30 from events;

# date formatting

select event_id,event_name,date_format(event_date, '%W, %M,%e,%Y') as formatted_date from events;

select event_id,event_name,date_format(event_date, '%h:%i:%p') as time_12_format from events;

SELECT COUNT(*)
FROM mysql.time_zone_name;

SELECT VERSION();
SELECT DATE_ADD(UTC_TIMESTAMP(), INTERVAL 330 MINUTE);

select '2025-01-01 10:00:00' as my_time, convert_tz('2025-01-01 10:00:00', 'America/New_York','Asia/Kolkata')
as ist_time;

SELECT 
    CONVERT_TZ(
        '2025-01-01 10:00:00',
        '+00:00',
        '+05:30'
    );

# regex regular expressisons

create table regex_samples(
id int auto_increment primary key,
sample_text varchar(100)
);


insert into regex_samples (sample_text) values
('apple'),
('banana'),
('cherry'),
('dates'),
('pine apple'),
('dragon_fruit'),
('mango'),
('red banana');

insert into regex_samples (sample_text) values
('123abc');

SELECT * FROM regex_samples WHERE sample_text regexp '^a';

SELECT * FROM regex_samples WHERE sample_text regexp 'e$';

SELECT * FROM regex_samples WHERE sample_text regexp '^[0-9]';

# same letters twice like apple,pp, 
SELECT * FROM regex_samples WHERE sample_text regexp '(.)\\1';  

SELECT * FROM regex_samples WHERE sample_text regexp '^[A-Za-z]+$';

# this is for exact only 5 letters word

SELECT * FROM regex_samples WHERE sample_text regexp '^.{5}$';

# SELECT * FROM regex_samples WHERE sample_text regexp binary '[A-Z]';

SELECT * FROM regex_samples WHERE sample_text regexp '^(apple|banana)$';

SELECT * FROM regex_samples WHERE sample_text regexp '^[0-9].{3}[A-Za-z]+$';

# commit and rollback

create table accounts (
accountID INT primary key,
account_holder varchar(100),
balance decimal(10,2)
);

insert into accounts (accountID,account_holder,balance) values
(1,'SANKAR LEE', 5000.00);

select * from accounts;

start transaction;

update accounts set balance = balance - 1000 where accountID = 1;
select * from accounts;

# rollback using to undo 
rollback;

select * from accounts;

update accounts set balance = balance - 1000 where accountID = 1;
select * from accounts;

# commit
commit;
show databases;

# my sql user creation on my sql command

# my sql.connector in python

 # normalization
 # 1NF
 # before 1st normalization
 
 create table studentz(
 student_id int,
 student_name varchar(100),
 phone_no int);
 
alter table studentz modify phone_no varchar(100);
 
 insert into studentz values
 (1,'ALice','123-456-7890,098-76543210'),
 (2,'bob',9876543290);
 
 select * from studentz;
 
 # after 1st normalization
 
 drop table if exists studentz;
 create table studentz(
 student_id int primary key,
 student_name varchar(100)
 );
 
 create table student_phones(
 student_id int,
 phone_no varchar(100),
 primary key(student_id,phone_no),
 foreign key(student_id)references studentz(student_id));
 
 insert into studentz values
 (1,'Alice'),
 (2,'Bob');
 
 insert into student_phones values
 (1,'1234567890'),
 (1,'0987654321'),
 (2,'9876543201');
 
 select * from studentz;
 
 select * from student_phones;
 
 # 2nd NF
 create table enrollment_Non2NF(
 student_id int,
 course_id int,
 course_name varchar(100),
 instructor varchar(100),
 primary key(student_id,course_id)
 );
 insert into enrollment_Non2NF values
(1, 101, 'Intro to SQL','DR.smith'),
(2, 101, 'Intro to SQL','DR.smith'),
 (1, 102, 'Database design','DR.Jones');
 
 select * from enrollment_Non2NF;
 
 create table courses (
 course_id int primary key,
 course_name varchar(100),
 instructor varchar(100)
 );
 
 create table enrollment(
 student_id int,
 course_id int,
 primary key(student_id,course_id),
 Foreign key(course_id) references courses(course_id));
 
 insert into enrollment values
 (1,101),
 (2,101),
 (1,102);
 
 insert into courses values
 (101, 'Intro to SQL','DR.smith'),
 (102, 'Database design','DR.Jones');
 
 select * from courses;
 
 select * from enrollment;
 
 
 # 3rd NF
use Data_engineer;

create table courses_Non3NF(
course_id int primary key,
course_name varchar(100),
instructor varchar(100),
instructor_office varchar(100)
);
insert into courses_Non3NF (course_id,course_name,instructor,instructor_office)values
(101, 'intro to SQL', 'Dr.smith','Room 101'),
(102, 'Database Design', 'Dr.Jones','Room 102');

DROP table IF EXISTS instructorz;

Create table instructorz(
instructor varchar(100)primary key,
instructor_office varchar(100)
);

DROP table IF EXISTS Courses;
create table Coursez (
course_id int primary key,
course_name varchar(100),
instructor varchar(100),
foreign key (instructor) references instructorz(instructor)
);
select * from instructorz;

 insert into instructorz (instructor,instructor_office) values
 ('Dr.Smith', 'Room 101'),
 ('Dr.Jones', 'Room 102');
 
 Create table instructor6(
instructor varchar(100)primary key,
instructor_office varchar(100)
);

create table Course6 (
course_id int primary key,
course_name varchar(100),
instructor varchar(100),
foreign key (instructor) references instructor6(instructor)
); 

insert into instructor6 (instructor,instructor_office)values
('Dr.Smith','Room 101');

insert into Course6 values
(101,'Intro to SQL','Dr.Smith');

select * from instructor6;
select * from Course6;

Select c.course_id,c.course_name,i.instructor,i.instructor_office
from instructor6 i join Course6 c on i.instructor= c.instructor ;

# SCD slowly changing Dimension

# type 1 overwrite

create table dim_product_type1(
product_id int primary key,
product_title varchar(100),
category varchar(100)
);

alter table dim_product_type1 add brand varchar(100);

insert into dim_product_type1 values
(101,'Amazon Echo Dot 3rd Gen','Smart speakers','Amazon');

update dim_product_type1 set product_title = 'Amazon Echo Dot(3rd Gen)' where product_id = 101;

select * from dim_product_type1;

# type two Add new Record

create table dim_seller_type2(
seller_key int primary key,
seller_id int,
seller_name varchar(255),
store_location varchar(255),
effective_date date,
end_date date,
is_current boolean);

insert into dim_seller_type2 (seller_key,seller_id,seller_name,store_location,effective_date,end_date,is_current)values
(1,501,'Best seller inc','seattle.WA','2022-01-01',null,True);

truncate table dim_seller_type2;

update dim_seller_type2 set end_date = '2023-01-15',
is_current= FALSE where seller_id = 501 and is_current = True;

insert into dim_seller_type2 (seller_key,seller_id,seller_name,store_location,effective_date,end_date,is_current)values
(2,501,'Best seller inc','Los Angels, CA','2022-01-15',null,True);

select * from dim_seller_type2;

# for backup
SHOW VARIABLES LIKE 'log_bin';

# check auto commit on or off
SELECT @@autocommit;

# type 3 add new attribute

create table dim_product_type3(
product_id int,
product_title varchar(100),
current_category varchar(100),
previous_category varchar(100)
);

insert into dim_product_type3 values
(201,'Amazon FIre Tv Stick', 'Streaming Devices',null);

start transaction;
update dim_product_type3
set previous_category = current_category,
current_category = 'Media Player'
where product_id= 201;

select * from dim_product_type3; 

rollback;

commit; # 64654