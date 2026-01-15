-- Create database SaleShopDB
create database SaleShopDB;
-- Create table categories
create table categories(
	category_id serial primary key,
	category_name varchar(100),
	description text
);
-- Create table customers
create table customers(
	customer_id serial primary key,
	customer_name varchar(50) not null,
	email varchar(100) not null unique,
	city varchar(50),
	join_date date default current_date
);
-- Create table products
create table products(
	product_id serial primary key,
	product_name varchar(100) not null,
	category_id int references categories(category_id),
	price numeric(10,2),
	stock_quantity int check(stock_quantity >= 0)
);
-- Create table orders
create table orders(
	order_id serial primary key,
	customer_id int not null references customers(customer_id),
	order_date date default current_date,
	total_amount numeric(10,2) check(total_amount >= 0),
	status varchar(20)
);
-- Create table order_items
create table order_items(
	item_id serial primary key,
	order_id int not null references orders(order_id),
	product_id int not null references products(product_id),
	quantity int check(quantity > 0),
	unit_price numeric(10,2)
);

-- Liệt kê danh sách sản phẩm với tên sản phẩm được đặt ALIAS là "Tên SP", giá được đặt ALIAS là "Đơn giá"
select product_name as "Tên SP", price as "Đơn giá" from products;

-- Tính tổng số khách hàng theo từng thành phố
select city as "Thành phố", count(customer_id) as "Tổng số khách hàng" from customers group by city;

-- Tìm giá cao nhất, thấp nhất và trung bình của sản phẩm theo từng danh mục
select category_name as "Tên danh mục", max(price) as "Giá cao nhất", min(price) as "Giá thấp nhất", avg(price) as "Giá trung bình"
from categories cg join products p on cg.category_id = p.category_id
group by cg.category_id, cg.category_name;

-- Đếm số đơn hàng theo từng trạng thái
select status as "Trạng thái", count(order_id) as "Số đơn hàng"
from orders
group by status;