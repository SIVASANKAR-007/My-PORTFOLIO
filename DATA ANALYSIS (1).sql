CREATE DATABASE DATAANALYTICS;
USE DATAANALYTICS;

CREATE TABLE products(
product_id INT PRIMARY KEY,
product_name VARCHAR (100),
low_fate ENUM('Y','N'),
recyclable ENUM('Y','N'),
category VARCHAR(50)
);

INSERT INTO products(product_id,product_name,low_fate,recyclable,category)VALUES
(1,'productA','Y','Y','Dairy'),
(2,'productB','N','Y','Beverages'),
(3,'productsC','Y','N','Dairy'),
(4,'productD','Y','Y','Beverages'),
(5,'productE','N','N','Dairy'),
(6,'productF','Y','N','Snacks'),
(7,'productG','N','Y','Snacks'),
(8,'productH','Y','Y','Frozen'),
(9,'productI','N','Y','Frozen'),
(10,'productJ','Y','N','Dairy');

SELECT * FROM products;

SELECT COUNT(*) FROM products WHERE low_fate='Y';

SELECT COUNT(*)/(SELECT COUNT(*)FROM products)*100 FROM products WHERE low_fate='Y';

SELECT COUNT(*) FROM products WHERE recyclable ='Y';

SELECT category,COUNT(*)/(SELECT COUNT(*)FROM products)*100 FROM products WHERE recyclable ='Y' GROUP BY category;

SELECT category,COUNT(*) FROM products WHERE recyclable ='Y' GROUP BY category;

SELECT COUNT(*) FROM products WHERE recyclable ='Y' OR low_fate='Y';
