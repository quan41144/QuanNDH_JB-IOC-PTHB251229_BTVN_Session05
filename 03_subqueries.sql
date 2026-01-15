select * from orders;
-- Tìm khách hàng có tổng giá trị đơn hàng cao nhất
select c.customer_name, sum(o.total_amount) as total_spent
from customers c join orders o on c.customer_id = o.customer_id
group by c.customer_id, c.customer_name
having sum(o.total_amount) = (
	select max(total_spent)
	from (
		select sum(total_amount) as total_spent
		from orders
		group by customer_id
	)
);

-- Liệt kê sản phẩm chưa từng được bán
select p.product_name as "Tên sản phẩm"
from products p left join order_items oi on p.product_id = oi.product_id
where oi.order_id is null;

-- Tìm khách hàng có đơn hàng đầu tiên trong tháng hiện tại
select c.customer_name as "Tên khách hàng", min(o.order_date) as "Ngày đơn hàng đầu tiên"
from customers c join orders o on c.customer_id = o.customer_id
group by c.customer_id, c.customer_name
having to_char(min(o.order_date), 'YYYY-MM') = to_char(current_date, 'YYYY-MM');

-- Liệt kê sản phẩm có giá cao hơn giá trung bình của danh mục đó
select p.product_name as "Tên SP", p.price as "Giá bán"
from products p join (
	select category_id, avg(price) as avg_price
	from products
	group by category_id
) as avg_tab on p.category_id = avg_tab.category_id
where p.price > avg_tab.avg_price;