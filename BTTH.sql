DROP DATABASE IF EXISTS product_db;
CREATE DATABASE product_db;
USE product_db;

CREATE TABLE products (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10,2),
    stock INT,
    status VARCHAR(20) -- ACTIVE, INACTIVE
);

INSERT INTO products (product_name, category, price, stock, status) VALUES
('Laptop', 'Electronics', 1500, 10, 'ACTIVE'),
('Mouse', 'Accessories', 20, 100, 'ACTIVE'),
('Keyboard', 'Accessories', 50, 50, 'ACTIVE'),
('Monitor', 'Electronics', 300, 20, 'ACTIVE'),
('Printer', 'Electronics', 200, 0, 'INACTIVE'),
('USB Cable', 'Accessories', 10, 200, 'ACTIVE'),
('Webcam', 'Electronics', 80, 15, 'ACTIVE'),
('Headphone', 'Accessories', 120, 0, 'INACTIVE'),
('Tablet', 'Electronics', 600, 8, 'ACTIVE'),
('Speaker', 'Accessories', 150, 12, 'ACTIVE');


-- 1. lấy tất cả sản phẩm từ danh sách sản phẩm 
select prooduct_name from products;

-- 2. lấy danh sách sản phẩm đang được bán 
select * from products 
where status = 'ACTIVE';

-- 3. lấy tên của sản phẩm và giá của các sản phẩm có giá lớn hơn 100
select product_name, price from products
where price > 100;

-- 4. lấy tất cả sản phẩm có giá nằm trong khoảng từ 50  đến 300
select price from products
where price between 50 and 300;

-- 5. lấy tất cả sannr phẩm thuộc nhóm electronics
select category from products
where category = 'Electronics';

-- 6. lấy tất cả sản phẩm có tồn kho bằng  0 
select stock from products 
where stock = 0;

-- 7. lấy tất cả sản phẩm có chứa chữ "o"
select * from products
where product_name like '%o%';

-- 8. sắp xếp sản phẩm theo mức giá tăng dần 
select * from products
order by price asc;

-- 9. sắp xếp sản phẩm theo tồn kho giảm dần 
select stock from products 
order by stock desc;

-- 10. hiển thị 5 sản phẩm đầu tiên trong danh sách sản phẩm đang bán 
select * from products
where status = 'ACTIVE'
limit 5;





 


