create database ex06;
use ex06;

create table products (
    product_id int primary key auto_increment,
    product_name varchar(255),
    price decimal(10,2),
    status enum('active', 'inactive')
);

insert into products (product_name, price, status) values 
('loa bluetooth a', 1200000, 'active'),
('ban phim co b', 1500000, 'active'),
('man hinh 24 inch', 2800000, 'active'),
('tai nghe gaming', 1100000, 'active'),
('chuot khong day', 2500000, 'inactive'),
('webcam hd', 1300000, 'active'),
('micro thu am', 1800000, 'active'),
('gia do man hinh', 1050000, 'active'),
('o cung ssd 1tb', 2200000, 'active'),
('ram 16gb', 1400000, 'active'),
('nguon may tinh', 1600000, 'active'),
('vga cu', 2900000, 'active'),
('mainboard b760', 3000000, 'active'),
('vo case pc', 1150000, 'active'),
('quat tan nhiet', 500000, 'active'),
('ghe cong thai hoc', 2700000, 'active'),
('ban nang ha', 2100000, 'inactive'),
('den livestream', 1250000, 'active'),
('thiet bi capture', 2600000, 'active'),
('laptop gaming', 15000000, 'active');

select * from products 
where status = 'active' and price between 1000000 and 3000000 
order by price asc 
limit 10;

select * from products 
where status = 'active' and price between 1000000 and 3000000 
order by price asc 
limit 10 offset 10;