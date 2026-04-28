create database Salesmanagement;
use Salesmanagement;

create table Product(
	product_id int primary key auto_increment,
    product_name varchar(50) not null,
    category varchar(50),
    price decimal(10,2)
);

create table Customer(
	customer_id int primary key auto_increment,
    full_name varchar(50),
    email varchar(100) unique,
    phone varchar(15),
    address varchar(255)
);

create table orders(
	order_id int primary key auto_increment,
    order_date date,
    total_amount decimal(10,2),
    customer_id int,
    foreign key (customer_id) references Customer(customer_id)
);

create table Order_detail(
	order_detail_id int primary key auto_increment,
    order_id int,
    product_id int,
    quantity int,
    price decimal(10,2),
    foreign key (order_id) references Orders(order_id),
    foreign key (product_id) references Product(product_id)
);

alter table Product
add manufactuner varchar(100);

alter table Product
change manufactuner nha_san_xuat varchar(100);

drop table Order_detail;

insert into Product (product_name, category, price)
values
('iPhone 15', 'Điện thoại', 25000000),
('MacBook Air M2', 'Laptop', 30000000),
('Áo sơ mi', 'Thời trang', 500000);

insert into Customer(full_name, email, phone, address)
values
('Nguyễn Văn A', 'a@gmail.com', '0900000001', 'Hà Nội'),
('Nguyễn Văn B', 'b@gmail.com', NULL, 'HCM');

update Product
set price = price * 1.1
where product_name like '%Apple%' or product_name like '%Iphone%' or product_name like '%Macbook%';

delete from Customer
where phone is null;

select * from Product
where price between 10000000 and 20000000;
