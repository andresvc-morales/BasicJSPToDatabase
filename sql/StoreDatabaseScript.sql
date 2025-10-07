CREATE DATABASE store;
USE store;

CREATE TABLE products(
	id INT AUTO_INCREMENT PRIMARY KEY,
    name varchar(255),
	price DECIMAL(10,2),
    stock SMALLINT
);

INSERT INTO products(name, price, stock)
	VALUES("Example",999.99, 999);
    
SELECT * FROM products;
TRUNCATE TABLE products;

DROP TABLE products;
DROP DATABASE store;