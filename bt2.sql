CREATE DATABASE bt2;
USE bt2;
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
UPDATE Student
SET email = 'cuong.le_new@gmail.com'
WHERE student_id = 3;
UPDATE Student
SET date_of_birth = '2004-10-15'
WHERE student_id = 2;
DELETE FROM Student
WHERE student_id = 5;
SELECT * FROM Student;

