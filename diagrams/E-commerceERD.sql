create database if not exists EcommerceDB;
use EcommerceDB;
create table category(
                         category_id int auto_increment primary key ,
                         category_name varchar(100) not null unique
);
create table product(
                        product_id int auto_increment primary key ,
                        category_id int,
                        name varchar(100) not null ,
                        description text,
                        price  decimal(10,2) not null ,
                        stock_quantity int default 0 ,
                        constraint FK_category foreign key(category_id) references category(category_id)

);
create table customer(
                         customer_id int auto_increment primary key ,
                         first_name varchar(100) not null ,
                         last_name varchar(100) not null ,
                         email varchar(255) unique not null ,
                         password varchar(255)  not null
);
create table orders(
                       order_id int auto_increment primary key ,
                       customer_id int,
                       total_amount  decimal(10,2) not null ,
                       order_date timestamp ,
                       staus varchar(50) default 'pending',
                       constraint FK_CustomerOrder foreign key(customer_id) references customer(customer_id)

);
create table order_details(
                              order_details_id int auto_increment primary key ,
                              order_id int,
                              product_id int,
                              quantity int not null,
                              unit_price decimal(10,2) not null ,
                              constraint FK_OrderDetailsOrder foreign key(order_id) references orders(order_id),
                              constraint FK_OrderDetailsProduct foreign key(product_id) references product(product_id)
);

DELIMITER $$
CREATE PROCEDURE FillCategories()
BEGIN
INSERT INTO category (category_name) VALUES
                                         ('Electronics'), ('Clothing'), ('Home & Kitchen'), ('Books'), ('Beauty'), ('Sports');
END$$
DELIMITER ;
CALL FillCategories();
DELIMITER $$
CREATE PROCEDURE FillProducts(IN cnt INT)
BEGIN
    DECLARE i INT DEFAULT 1;
    WHILE i <= cnt DO
            INSERT INTO product (category_id, name, description, price, stock_quantity)
            VALUES (
                       FLOOR(1 + RAND() * 6), -- اختيار قسم عشوائي من 1 لـ 6
                       CONCAT('Product_', i),
                       CONCAT('Description for product number ', i),
                       ROUND(10 + (RAND() * 500), 2), -- سعر عشوائي بين 10 و 510
                       FLOOR(RAND() * 100) -- كمية مخزن عشوائية
                   );
            SET i = i + 1;
END WHILE;
END$$
DELIMITER ;
CALL FillProducts(10000); -- يمكنك تغيير الرقم لـ 10000 لو أردت
#/////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
DELIMITER $$
CREATE PROCEDURE FillCustomers(IN cnt INT)
BEGIN
    DECLARE i INT DEFAULT 1;
    WHILE i <= cnt DO
            INSERT INTO customer (first_name, last_name, email, password)
            VALUES (
                       CONCAT('FirstName_', i),
                       CONCAT('LastName_', i),
                       CONCAT('user', i, '@example.com'),
                       SHA2('password123', 256) -- تشفير وهمي للباسورد
                   );
            SET i = i + 1;
END WHILE;
END$$
DELIMITER ;
CALL FillCustomers(50000);
#//////////////////////////////////////////////////////////////////////
DELIMITER $$
CREATE PROCEDURE FillOrders(IN cnt INT)
BEGIN
    DECLARE i INT DEFAULT 1;
    DECLARE last_ord_id INT;
    DECLARE random_cust_id INT;

    WHILE i <= cnt DO
            SET random_cust_id = FLOOR(1 + RAND() * 5000);

            -- 1. إنشاء الطلب
INSERT INTO orders (customer_id, total_amount, order_date)
VALUES (random_cust_id, 0, TIMESTAMPADD(SECOND, FLOOR(RAND() * 31536000), '2023-01-01 00:00:00'));

SET last_ord_id = LAST_INSERT_ID();

            -- 2. إضافة منتجين عشوائيين لكل طلب في جدول التفاصيل
INSERT INTO order_details (order_id, product_id, quantity, unit_price)
VALUES
    (last_ord_id, FLOOR(1 + RAND() * 1000), FLOOR(1 + RAND() * 3), 50.00),
    (last_ord_id, FLOOR(1 + RAND() * 1000), FLOOR(1 + RAND() * 2), 30.00);

-- 3. تحديث إجمالي مبلغ الطلب (اختياري للواقعية)
UPDATE orders SET total_amount = (SELECT SUM(quantity * unit_price) FROM order_details WHERE order_id = last_ord_id)
WHERE order_id = last_ord_id;

SET i = i + 1;
END WHILE;
END$$
DELIMITER ;
CALL FillOrders(10000);