/* =========================================================
   FILE: course_registration.sql
   MÔ TẢ:
   Bài thực hành tổng hợp SQL
   Chủ đề: Kiểu dữ liệu – Ràng buộc – DDL
   ========================================================= */


/* =========================================================
   PHẦN 1 – TẠO CƠ SỞ DỮ LIỆU
   ========================================================= */

-- Xóa CSDL nếu đã tồn tại (tránh lỗi khi chạy lại)
DROP DATABASE IF EXISTS course_registration;

-- Tạo CSDL mới
CREATE DATABASE course_registration;

-- Sử dụng CSDL vừa tạo
USE course_registration;


/* =========================================================
   PHẦN 2 – TẠO BẢNG THEO LƯỢC ĐỒ QUAN HỆ
   (Định kiểu dữ liệu + ràng buộc)
   ========================================================= */


/* -------------------------
   BẢNG: SinhVien
   ------------------------- */
CREATE TABLE SinhVien (
    -- Mã sinh viên: số nguyên, tự tăng
    student_id INT AUTO_INCREMENT,

    -- Họ tên sinh viên: không được để trống
    full_name VARCHAR(100) NOT NULL,

    -- Ngày sinh
    date_of_birth DATE,

    -- Giới tính: chỉ cho phép M hoặc F
    gender CHAR(1),

    -- Email sinh viên
    email VARCHAR(100),

    -- Khóa chính
    CONSTRAINT pk_sinhvien PRIMARY KEY (student_id),

    -- Email không được trùng
    CONSTRAINT uq_sinhvien_email UNIQUE (email),

    -- Ràng buộc kiểm tra giới tính
    CONSTRAINT ck_sinhvien_gender CHECK (gender IN ('M', 'F'))
);


/* -------------------------
   BẢNG: MonHoc
   ------------------------- */
CREATE TABLE MonHoc (
    -- Mã môn học
    course_id INT,

    -- Tên môn học
    course_name VARCHAR(100) NOT NULL,

    -- Số tín chỉ
    credits INT,

    -- Khóa chính
    CONSTRAINT pk_monhoc PRIMARY KEY (course_id)
);


/* -------------------------
   BẢNG: DangKy
   ------------------------- */
CREATE TABLE DangKy (
    -- Mã đăng ký
    registration_id INT AUTO_INCREMENT,

    -- Mã sinh viên (khóa ngoại)
    student_id INT NOT NULL,

    -- Mã môn học (khóa ngoại)
    course_id INT NOT NULL,

    -- Học kỳ (ví dụ: 2024HK1)
    semester VARCHAR(10),

    -- Ngày đăng ký
    registration_date DATE NOT NULL,

    -- Khóa chính
    CONSTRAINT pk_dangky PRIMARY KEY (registration_id),

    -- Khóa ngoại tới SinhVien
    CONSTRAINT fk_dangky_sinhvien
        FOREIGN KEY (student_id)
        REFERENCES SinhVien(student_id),

    -- Khóa ngoại tới MonHoc
    CONSTRAINT fk_dangky_monhoc
        FOREIGN KEY (course_id)
        REFERENCES MonHoc(course_id)
);


/* =========================================================
   PHẦN 3 – CHỈNH SỬA BẢNG (ALTER TABLE – NÂNG CAO)
   ========================================================= */


/* 1. Thêm cột số điện thoại cho bảng SinhVien */
ALTER TABLE SinhVien
ADD phone VARCHAR(15);


/* 2. Bổ sung ràng buộc NOT NULL cho email */
ALTER TABLE SinhVien
MODIFY email VARCHAR(100) NOT NULL;


/* 3. Thay đổi kiểu dữ liệu của cột semester */
ALTER TABLE DangKy
MODIFY semester VARCHAR(20);


/* 4. Thêm ràng buộc CHECK cho số tín chỉ */
ALTER TABLE MonHoc
ADD CONSTRAINT ck_monhoc_credits CHECK (credits > 0);


/* 5. Thêm giá trị mặc định cho ngày đăng ký */
ALTER TABLE DangKy
MODIFY registration_date DATE DEFAULT (CURRENT_DATE);


/* =========================================================
   PHẦN 4 – KIỂM TRA CẤU TRÚC BẢNG
   ========================================================= */

-- Kiểm tra cấu trúc bảng SinhVien
DESCRIBE SinhVien;

-- Kiểm tra cấu trúc bảng MonHoc
DESCRIBE MonHoc;

-- Kiểm tra cấu trúc bảng DangKy
DESCRIBE DangKy;


/* =========================================================
   KẾT THÚC FILE
   ========================================================= */
   -- Bài làm 
   -- PHẦN 1 – THÊM DỮ LIỆU (INSERT)
   INSERT INTO SinhVien (full_name, date_of_birth, gender, email, phone) VALUES
('Nguyen Van A', '2004-01-15', 'M', 'a@gmail.com', '0901111111'),
('Tran Thi B', '2004-02-20', 'F', 'b@gmail.com', '0902222222'),
('Le Van C', '2003-12-10', 'M', 'c@gmail.com', '0903333333'),
('Pham Thi D', '2004-03-05', 'F', 'd@gmail.com', '0904444444'),
('Hoang Van E', '2003-11-22', 'M', 'e@gmail.com', '0905555555'),
('Vu Thi F', '2004-04-18', 'F', 'f@gmail.com', '0906666666'),
('Do Van G', '2003-10-09', 'M', 'g@gmail.com', '0907777777'),
('Bui Thi H', '2004-05-30', 'F', 'h@gmail.com', '0908888888'),
('Dang Van I', '2003-09-14', 'M', 'i@gmail.com', '0909999999'),
('Ngo Thi K', '2004-06-01', 'F', 'k@gmail.com', '0910000000');
INSERT INTO MonHoc (course_id, course_name, credits) VALUES
(101, 'Co so du lieu', 3),
(102, 'Lap trinh C', 4),
(103, 'Lap trinh Java', 3),
(104, 'He dieu hanh', 3),
(105, 'Mang may tinh', 3),
(106, 'Cau truc du lieu', 4),
(107, 'Phan tich thiet ke HTTT', 3),
(108, 'Lap trinh Web', 3),
(109, 'Tri tue nhan tao', 3),
(110, 'An toan thong tin', 3);
INSERT INTO DangKy (student_id, course_id, semester, registration_date) VALUES
(1, 101, '2024HK1', '2024-08-01'),
(2, 102, '2024HK1', '2024-08-02'),
(3, 103, '2024HK1', '2024-08-03'),
(4, 104, '2024HK1', '2024-08-04'),
(5, 105, '2024HK1', '2024-08-05'),
(6, 106, '2024HK2', '2024-12-01'),
(7, 107, '2024HK2', '2024-12-02'),
(8, 108, '2024HK2', '2024-12-03'),
(9, 109, '2024HK2', '2024-12-04'),
(10, 110, '2024HK2', '2024-12-05');
-- PHẦN 2 – XEM DỮ LIỆU (SELECT)
SELECT student_id, full_name
FROM SinhVien;
SELECT course_name, credits
FROM MonHoc;
SELECT student_id, course_id
FROM DangKy;
-- PHẦN 3 – CẬP NHẬT DỮ LIỆU (UPDATE)
UPDATE SinhVien
SET email = 'newemail@gmail.com'
WHERE student_id = 1;
-- PHẦN 3 – CẬP NHẬT DỮ LIỆU (UPDATE)
UPDATE SinhVien
SET email = 'newemail@gmail.com'
WHERE student_id = 1;
UPDATE MonHoc
SET credits = 5
WHERE course_id = 102;
UPDATE DangKy
SET semester = '2025HK1'
WHERE registration_id = 1;
-- PHẦN 4 – XÓA DỮ LIỆU (DELETE)
DELETE FROM DangKy
WHERE registration_id = 10;
DELETE FROM DangKy
WHERE student_id = 9;

DELETE FROM SinhVien
WHERE student_id = 9;

   