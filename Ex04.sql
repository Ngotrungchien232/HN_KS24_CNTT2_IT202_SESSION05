create database ex04;
use ex04;

create table products (
    product_id int primary key auto_increment,
    product_name varchar(255),
    price decimal(10,2),
    sold_quantity int
);

insert into products (product_name, price, sold_quantity) values 
('iphone 15', 25000000, 150),
('samsung s24', 20000000, 120),
('xiaomi 14', 15000000, 80),
('chuot logitech', 500000, 500),
('ban phim co', 1200000, 200),
('tai nghe sony', 4500000, 90),
('sac du phong', 300000, 1000),
('cap sac type c', 100000, 2000),
('lo vi song', 2500000, 60),
('noi com dien', 1800000, 75),
('quat dien', 400000, 300),
('den hoc', 250000, 150),
('balo laptop', 600000, 110),
('binh giu nhiet', 150000, 400),
('usb 64gb', 120000, 350);

select * from products 
order by sold_quantity desc 
limit 10;

select * from products 
order by sold_quantity desc 
limit 5 offset 10;

select * from products 
where price < 2000000 
order by sold_quantity desc;