-- BÀI TẬP THỰC HÀNH 02
-- GEN TỪ AI LẤY DỮ LIỆU TỪ BẢNG VÀ DATA
USE `session10`;
CREATE TABLE products (
    productCode VARCHAR(15) PRIMARY KEY,
    productName VARCHAR(100) NOT NULL,
    productLine VARCHAR(50),
    buyPrice DECIMAL(10,2),
    MSRP DECIMAL(10,2),
    quantityInStock INT,
    vendor VARCHAR(100),
    description TEXT
);


INSERT INTO products 
(productCode, productName, productLine, buyPrice, MSRP, quantityInStock, vendor, description)
VALUES
('P001', 'Laptop Dell XPS 13', 'Laptop', 1500.00, 1800.00, 10, 'Dell', 'Ultrabook cao cấp'),
('P002', 'iPhone 14', 'Phone', 900.00, 1100.00, 25, 'Apple', 'Điện thoại flagship'),
('P003', 'Samsung Galaxy S23', 'Phone', 850.00, 1050.00, 30, 'Samsung', 'Android cao cấp'),
('P004', 'MacBook Pro M2', 'Laptop', 2000.00, 2500.00, 8, 'Apple', 'Laptop cho dev'),
('P005', 'Logitech MX Master 3', 'Accessory', 70.00, 120.00, 50, 'Logitech', 'Chuột không dây xịn');
-- 
CREATE OR REPLACE VIEW `view_product_info` AS

SELECT `productCode` , `productName`, `productLine`, `buyPrice`, `MSRP`
FROM `products`;

SELECT * FROM `view_product_info`;


ALTER VIEW `view_product_info` AS
SELECT `productCode` , `productName`, `productLine`, `buyPrice`, `quantityInStock`
FROM `products`;



CREATE OR REPLACE VIEW `view_product_info` AS

SELECT `productCode` , `productName`, `productLine`, `buyPrice`, `quantityInStock`
FROM `products`
WHERE `quantityInStock` > 3000
WITH CHECK OPTION;

UPDATE `view_product_info`
SET `quantityInStock` = 1000
WHERE `productCode`  = 'P005';

-- Error Code: 1369. CHECK OPTION failed 'session10.view_product_info' st'


