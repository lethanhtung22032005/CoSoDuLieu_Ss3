CREATE DATABASE IF NOT EXISTS student_db;
USE student_db;

/* =====================================
   2. BÀI 1 – STUDENT
   Tạo bảng + thêm + xem
===================================== */
CREATE TABLE Student (
    student_id INT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    date_of_birth DATE,
    email VARCHAR(100) UNIQUE
);

INSERT INTO Student (student_id, full_name, date_of_birth, email)
VALUES
(1, 'Nguyễn Văn An', '2003-05-12', 'an.nguyen@gmail.com'),
(2, 'Trần Thị Bình', '2004-09-20', 'binh.tran@gmail.com'),
(3, 'Lê Minh Cường', '2003-12-01', 'cuong.le@gmail.com'),
(5, 'Sinh Viên Nhập Nhầm', '2000-01-01', 'sai@gmail.com');

SELECT * FROM Student;
SELECT student_id, full_name FROM Student;
UPDATE Student
SET email = 'cuong.le_new@gmail.com'
WHERE student_id = 3;

UPDATE Student
SET date_of_birth = '2004-10-15'
WHERE student_id = 2;

DELETE FROM Student
WHERE student_id = 5;

SELECT * FROM Student;

CREATE TABLE Subject (
    subject_id INT PRIMARY KEY,
    subject_name VARCHAR(100) NOT NULL,
    credit INT CHECK (credit > 0)
);

INSERT INTO Subject (subject_id, subject_name, credit)
VALUES
(1, 'Cơ sở dữ liệu', 3),
(2, 'Lập trình C', 4),
(3, 'Cấu trúc dữ liệu', 3);

UPDATE Subject
SET credit = 5
WHERE subject_id = 2;

UPDATE Subject
SET subject_name = 'Hệ quản trị CSDL'
WHERE subject_id = 1;

SELECT * FROM Subject;

SELECT subject_id, subject_name, credit
FROM Subject
WHERE credit >= 4;

CREATE TABLE Enrollment (
    student_id INT,
    subject_id INT,
    enroll_date DATE,

    PRIMARY KEY (student_id, subject_id),

    FOREIGN KEY (student_id) REFERENCES Student(student_id),
    FOREIGN KEY (subject_id) REFERENCES Subject(subject_id)
);

INSERT INTO Enrollment (student_id, subject_id, enroll_date)
VALUES
(1, 1, '2024-08-01'),
(1, 2, '2024-08-02'),
(2, 2, '2024-08-01'),
(2, 3, '2024-08-03');

SELECT * FROM Enrollment;

SELECT *
FROM Enrollment
WHERE student_id = 1;

SELECT
    s.student_id,
    s.full_name,
    sub.subject_name,
    e.enroll_date
FROM Enrollment e
JOIN Student s ON e.student_id = s.student_id
JOIN Subject sub ON e.subject_id = sub.subject_id;
