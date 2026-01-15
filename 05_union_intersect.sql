-- create table marketing_leads
create table marketing_leads(
	lead_id serial primary key,
	email varchar(100)
);

insert into marketing_leads (email) values
('an.nguyen@email.com'),
('dung.pham@email.com'),
('khach_moi_a@gmail.com'),
('khach_moi_b@yahoo.com');

-- Gộp danh sách email từ bảng customers và một danh sách email marketing
select email from customers
union
select email from marketing_leads;

-- Tìm khách hàng vừa mua sản phẩm category 'Electronics' vừa mua 'Books'
select customer_name
from customers
where customer_id in (
	select o.customer_id
	from orders o
	join order_items oi on o.order_id = oi.order_id
	join products p on oi.product_id = p.product_id
	join categories cg on p.category_id = cg.category_id
	where cg.category_name = 'Electronics'
	intersect
	select o.customer_id
	from orders o
	join order_items oi on o.order_id = oi.order_id
	join products p on oi.product_id = p.product_id
	join categories cg on p.category_id = cg.category_id
	where cg.category_name = 'Books'
);

-- So sánh danh sách sản phẩm bán chạy tháng này và tháng trước
select 
	p.product_name,
	sum(case when to_char(o.order_date, 'YYYY-MM') = to_char(current_date - interval '1 month', 'YYYY-MM')then oi.quantity else 0 end) as "Tháng trước",
	sum(case when to_char(o.order_date, 'YYYY-MM') = to_char(current_date, 'YYYY-MM') then oi.quantity else 0 end) as "Tháng này"
from products p
left join order_items oi on p.product_id = oi.product_id
left join orders o on oi.order_id = o.order_id
group by p.product_id, p.product_name;

-- Tìm khách hàng có ở cả hai thành phố Hà Nội và TP.HCM (giả sử có bảng customer_addresses)
create table customer_addresses(
	address_id serial primary key,
	customer_id int,
	city varchar(50),
	address_detail varchar(100)
);
insert into customer_addresses (customer_id, city) values 
(1, 'Hà Nội'),
(1, 'Hồ Chí Minh');
insert into customer_addresses (customer_id, city) values
(2, 'Hà Nội');
insert into customer_addresses (customer_id, city) values
(3, 'Hồ Chí Minh');

select c.customer_name
from customers c
where c.customer_id in (
	select customer_id
	from customer_addresses
	where city = 'Hà Nội'
	intersect
	select customer_id
	from customer_addresses
	where city = 'Hồ Chí Minh'
);