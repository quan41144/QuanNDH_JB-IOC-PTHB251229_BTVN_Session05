select * from orders;
-- Hiển thị thông tin đơn hàng kèm tên khách hàng và email (INNER JOIN)
select c.customer_name, c.email, o.order_date, o.total_amount, o.status
from orders o inner join customers c on o.customer_id = c.customer_id;

-- Liệt kê tất cả khách hàng và số đơn hàng của họ (LEFT JOIN)
select c.customer_name as "Tên khách hàng", count(o.order_id) as "Số đơn hàng"
from customers c left join orders o on c.customer_id = o.customer_id
group by c.customer_id, c.customer_name
order by "Số đơn hàng" desc;

-- Hiển thị tất cả sản phẩm và số lượng đã bán (LEFT JOIN)
select p.product_name as "Tên sản phẩm", sum(oi.quantity) as "Số lượng đã bán"
from products p left join order_items oi on p.product_id = oi.product_id
group by p.product_id, p.product_name;

-- Liệt kê tất cả danh mục và số sản phẩm trong mỗi danh mục (LEFT JOIN)
select cg.category_name as "Tên danh mục", count(p.product_id)
from categories cg left join products p on cg.category_id = p.category_id
group by cg.category_id, cg.category_name;