create database ex01;
use ex01;

create table products (
    product_id int primary key auto_increment,
    product_name varchar(255),
    price decimal(10,2),
    stock int,
    status enum('active', 'inactive')
);

insert into products (product_name, price, stock, status) values 
('laptop dell xps', 25000000, 10, 'active'),
('chuot logitech', 500000, 50, 'active'),
('ban phim co', 1200000, 20, 'inactive'),
('man hinh lg', 3500000, 15, 'active'),
('tai nghe sony', 4500000, 5, 'active');

select * from products;

select * from products where status = 'active';

select * from products where price > 1000000;

select * from products where status = 'active' order by price asc;