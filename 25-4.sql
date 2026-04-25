create database ko;
use ko;
CREATE TABLE customers (
    id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    phone VARCHAR(20) UNIQUE,
    address VARCHAR(200),
    customer_type ENUM('Normal','VIP') NOT NULL
);
CREATE TABLE products (
    id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50) NOT NULL,
    price DECIMAL(10,2) NOT NULL CHECK (price >= 0),
    stock INT NOT NULL CHECK (stock >= 0)
);
CREATE TABLE orders (
    id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT NOT NULL,
    order_date DATE NOT NULL,
    status ENUM('completed','cancelled') NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customers(id)
);
CREATE TABLE order_details (
    id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL CHECK (quantity > 0),
    total_price DECIMAL(10,2) NOT NULL CHECK (total_price >= 0),
    FOREIGN KEY (order_id) REFERENCES orders(id),
    FOREIGN KEY (product_id) REFERENCES products(id)
);
INSERT INTO customers (full_name, phone, address, customer_type) VALUES
('Nguyen Van A','0901111111','Ha Noi','Normal'),
('Tran Thi B','0902222222','Hai Phong','VIP'),
('Le Van C','0903333333','Da Nang','Normal'),
('Pham Thi D','0904444444','Ha Noi','VIP'),
('Hoang Van E','0905555555','Hue','Normal'),
('Do Thi F','0906666666','Ha Noi','Normal'),
('Nguyen Van G','0907777777','HCM','Normal');
INSERT INTO products (product_name, category, price, stock) VALUES
('Laptop Dell','Electronics',1500,10),
('Laptop HP','Electronics',1200,5),
('Smartphone Samsung','Electronics',800,0), -- stock = 0
('Tivi LG','Electronics',1000,3),
('Bàn gỗ','Furniture',200,15),
('Ghế Sofa','Furniture',500,7),
('Tủ lạnh Toshiba','Electronics',900,4),
('Áo sơ mi','Clothing',30,20),
('Quần Jeans','Clothing',40,25),
('Giày Nike','Clothing',100,12);
INSERT INTO orders (customer_id, order_date, status) VALUES
(1,'2026-04-01','completed'),
(2,'2026-04-02','completed'),
(3,'2026-04-03','cancelled'),
(4,'2026-04-04','completed'),
(7,'2026-04-05','completed');
INSERT INTO order_details (order_id, product_id, quantity, total_price) VALUES
(1,1,2,3000),
(1,5,1,200),
(1,8,3,90),
(2,2,1,1200),
(2,9,2,80),
(3,4,1,1000),
(4,6,2,1000),
(4,10,1,100),
(5,1,1,1500),
(5,7,1,900),
(5,9,1,40),
(5,8,2,60);
UPDATE products
SET stock = stock - 5
WHERE id = 1 AND stock >= 5;
