create database ex03;
use ex03;

create table orders (
    order_id int primary key auto_increment,
    customer_id int,
    total_amount decimal(10,2),
    order_date date,
    status enum('pending', 'completed', 'cancelled')
);

insert into orders (customer_id, total_amount, order_date, status) values 
(1, 6000000, '2025-01-01', 'completed'),
(2, 250000, '2025-01-02', 'pending'),
(3, 15000000, '2025-01-03', 'completed'),
(1, 5500000, '2025-01-04', 'completed'),
(4, 1200000, '2025-01-05', 'cancelled'),
(2, 7000000, '2025-01-06', 'pending'),
(5, 9000000, '2025-01-07', 'completed');

select * from orders 
where status = 'completed';

select * from orders 
where total_amount > 5000000;

select * from orders 
order by order_date desc limit 5;

select * from orders
 where status = 'completed' 
 order by total_amount desc;