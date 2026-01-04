create database ex02;
use ex02;

create table customers (
    customer_id int primary key auto_increment,
    full_name varchar(255),
    email varchar(255),
    city varchar(255),
    status enum('active', 'inactive')
);

insert into customers (full_name, email, city, status) values 
('nguyen van a', 'vana@email.com', 'Hà Nội', 'active'),
('tran thi b', 'thib@email.com', 'TP.HCM', 'active'),
('le van c', 'vanc@email.com', 'Hà Nội', 'inactive'),
('pham van d', 'vand@email.com', 'Đà Nẵng', 'active'),
('hoang thi e', 'thie@email.com', 'TP.HCM', 'inactive');

select * from customers;

select * from customers where city = 'TP.HCM';

select * from customers where status = 'active' and city = 'Hà Nội';

select * from customers order by full_name asc;