create database ss6_bai4;
use ss6_bai4;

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

SELECT SUM(quantity * price) AS total_revenue
FROM order_details;

SELECT AVG(order_total) AS average_order_revenue
FROM (
    SELECT order_id, SUM(quantity * price) AS order_total
    FROM order_details
    GROUP BY order_id
) AS order_totals;

-- Tìm và hiển thị thông tin của đơn hàng có doanh thu cao nhất.
SELECT 
    o.order_id,
    o.order_date,
    c.name AS customer_name,
    c.email AS customer_email,
    SUM(od.quantity * od.price) AS total_revenue
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN order_details od ON o.order_id = od.order_id
GROUP BY o.order_id, o.order_date, c.name, c.email
ORDER BY total_revenue DESC
LIMIT 1;
-- Tìm và hiển thị danh sách 3 sản phẩm bán chạy nhất dựa trên tổng số lượng đã bán.

SELECT 
    p.product_id,
    p.product_name,
    p.price,
    c.catelogie_name,
    SUM(od.quantity) AS total_quantity_sold
FROM products p
JOIN catelogies c ON p.catelogie_id = c.catelogie_id
JOIN order_details od ON p.product_id = od.product_id
GROUP BY p.product_id, p.product_name, p.price, c.catelogie_name
ORDER BY total_quantity_sold DESC
LIMIT 3;