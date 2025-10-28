create database ss6_bai1;
use ss6_bai1;


create table categories(
categore_id int primary key,
categore_name varchar(255)
);

create table products(
product_id int primary key,
product_name varchar(255),
price float,
categore_id int,
foreign key (categore_id) references categories(categore_id)
);

INSERT INTO categories VALUES
(1, 'Điện thoại'),
(2, 'Máy tính'),
(3, 'Phụ kiện');

INSERT INTO products VALUES
(1, 'iPhone 15', 120000, 1),
(2, 'MacBook Air', 200000, 2),
(3, 'Ốp lưng iPhone', 1500, 3);

update products 
set price = 3000
where product_id = 3;

delete from products
where product_id = 1;

select*from products ;

select product_name, price
from products
order by  price DESC;




