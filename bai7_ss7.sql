CREATE TABLE giao_dich (
    id_giao_dich INT PRIMARY KEY,
    id_khach_hang INT,
    id_san_pham INT,
    ten_san_pham VARCHAR(255),
    danh_muc VARCHAR(100),
    so_luong INT,
    don_gia INT,
    ngay_giao_dich DATE,
    khu_vuc VARCHAR(100)
);

INSERT INTO giao_dich 
(id_giao_dich, id_khach_hang, id_san_pham, ten_san_pham, danh_muc, so_luong, don_gia, ngay_giao_dich, khu_vuc)
VALUES
(1, 101, 1, 'Laptop A', 'Dien tu', 1, 20000000, '2023-01-15', 'Hà Nội'),
(2, 102, 2, 'Dien thoai B', 'Dien tu', 2, 15000000, '2023-02-20', 'TP.HCM'),
(3, 101, 3, 'Ao so mi C', 'Thoi trang', 5, 500000, '2023-03-10', 'Hà Nội'),
(4, 103, 1, 'Laptop A', 'Diên tu', 1, 20000000, '2023-03-12', 'Đà Nẵng'),
(5, 102, 4, 'Quan jean D', 'Thới trang', 3, 700000, '2023-04-05', 'TP.HCM'),
(6, 101, 2, 'Dien thoai B', 'Dien tu', 1, 15000000, '2023-05-08', 'Hà Nội'),
(7, 104, 5, 'Nội cơ điện E', 'Gia dung', 2, 2000000, '2023-05-18', 'TP.HCM'),
(8, 103, 3, 'Ao so mi C', 'Thoi trang', 10, 500000, '2023-06-22', 'Đà Nẵng'),
(9, 102, 1, 'Laptop A', 'Dien tu', 1, 21000000, '2023-07-10', 'TP.HCM'),
(10, 105, 6, 'May xay sinh to F', 'Gia dung', 1, 1500000, '2022-12-01', 'Hà Nội'),
(11, 101, 4, 'Quan jean D', 'Thới trang', 2, 700000, '2023-08-15', 'Hà Nội');

-- 1. Khách hàng VIP năm 2023
SELECT 
    id_khach_hang,
    SUM(so_luong * don_gia) AS tong_chi_tieu_2023
FROM giao_dich
WHERE YEAR(ngay_giao_dich) = 2023
GROUP BY id_khach_hang
HAVING SUM(so_luong * don_gia) > 30000000;

-- 2. Hiệu suất sản phẩm Laptop A theo khu vực
SELECT 
    khu_vuc,
    SUM(so_luong * don_gia) AS tong_doanh_thu,
    SUM(so_luong) AS tong_so_luong
FROM giao_dich
WHERE ten_san_pham = 'Laptop A'
GROUP BY khu_vuc
HAVING SUM(so_luong) >= 1;

-- 3. Danh mục tiềm năng ở TP.HCM
SELECT 
    danh_muc,
    AVG(so_luong * don_gia) AS gia_tri_trung_binh
FROM giao_dich
WHERE khu_vuc = 'TP.HCM'
GROUP BY danh_muc
HAVING AVG(so_luong * don_gia) > 5000000;

-- 4. Khách hàng mua đa dạng sản phẩm năm 2023
SELECT 
    id_khach_hang
FROM giao_dich
WHERE YEAR(ngay_giao_dich) = 2023
GROUP BY id_khach_hang
HAVING COUNT(DISTINCT danh_muc) >= 2;
