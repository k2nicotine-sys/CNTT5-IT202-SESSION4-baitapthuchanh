
-- Tạo database
CREATE DATABASE shop_manager;
USE shop_manager;
-- Tạo bảng
CREATE TABLE categories( 
Category_id INT PRIMARY KEY auto_increment,
Category_name VARCHAR(255)
);
 CREATE TABLE products(
 Product_id INT PRIMARY KEY AUTO_INCREMENT,
 Product_name VARCHAR(255),
 Price DECIMAL(10,2) CHECK (Price >0),
 Stock INT CHECK(Stock >0),
 category_id INT ,
 FOREIGN KEY( category_id) REFERENCES categories(Category_id)
 );
 INSERT INTO categories(Category_id,Category_name )
 VALUES
 (1 , 'điện tử'),
 (2, 'thời trang');
 INSERT INTO products (Product_id,Product_name, Price, Stock, category_id)
 VALUES 
 (1 ,'iPhone 15', 25000000 , 10 , 1),
 ( 2, 'Samsung S23', 20000000, 5 , 1),
 (3, 'Áo sơ mi nam ', 500000 , 50, 2),
 ( 4, 'Giày thể thao', 1200000 ,20, 2);
 -- Cập nhật sản phẩm
UPDATE products
SET Price = 26000000
WHERE Product_id = 1;
UPDATE products
SET Stock = Stock + 10
WHERE  category_id = 1;
-- Xóa sản phẩm 
DELETE FROM products
WHERE Product_id = 4;
DELETE FROM products
WHERE Price < 1000000 AND product_id>0; 
SELECT * FROM products;
SELECT Stock > 15
FROM products ;
