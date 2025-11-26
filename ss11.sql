create database sesion11;
use sesion11;

-- bài 1
CREATE TABLE Sach (
    id_sach INT PRIMARY KEY,
    ten_sach NVARCHAR(255),
    tac_gia NVARCHAR(100),
    gia_ban DECIMAL(10, 2)
);

CREATE TABLE ChiTietDonHang (
    id_chi_tiet INT PRIMARY KEY,
    id_don_hang INT,
    id_sach INT,
    so_luong INT
);

INSERT INTO sach (id_sach, ten_sach, tac_gia, gia_ban) VALUES
(101, N'Đắc Nhân Tâm', N'Dale Carnegie', 120000),
(102, N'Nhà Giả Kim', N'Paulo Coelho', 95000),
(103, N'Muôn Kiếp Nhân Sinh', N'Nguyên Phong', 150000),
(104, N'Tư Duy Nhanh và Chậm', N'Daniel Kahneman', 250000);
INSERT INTO ChiTietDonHang (id_chi_tiet, id_don_hang, id_sach, so_luong) VALUES
(1, 501, 102, 1),
(2, 501, 103, 2),
(3, 502, 101, 1),
(4, 503, 102, 3);
SELECT CTDH.id_don_hang AS "ID Đơn Hàng",
    S.ten_sach AS "Tên Sách",
    CTDH.so_luong AS "Số Lượng",
    S.gia_ban AS "Giá Bán (VNĐ)",

    (CTDH.so_luong * S.gia_ban) AS doanh_thu_dong
FROM ChiTietDonHang AS CTD
INNER JOIN Sach AS S ON CTDH.id_sach = S.id_sach
ORDER BY doanh_thu_dong DESC;

-- bài 2

CREATE TABLE KhachHang (
    id_khach_hang INT PRIMARY KEY,
    ho_ten NVARCHAR(100),
    email VARCHAR(100)
);

CREATE TABLE GiaoDich (
    id_giao_dich INT PRIMARY KEY,
    id_khach_hang INT,
    ngay_giao_dich DATE,
    so_tien DECIMAL(10, 2)
);

INSERT INTO KhachHang (id_khach_hang, ho_ten, email) VALUES
(1, N'Nguyễn Văn An', 'an.nguyen@email.com'),
(2, N'Trần Thị Bình', 'binh.tran@email.com'),
(3, N'Lê Minh Cường', 'cuong.le@email.com'),
(4, N'Phạm Thị Dung', 'dung.pham@email.com');
INSERT INTO GiaoDich (id_giao_dich, id_khach_hang, ngay_giao_dich, so_tien) VALUES
(1001, 1, '2023-10-25', 150000),
(1002, 3, '2023-10-26', 95000),
(1003, 1, '2023-10-28', 210000);
SELECT KH.id_khach_hang AS "ID Khách Hàng",
       KH.ho_ten AS "Họ Tên",
       KH.email AS "Email",
    -- Tính TỔNG số tiền đã chi tiêu của khách hàng đó
    SUM(GD.so_tien) AS "Tổng Chi Tiêu (VNĐ)"
FROM KhachHang AS KH
INNER JOIN GiaoDich AS GD ON KH.id_khach_hang = GD.id_khach_hang
GROUP BY KH.id_khach_hang,
         KH.ho_ten,
         KH.email
ORDER BY "Tổng Chi Tiêu (VNĐ)" DESC;

-- bài 3

CREATE TABLE NhanVien (
    id_nhan_vien INT PRIMARY KEY,
    ho_ten NVARCHAR(100),
    chuc_vu NVARCHAR(100),
    id_quan_ly INT
);

INSERT INTO NhanVien (id_nhan_vien, ho_ten, chuc_vu, id_quan_ly) VALUES
(1, N'Nguyễn Thị Mai', N'Giám đốc dự án', NULL),
(2, N'Trần Văn Hùng', N'Trưởng nhóm Kỹ thuật', 1),
(3, N'Lê Bảo Anh', N'Lập trình viên Senior', 2),
(4, N'Phạm Minh Tuấn', N'Lập trình viên Junior', 2),
(5, N'Vũ Thu Trang', N'Trưởng nhóm Kiểm thử', 1);
SELECT NV.ho_ten AS "Tên Nhân Viên",
       NV.chuc_vu AS "Chức Vụ",
    COALESCE(QL.ho_ten, N'Cấp Quản Lý Cao Nhất') AS "Quản Lý Trực Tiếp",
    COALESCE(QL.chuc_vu, N'Tổng Giám Đốc') AS "Chức Vụ Quản Lý"
FROM NhanVien AS NV
LEFT JOIN NhanVien AS QL ON NV.id_quan_ly = QL.id_nhan_vien
ORDER BY "Quản Lý Trực Tiếp" DESC,
    NV.ho_ten ASC;
    
  -- bài 4

 CREATE TABLE SanPham (
    id_san_pham VARCHAR(10) PRIMARY KEY,
    ten_san_pham NVARCHAR(255),
    danh_muc NVARCHAR(100)
);

CREATE TABLE KhoHang (
    id_kho INT PRIMARY KEY,
    id_san_pham VARCHAR(10),
    so_luong_ton INT
);
INSERT INTO SanPham (id_san_pham, ten_san_pham, danh_muc) VALUES
('SP001', N'Điện thoại iPhone 15', N'Điện tử'),
('SP002', N'Laptop Dell XPS', N'Điện tử'),
('SP003', N'Nồi chiên không dầu Philips', N'Gia dụng');
INSERT INTO KhoHang (id_kho, id_san_pham, so_luong_ton) VALUES
(1, 'SP001', 50),
(2, 'SP003', 120),
(3, 'SP004', 30),
(4, 'SP005', 15);
SELECT KH.id_kho AS "ID Kho",
       KH.id_san_pham AS "ID Sản Phẩm Trong Kho",
       KH.so_luong_ton AS "Số Lượng Tồn",
       SP.ten_san_pham AS "Tên Sản Phẩm (Danh Mục)",
       SP.danh_muc AS "Danh Mục (Danh Mục)",

    CASE
        WHEN SP.id_san_pham IS NOT NULL THEN N'Hợp Lệ'
        ELSE N'Dữ Liệu Rác / Cần Xử Lý'
    END AS "Trạng Thái Dữ Liệu"
FROM SanPham AS SP
RIGHT JOIN KhoHang AS KH ON SP.id_san_pham = KH.id_san_pham
ORDER BY "Trạng Thái Dữ Liệu" DESC, 
    KH.id_kho;
    
-- bài 5
  
 CREATE TABLE NhaCungCap (
    id_ncc INT PRIMARY KEY,
    ten_ncc NVARCHAR(100)
);

CREATE TABLE SanPham (
    id_sp INT PRIMARY KEY,
    ten_sp NVARCHAR(100),
    id_ncc INT
);

CREATE TABLE ChiTietDonHang (
    id_don_hang INT,
    id_sp INT,
    so_luong INT,
    PRIMARY KEY (id_don_hang, id_sp)
);

INSERT INTO NhaCungCap (id_ncc, ten_ncc) VALUES (1, N'Vinamilk'), (2, N'Orion'), (3, N'Acecook');
INSERT INTO SanPham (id_sp, ten_sp, id_ncc) VALUES (101, N'Sữa tươi tiệt trùng', 1), (102, N'Sữa chua Probi', 1), (201, N'Bánh Chocopie', 2), (301, N'Mì Hảo Hảo', 3);
INSERT INTO ChiTietDonHang (id_don_hang, id_sp, so_luong) VALUES (1001, 101, 5), (1001, 301, 10), (1002, 201, 3), (1003, 102, 12), (1003, 101, 4);

WITH HieuSuatSanPham AS (
    SELECT
        NCC.ten_ncc,
        SP.ten_sp,
        SUM(CTDH.so_luong) AS Tong_So_Luong_Ban,
        RANK() OVER (
            PARTITION BY NCC.ten_ncc
            ORDER BY SUM(CTDH.so_luong) DESC
        ) AS Hang_Xep_Hang
    FROM NhaCungCap AS NCC
    INNER JOIN SanPham AS SP ON NCC.id_ncc = SP.id_ncc
    INNER JOIN ChiTietDonHang AS CTDH ON SP.id_sp = CTDH.id_sp
    GROUP BY NCC.ten_ncc,
             SP.ten_sp
)

SELECT ten_ncc AS "Tên Nhà Cung Cấp",
       ten_sp AS "Sản Phẩm Bán Chạy Nhất",
       Tong_So_Luong_Ban AS "Tổng Số Lượng Bán"
FROM HieuSuatSanPham
WHERE Hang_Xep_Hang = 1
ORDER BY Tong_So_Luong_Ban DESC;

-- bài 6

CREATE TABLE KhachHang (
    id_kh INT PRIMARY KEY,
    ho_ten NVARCHAR(100),
    kenh_dang_ky NVARCHAR(50),
    id_nguoi_gioi_thieu INT
);
INSERT INTO KhachHang (id_kh, ho_ten, kenh_dang_ky, id_nguoi_gioi_thieu) VALUES
(1, N'An', 'Facebook Ads', NULL),
(2, N'Bình', N'Chi nhánh', NULL),
(3, N'Cường', N'Bạn bè giới thiệu', 1),
(4, N'Dũng', 'Google Ads', NULL),
(5, N'Giang', N'Bạn bè giới thiệu', 2),
(6, N'Hương', N'Bạn bè giới thiệu', 1);
SELECT
    B.kenh_dang_ky AS "Kênh Đăng Ký Ban Đầu",
    COUNT(A.id_kh) AS "Tổng Số Lượt Giới Thiệu Thành Công"
FROM KhachHang AS A 
INNER JOIN KhachHang AS B 
		ON A.id_nguoi_gioi_thieu = B.id_kh
GROUP BY B.kenh_dang_ky
ORDER BY "Tổng Số Lượt Giới Thiệu Thành Công" DESC;

 -- bài 7

    USE sakila;

SELECT
    C.name AS Ten_The_Loai,
    COUNT(R.rental_id) AS So_Luot_Thue
FROM
    category AS C
INNER JOIN
    film_category AS FC ON C.category_id = FC.category_id
INNER JOIN
    film AS F ON FC.film_id = F.film_id
INNER JOIN
    inventory AS I ON F.film_id = I.film_id
INNER JOIN
    rental AS R ON I.inventory_id = R.inventory_id
GROUP BY
    C.name
ORDER BY
    So_Luot_Thue DESC
LIMIT 5;

SELECT
    F.title AS Ten_Phim_Chua_Nhap
FROM
    film AS F
-- LEFT JOIN để giữ lại TẤT CẢ phim, kể cả những phim không có trong kho (inventory)
LEFT JOIN
    inventory AS I ON F.film_id = I.film_id
-- Lọc những phim KHÔNG có bản sao nào trong kho (inventory_id IS NULL)
WHERE
    I.inventory_id IS NULL
ORDER BY
    F.title;

-- bài 8

USE sakila;

SELECT
    C1.first_name || ' ' || C1.last_name AS Ten_Khach_Hang_1,
    C2.first_name || ' ' || C2.last_name AS Ten_Khach_Hang_2,
    C1.email AS Email_Khach_Hang_1,
    City.city AS Ten_Thanh_Pho
FROM
    customer AS C1
-- Nối với bảng address để lấy city_id của khách hàng 1
INNER JOIN
    address AS A1 ON C1.address_id = A1.address_id
-- SELF JOIN với customer (C2) để tìm khách hàng khác
INNER JOIN
    customer AS C2 ON C1.customer_id < C2.customer_id -- Loại bỏ cặp trùng lặp và tự nối
-- Nối với bảng address để lấy city_id của khách hàng 2
INNER JOIN
    address AS A2 ON C2.address_id = A2.address_id
-- Nối với bảng city để lấy tên thành phố
INNER JOIN
    city ON A1.city_id = A2.city_id AND A1.city_id = city.city_id -- Đảm bảo họ sống cùng thành phố
WHERE
    A1.city_id = A2.city_id -- Đảm bảo cùng thành phố
ORDER BY
    City.city, Ten_Khach_Hang_1, Ten_Khach_Hang_2;
    
    
    -- bài 9
    
    
USE sakila;

-- CTE 1: Ma trận Thị trường Tiềm năng (Tất cả các cặp Category x Country)
WITH PotentialMarket AS (
    SELECT
        C.country_id,
        C.country AS Ten_Quoc_Gia,
        CAT.category_id,
        CAT.name AS Ten_The_Loai
    FROM
        country AS C
    CROSS JOIN
        category AS CAT
),

-- CTE 2: Hiệu suất Thực tế (Tổng số lượt thuê cho mỗi cặp Category x Country thực tế)
ActualPerformance AS (
    SELECT
        CR.country_id,
        CT.name AS Ten_The_Loai,
        COUNT(R.rental_id) AS Tong_So_Luot_Thue_Thuc_Te
    FROM
        rental AS R
    INNER JOIN
        inventory AS I ON R.inventory_id = I.inventory_id
    INNER JOIN
        film_category AS FC ON I.film_id = FC.film_id
    INNER JOIN
        category AS CT ON FC.category_id = CT.category_id
    INNER JOIN
        customer AS CU ON R.customer_id = CU.customer_id
    INNER JOIN
        address AS AD ON CU.address_id = AD.address_id
    INNER JOIN
        city AS CI ON AD.city_id = CI.city_id
    INNER JOIN
        country AS CR ON CI.country_id = CR.country_id
    GROUP BY
        CR.country_id,
        CT.name
)

-- Kết hợp Ma trận Tiềm năng với Hiệu suất Thực tế
SELECT
    PM.Ten_Quoc_Gia,
    PM.Ten_The_Loai,
    -- Thay thế NULL bằng 0 (các cơ hội bị bỏ lỡ)
    COALESCE(AP.Tong_So_Luot_Thue_Thuc_Te, 0) AS Tong_So_Luot_Thue
FROM
    PotentialMarket AS PM
-- LEFT JOIN để giữ lại TẤT CẢ các cặp từ Ma trận Tiềm năng
LEFT JOIN
    ActualPerformance AS AP
    ON PM.country_id = (SELECT country_id FROM country WHERE country = AP.Ten_Quoc_Gia) -- Đảm bảo khớp quốc gia
    AND PM.Ten_The_Loai = AP.Ten_The_Loai
ORDER BY
    Tong_So_Luot_Thue ASC, -- Đặt các cơ hội bị bỏ lỡ lên đầu (0 lượt thuê)
    PM.Ten_Quoc_Gia,
    PM.Ten_The_Loai;