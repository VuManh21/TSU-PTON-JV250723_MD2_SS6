create database ss6_bai2;
use ss6_bai2;

create table customers(
customer_id int primary key not null,
name varchar(255),
email varchar(255)
);

create table orders(
order_id int primary key not null,
order_date date,
customer_id int not null,
foreign key(customer_id) references customers(customer_id)
);

create table catelogies (
catelogie_id int primary key not null,
catelogie_name varchar(255)
);

create table  products(
product_id int primary key not null,
product_name varchar(255),
price float not null,
catelogie_id int not null,
foreign key(catelogie_id) references catelogies(catelogie_id)
);

create table  order_details(
order_id int,
foreign key(order_id) references orders(order_id),
product_id int,
foreign key(product_id) references products(product_id),
quantity int ,
price float
);

insert into customers(customer_id,name,email) values
(1, 'Nguyen Van A', 'nguyenvana@gmail.com'),
(2, 'Vu Van B', 'vuvanb@gmail.com');


-- Thêm dữ liệu cho bảng categories 
INSERT INTO catelogies(catelogie_id, catelogie_name) VALUES
(1, 'Điện tử'),
(2, 'Thời trang'),
(3, 'Sách');

-- Thêm dữ liệu cho bảng products
INSERT INTO products(product_id, product_name, price, catelogie_id) VALUES
(1, 'iPhone 14', 25000000, 1),
(2, 'Samsung Galaxy', 15000000, 1),
(3, 'Áo thun', 250000, 2),
(4, 'Quần jean', 450000, 2),
(5, 'Sách lập trình', 120000, 3),
(6, 'Sách kinh tế', 80000, 3);

-- Thêm dữ liệu cho bảng orders
INSERT INTO orders(order_id, order_date, customer_id) VALUES
(1, '2024-01-15', 1),
(2, '2024-01-20', 1),
(3, '2024-02-01', 2),
(4, '2024-02-15', 2);

-- Thêm dữ liệu cho bảng order_details
INSERT INTO order_details(order_id, product_id, quantity, price) VALUES
(1, 1, 1, 25000000),
(1, 3, 2, 250000),
(2, 5, 1, 120000),
(2, 6, 2, 80000),
(3, 2, 1, 15000000),
(3, 4, 1, 450000),
(4, 3, 3, 250000);
SELECT DISTINCT 
    c.customer_id,
    c.name,
    c.email
FROM customers c
INNER JOIN orders o ON c.customer_id = o.customer_id;

SELECT 
    c.customer_id,
    c.name,
    c.email
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;


SELECT 
    c.customer_id,
    c.name as customer_name,
    c.email,
    SUM(od.quantity * od.price) as total_revenue
FROM customers c
INNER JOIN orders o ON c.customer_id = o.customer_id
INNER JOIN order_details od ON o.order_id = od.order_id
GROUP BY c.customer_id, c.name, c.email
ORDER BY total_revenue DESC;


SELECT DISTINCT
    c.customer_id,
    c.name as customer_name,
    c.email,
    p.product_name,
    od.price as product_price
FROM customers c
INNER JOIN orders o ON c.customer_id = o.customer_id
INNER JOIN order_details od ON o.order_id = od.order_id
INNER JOIN products p ON od.product_id = p.product_id
WHERE od.price = (
    SELECT MAX(price) 
    FROM order_details
);