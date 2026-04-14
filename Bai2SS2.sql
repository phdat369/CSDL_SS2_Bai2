-- Các lỗi cần phải sửa 
-- 1. Đầu tiên là ở phần email  thì phỉa dùng thêm unique để nhập vào không được trùng và để not null
-- 2. Tiếp theo là ở phần age thì chúng ta nên thêm biến check và để điều kiện là age > 0 để tránh tuổi không hợp lệ

-- Sửa code
use cntt3_database;

create table customers (
   customer_id int,
   full_name varchar(100) not null,
   email varchar(100) not null unique,
   age int check(age>0),
   primary key (customer_id)
);