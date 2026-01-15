-- insert data
insert into categories (category_name, description) values
('Điện thoại & Tablet', 'Các dòng điện thoại thông minh và máy tính bảng mới nhất'),
('Laptop & PC', 'Máy tính xách tay, máy bàn và linh kiện máy tính'),
('Phụ kiện công nghệ', 'Tai nghe, bàn phím, chuột, cáp sạc'),
('Điện gia dụng', 'Thiết bị điện tử dùng trong gia đình'),
('Thiết bị đeo', 'Đồng hồ thông minh, vòng đeo tay sức khỏe');

insert into products (product_name, category_id, price, stock_quantity) values
('iPhone 15 Pro Max', 1, 33500000, 50),
('Samsung Galaxy S24 Ultra', 1, 29990000, 45),
('MacBook Air M2', 2, 24500000, 30),
('Dell XPS 13', 2, 35000000, 20),
('Tai nghe AirPods Pro 2', 3, 5900000, 100),
('Chuột Logitech MX Master 3S', 3, 2500000, 80),
('Robot hút bụi Xiaomi', 4, 8900000, 25),
('Nồi chiên không dầu Philips', 4, 3200000, 40),
('Apple Watch Series 9', 5, 10500000, 60),
('Garmin Fenix 7', 5, 19900000, 15);

insert into customers (customer_name, email, city, join_date) values
('Nguyễn Văn An', 'an.nguyen@email.com', 'Hà Nội', '2023-05-10'),
('Trần Thị Bình', 'binh.tran@email.com', 'Hồ Chí Minh', '2023-06-15'),
('Lê Hoàng Cường', 'cuong.le@email.com', 'Đà Nẵng', '2023-07-20'),
('Phạm Minh Dung', 'dung.pham@email.com', 'Hải Phòng', '2023-08-05'),
('Hoàng Văn Em', 'em.hoang@email.com', 'Cần Thơ', '2023-09-12'),
('Vũ Thị Phương', 'phuong.vu@email.com', 'Hà Nội', '2023-10-30'),
('Đặng Tuấn Giang', 'giang.dang@email.com', 'Hồ Chí Minh', '2023-11-11'),
('Bùi Thị Hương', 'huong.bui@email.com', 'Nha Trang', '2023-12-01'),
('Ngô Văn Ích', 'ich.ngo@email.com', 'Huế', '2024-01-05'),
('Đỗ Thị Kim', 'kim.do@email.com', 'Bình Dương', '2024-02-14');

insert into orders (customer_id, order_date, total_amount, status) values
(1, '2024-01-10', 33500000, 'Completed'),
(1, '2024-02-05', 5900000, 'Completed'),
(2, '2024-01-12', 27000000, 'Completed'),
(3, '2024-01-15', 8900000, 'Processing'),
(4, '2024-01-20', 3200000, 'Cancelled'),
(5, '2024-02-01', 19900000, 'Completed'),
(6, '2024-02-10', 67000000, 'Completed'),
(7, '2024-02-15', 2500000, 'Shipping'),
(8, '2024-02-20', 10500000, 'Completed'),
(9, '2024-02-25', 29990000, 'New');

insert into order_items (order_id, product_id, quantity, unit_price) values
(1, 1, 1, 33500000),
(2, 5, 1, 5900000),
(3, 3, 1, 24500000),
(3, 6, 1, 2500000),
(4, 7, 1, 8900000),
(5, 8, 1, 3200000),
(6, 10, 1, 19900000),
(7, 1, 2, 33500000),
(8, 6, 1, 2500000),
(9, 9, 1, 10500000),
(10, 2, 1, 29990000);

select * from customers;
select * from products;
select * from orders;