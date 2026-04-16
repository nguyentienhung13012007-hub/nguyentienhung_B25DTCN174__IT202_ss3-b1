/*
 thiếu mệnh đề WHERE: lệnh UPDATE được thiết kế để tác động lên 
    tất cả các dòng trong bảng trừ khi bạn giới hạn phạm vi của nó.
   
*/
CREATE DATABASE cntt3_b1;
USE cntt3_b1;

CREATE TABLE PRODUCTS (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(100),
    Category VARCHAR(50),
    OriginalPrice DECIMAL(18, 2)
);

insert into PRODUCTS (ProductID, ProductName, Category, OriginalPrice)
values
(1, 'iPhone 15', 'Electronics', 20000000),
(2, 'Samsung Refrigerator', 'Electronics', 15000000),
(3, 'Water Spinach', 'Food', 10000),
(4, 'Filtered Fresh Milk', 'Food', 28000);


update PRODUCTS
set OriginalPrice = OriginalPrice * 0.9
where Category = 'Electronics';