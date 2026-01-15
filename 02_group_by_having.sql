select * from orders;
select * from products;
-- Tìm các khách hàng có từ 3 đơn hàng trở lên
select c.customer_name as "Tên khách hàng", count(o.order_id) as "Số đơn hàng"
from customers c join orders o on c.customer_id = o.customer_id
group by c.customer_id, c.customer_name
having count(o.order_id) >= 3;

-- Liệt kê các danh mục có tổng số lượng sản phẩm tồn kho > 100
select cg.category_name as "Tên danh mục", sum(p.stock_quantity) as "Số lượng sản phẩm tồn kho"
from categories cg join products p on cg.category_id = p.category_id
group by cg.category_id, cg.category_name
having sum(p.stock_quantity) > 100;

-- Tìm các thành phố có số khách hàng >= 5
select city as "Tên thành phố", count(customer_id) as "Số khách hàng" 
from customers
group by city
having count(customer_id) >= 5;

-- Liệt kê các sản phẩm có tổng số lượng bán ra > 50
select p.product_name, sum(oi.quantity)
from products p join order_items oi on p.product_id = oi.product_id
group by p.product_id
having sum(oi.quantity) > 50;