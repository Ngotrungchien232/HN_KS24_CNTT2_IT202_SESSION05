create database ex05;
use ex05;

create table orders (
    order_id int primary key auto_increment,
    customer_name varchar(100),
    order_date date,
    total_amount decimal(10,2),
    status enum('pending', 'completed', 'cancelled')
);

insert into orders (customer_name, order_date, total_amount, status) values 
('nguyen van a', '2025-01-20', 150000, 'pending'),
('tran thi b', '2025-01-19', 200000, 'completed'),
('le van c', '2025-01-18', 500000, 'cancelled'),
('pham van d', '2025-01-17', 120000, 'completed'),
('hoang thi e', '2025-01-16', 300000, 'pending'),
('do van f', '2025-01-15', 450000, 'completed'),
('ngo thi g', '2025-01-14', 100000, 'cancelled'),
('bui van h', '2025-01-13', 250000, 'completed'),
('vu van i', '2025-01-12', 600000, 'pending'),
('dang thi k', '2025-01-11', 180000, 'completed'),
('ly van l', '2025-01-10', 90000, 'completed'),
('trinh van m', '2025-01-09', 700000, 'cancelled'),
('cao van n', '2025-01-08', 320000, 'pending'),
('mai thi o', '2025-01-07', 150000, 'completed'),
('duong van p', '2025-01-06', 220000, 'completed'),
('ha thi q', '2025-01-05', 400000, 'pending'),
('phan van r', '2025-01-04', 110000, 'completed');

select * from orders 
where status <> 'cancelled' 
order by order_date desc 
limit 5;

select * from orders 
where status <> 'cancelled' 
order by order_date desc 
limit 5 offset 5;

select * from orders 
where status <> 'cancelled' 
order by order_date desc 
limit 5 offset 10;