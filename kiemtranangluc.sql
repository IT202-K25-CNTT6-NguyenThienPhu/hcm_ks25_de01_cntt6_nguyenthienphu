CREATE DATABASE SalesManagement;
USE SalesManagement;

-- tạo bảng khách hàng
CREATE TABLE customer(
	maKH VARCHAR(10) PRIMARY KEY,
    hoten VARCHAR(100) NOT NULL,
    email VARCHAR(100),
    sodienthoai VARCHAR(11),
    diachi VARCHAR(200)
);

-- tạo bảng sản phẩm
CREATE TABLE product(
	maSP VARCHAR(10) PRIMARY KEY,
    tenSP VARCHAR(100) NOT NULL,
    hangsanxuat VARCHAR(100),
    dongia DECIMAL(20,2) NOT NULL,
    soluongtonkho INT DEFAULT 0
);

-- bảng đơn hàng
CREATE TABLE orderDH(
	maDH VARCHAR(10) PRIMARY KEY,
    ngaydathang DATE NOT NULL,
    tongtien DECIMAL(20,2) DEFAULT 0,
    maKH VARCHAR(10),
    FOREIGN KEY (maKH) REFERENCES customer(maKH)
);

-- bảng chi tiết đơn hàng
CREATE TABLE order_detail(
	maDH VARCHAR(10) PRIMARY KEY,
    maSP VARCHAR(10),
    soluongmua INT NOT NULL,
    giaban DECIMAL(20,2) NOT NULL,
    FOREIGN KEY (maDH) REFERENCES orderDH(maDH),
    FOREIGN KEY (maSP) REFERENCES product(maSP)
);

-- Alter: Thêm cột Ghi chú (kiểu văn bản) vào bảng Order
ALTER TABLE orderDH
ADD ghichu VARCHAR(500);

-- Alter: Đổi tên cột Hãng sản xuất thành Nha San Xuat
ALTER TABLE product 
RENAME COLUMN hangsanxuat TO nhasanxuat;

-- PHẦN 3
-- tạo bảng khách hàng
INSERT INTO customer 
VALUES
('KH001','Nguyễn Thiên Phú','phu@gmail.com','0939916120','Tiền Giang'),
('KH002','Nguyễn Kim Bảo Ngân','ngan@gmail.com','0934567898','TPHCM'),
('KH003','Trần Thị B','phu@gmail.com','0345678912','Đồng Tháp'),
('KH004','Lê Văn C','phu@gmail.com',NULL,'Cần Thơ'),
('KH005','Dương Quốc A','phu@gmail.com',NULL,'Vĩnh Long');

-- bảng sản phẩm 
INSERT INTO product
VALUES
('SP001','Legion 5 pro Y9000P','Lenovo',40000000,1),
('SP002','Macbook M1 Pro','Apple',50000000,10),
('SP003','Iphone 17 pro max','Apple',38000000,30),
('SP004','Oppo Find X9 ultra','Oppo',50000000,100),
('SP005','Galaxy S26 ultra','Samsung',40000000,20);

-- bang orderDH
INSERT INTO orderDH(maDH,ngaydathang,tongtien,maKH)
VALUES
('OR001','2026-04-28',40000000,'KH001'),
('OR002','2023-11-22',50000000,'KH002'),
('OR003','2024-12-28',38000000,'KH001'),
('OR004','2026-02-12',50000000,'KH004'),
('OR005','2024-06-28',40000000,'KH003');

-- bang chi tiet don hang 
INSERT INTO order_detail 
VALUES
('OR001','SP001',1,40000000),
('OR002','SP002',1,50000000),
('OR003','SP003',1,38000000),
('OR004','SP004',1,50000000),
('OR005','SP005',2,40000000);

-- tang 10% cho sàn phẩm hãng Apple
UPDATE product 
SET dongia = dongia * 1.10
WHERE nhasanxuat = 'Apple';

-- xóa khách hàng chưa để lại SĐT
DELETE FROM customer 
WHERE sodienthoai IS NULL;

-- PHẦN 4
-- tìm sp có đơn giá khoảng 10 đến 20 triệu
SELECT * FROM  product
WHERE dongia BETWEEN 10000000 AND 20000000;

-- liệt kê danh sách đơn hàng có mã là OR001 
SELECT * FROM orderDH
WHERE maDH = 'OR001';

-- tìm danh sách các mã đơn hàng và ngày đặt hàng của những khách hàng có địa chỉ ở TPHCM
SELECT o.maDH, o.ngaydathang, o.hoten, o.diachi FROM orderDH o
JOIN customer c ON o.maKH = c.maKH
WHERE c.diachi = TPHCM;

-- Drop: Viết câu lệnh xóa bảng Order_Detail và bảng Order
DROP TABLE IF EXISTS order_detail;
DROP TABLE IF EXISTS orderDH;
