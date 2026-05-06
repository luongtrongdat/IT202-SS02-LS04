CREATE DATABASE it202_ss02_ls04;
USE it202_ss02_ls04;

-- Giải pháp 1: Dùng lệnh ALTER TABLE users modify phone varchar(15)
-- Giải pháp 2: Tạo một cột tạm thời Phone_v2, đồng bộ dữ liệu từ cột cũ sang, sau đó mới đổi tên cột để giảm thiểu thời gian khóa bảng chính
ALTER TABLE users 
	ADD COLUMN phoneNew VARCHAR(15);
UPDATE users SET phoneNew = LPAD(CAST(phone AS CHAR), 10, '0');
ALTER TABLE users 
	DROP COLUMN phone;
ALTER TABLE users 
	RENAME COLUMN phoneNew TO phone;
ALTER TABLE users modify phone varchar(15) not null unique;