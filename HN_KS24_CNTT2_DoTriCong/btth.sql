CREATE DATABASE students;
USE students;

CREATE TABLE students (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(100) NOT NULL,
    email VARCHAR(50) UNIQUE NOT NULL,
    phone VARCHAR(15) NOT NULL
);

CREATE TABLE course (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    credits INT CHECK (credits > 0)
);

CREATE TABLE enrollment (
    student_id INT,
    course_id INT,
    grade DECIMAL(4,2) CHECK (grade BETWEEN 0 AND 10),
    PRIMARY KEY (student_id, course_id),
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (course_id) REFERENCES course(course_id)
);

INSERT INTO students (student_id, student_name, email, phone) VALUES
(1, 'Nguyen Van A', 'a@gmail.com','0987654321'),
(2, 'Tran Thi B',  'b@gmail.com','0987654242'),
(3, 'Nguyen Van F',  'f@gmail.com','0987654242'),
(4, 'Tran Cam G',  'g@gmail.com','0987654242'),
(5, 'Le Van C',  'c@gmail.com','0366336836');
INSERT INTO course (course_id,course_name,credits) VALUES
 (1, 'Cơ sở dữ liệu', 3),
 (2, 'Hệ điều hành', 4), 
 (3, 'Mạng máy tính', 3), 
 (4, 'Công nghệ phần mềm', 2), 
 (5, 'Trí tuệ nhân tạo', 4);
INSERT INTO enrollment (student_id, course_id, grade) VALUES
(1, 1, 8.50), 
(1, 2, 7.20),  
(2, 3, 6.00),  
(3, 4, 6.75),  
(4, 5, 8.00);  
UPDATE enrollment
SET grade = 9.0
WHERE student_id = 2 AND course_id = 3;
select * from students;
select * from course;
select * from enrollment;
SELECT student_name ,
       email ,
       phone
FROM students;
DELETE FROM course 
WHERE course_id = 101;
-- Không xóa được vì course_id đang được bảng enrollment tham chiếu bằng khóa ngoại (FOREIGN KEY).
-- Khi một bản ghi trong bảng course đã có sinh viên đăng ký học,
-- hệ quản trị CSDL sẽ không cho phép xóa để đảm bảo toàn vẹn dữ liệu (tránh dữ liệu mồ côi).
