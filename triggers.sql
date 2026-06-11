create database triggers;
use triggers;
show triggers;

# before insert triggers

create table customers
(cust_id int, age int, name varchar(30));

delimiter //
create trigger age_verify
before insert on customers
for each row
if new.age < 0 then set new.age = 0;
end if; //

insert into customers
values (101,27,"james"),
(102,-40, "Ammy"),
(103, 32, "ben"),
(104, -39, "Angela");

select * from customers;

# after insert trigger

create table customers1(
id int auto_increment primary key,
name varchar(40) not null,
email varchar(30), birthdate date);

create table message (
id int auto_increment,
messageId int,
message Varchar(300) not null,
primary key (id, messageId));

delimiter //
create trigger
check_null_dob
after insert
on customers1
for each row
begin
if new.birthdate is null then
insert into message (messageId, message)
values (new.id, concat('Hi' , new.name, ', please update your date of birth.'));
end if;
end //
delimiter ;

insert into customers1 (name, email, birthdate)
values('Nancy', 'nancy@abc.com', null),
('Ronald', 'Ronald@xyz', '1998-11-16'),
('Chris', 'Chris@anc.com', '1997-08-20'),
('Alice', 'alice@xyz.com', null);

select * from message

# before update

create table employees
(emp_id int primary key,
emp_name varchar(25), age int, salary float);

insert into employees values
(101, 'jerry', 35, 70000),
(102, 'Shane', 30, 55000),
(103, 'Marry', 28, 62000),
(104, 'Dwayne', 37, 57000),
(105, 'Sara', 32, 72000),
(106, 'Ammy', 35, 80000),
(107, 'Jack', 40, 100000);

delimiter //
create trigger update_trigger
before update
on employees
for each row
begin
if new.salary = 10000 then
set new.salary = 85000;
elseif new.salary < 10000 then 
set new.salary = 72000;
end if;
end //
delimiter ;


update employees 
set salary = 8000;

select * from employees;

# before delete

create table salary (
eid int primary key,
validfrom date not null,
amount float not null);

insert into salary (eid, validfrom, amount)
values(101, '2005-05-01', 55000),
(102, '2007-08-01', 68000),
(103, '2006-09-01', 75000);

select * from salary;

create table salarydel (id int primary key auto_increment,
eid int, valifrom date not null,
amount float not null,
deletedat timestamp default now());

delimiter $$
create trigger salary_delete
before delete
on salary
begin
insert into salarydel(eid, validfrom, amount)
value(old.eid, old.valifrom, old.amount):
end$$

delimiter ;
delete from salary
where eid = 103;

select * from salarydel;