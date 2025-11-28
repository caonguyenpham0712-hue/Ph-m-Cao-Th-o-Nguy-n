THI THỰC HÀNH CUỐI MÔN
Phần I : THIẾT KẾ VÀ KHỞI TẠO CSDL 
Câu 1. Tạo CSDL và các bảng
Viết lệnh tạo một CSDL mới tên là StudentManagement và sử dụng nó.
create database StudentManagement;
use StudentManagement;
Tạo 3 bảng Students, Courses và Enrollments
create table Students ( 
student_id int auto_increment primary key,
student_name varchar(100) not null,
email varchar(100) unique not null,
phone varchar(15),
address varchar(255)
);
create table Courses (
course_id int auto_increment primary key,
course_name varchar(100) not null,
descriptions text,
credits int check(credits >0)
);
create table Enrollments (
enrollment_id int auto_increment primary key,
student_id int,
foreign key (student_id) references students(student_id),
course_id int,
foreign key (course_id) references courses(course_id),
score decimal(4, 2),
enrollment_date date 
); 

insert into Students 
values
THI THỰC HÀNH CUỐI MÔN
Viết lệnh tạo một CSDL mới tên là StudentManagement và sử dụng nó.
create database StudentManagement;
use StudentManagement;
Tạo 3 bảng Students, Courses và Enrollments
create table Students ( 
student_id int auto_increment primary key,
student_name varchar(100) not null,
email varchar(100) unique not null,
phone varchar(15),
address varchar(255)
);
create table Courses (
course_id int auto_increment primary key,
course_name varchar(100) not null,
descriptions text,
credits int check(credits >0)
);
create table Enrollments (
enrollment_id int auto_increment primary key,
student_id int,
foreign key (student_id) references students(student_id),
course_id int,
foreign key (course_id) references courses(course_id),
score decimal(4, 2), 
enrollment_date date 
); 
Câu 2: Thêm dữ liệu
Viết các lệnh để thêm dữ liệu mẫu vào 3 bảng
insert into Students
values
(1, 'Nguyen Van An', 'an@example.com', '0901111111', 'Ha Noi'),
(2, 'Tran Thi Bich', 'bich@example.com', '0902222222', 'Hai Phong'),
(3, 'Le Van Cuong', 'cuong@example.com', '0903333333', 'Da Nang'),
(4, 'Nguyen Thi Dung', 'dung@example.com', '0904444444', 'Hue'),
(5, 'Pham Van Em', 'em@example.com', '0905555555', 'TP HCM'),
(6, 'Hoang Thi Phuong', 'phuong@example.com', '0906666666', 'Can Tho'),
(7, 'Ngo Van Giang', 'giang@example.com', '0907777777', 'Ha Noi'),
(8, 'Vu Thi Hoa', 'hoa@example.com', '0908888888', 'Nam Dinh'),
(9, 'Bui Van Hung', 'hung@example.com', '0909999999', 'Ha Noi'),
(10, 'Nguyen Van Khoi', 'khoi@example.com', '0910000000', 'TP HCM');
insert into Courses 
values
(1, 'Co so du lieu', 'Nhap mon SQL', 3),
(2, 'Lap trinh Web', 'HTML, CSS, JS', 3),
(3, 'Cau truc du lieu', 'Giai thuat C++', 4),
(4, 'He dieu hanh', 'Linux, Windows', 3),
(5, 'Mang may tinh', 'TCP/IP', 3),
(6, 'Tri tue nhan tao', 'AI basics', 4),
(7, 'Ky thuat phan mem', 'Quan ly du an', 3),
(8, 'Toan cao cap', 'Toan A1', 4),
(9, 'Vat ly dai cuong', 'Vat ly co ban', 3),
(10, 'Lich su my thuat', 'Mon tu chon', 2);
insert into Enrollments
values
(1, 1, 1, 8.5, '2024-01-10'),
(2, 2, 2, 7.0, '2024-01-11'),
(3, 3, 3, 9.0, '2024-01-12'),
(4, 4, 4, 6.5, '2024-01-13'),
(5, 5, 5, 8.0, '2024-01-14'),
(6, 6, 6, 5.5, '2024-01-15'),
(7, 7, 7, 9.5, '2024-01-16'),
(8, 8, 8, 4.0, '2024-01-17'),
(9, 9, 9, 7.5, '2024-01-18'),
(10, 10, 10, 1.5, '2024-01-19');
PHẦN 2: THAO TÁC DỮ LIỆU 
Câu 3: Cập nhật dữ liệu
1. Cập nhật số tín chỉ (credits) của môn học "Lap trinh Web" thành 4.
set sql_safe_updates =0;
update Courses
set credits = 4
where course_name = 'Lap trinh web';
2. Cập nhật điểm số (score) của sinh viên có student_id = 1 (Nguyen Van An) thành 9.0.
update Enrollments
set score = 9
where student_id = 1;
Câu 4: Cập nhật dữ liệu
1. Xóa các bản ghi trong bảng Enrollments có điểm số (score) nhỏ hơn 2.0.
delete from Enrollments 
where score < 2.0;
2. Xóa môn học "Lich su my thuat" (Course ID 10) khỏi bảng Courses.
delete from courses 
where course_name = 'Lich su my thuat';
PHẦN 3: TRUY VẤN DỮ LIỆU
Câu 5: Truy vấn cơ bản
1. Lấy ra danh sách sinh viên có quê quán (address) là "Ha Noi".
select * from Students
where address = 'Ha Noi';
2. Lấy ra danh sách các môn học có số tín chỉ (credits) lớn hơn 3.
select * from courses
where credits > 3;
3. Tìm kiếm các môn học có tên bắt đầu bằng chữ "C".
select course_name from courses 
where  course_name like '%C';
4. Lấy ra danh sách điểm số (score) trong khoảng từ 6.0 đến 8.0.
select score from Enrollments 
where score between 6.0 and 8.0;
5. Lấy ra 3 sinh viên có mã sinh viên (student_id) cao nhất
select * from Students 
order by student_id desc
limit 3;
Câu 6: Truy vấn nhiều bảng 
1. Lấy ra danh sách gồm: Tên sinh viên (student_name), Tên môn học (course_name) và Điểm số (score) của họ.

select s.student_name, c.course_name, e.score
from Enrollment e  join students s on e.student_id = s.student_id join courses c on e.course_id = c.course_id; 

Câu 7: Truy vấn gom nhóm
1. Thống kê số lượng sinh viên theo từng Tỉnh/Thành phố (address). (Ví dụ: Ha Noi: 3, TP HCM: 2...).
select address, count(student_id)
from students
group by address;
2. Tính điểm số trung bình (avg_score) của tất cả các sinh viên trong hệ thống (Không cần gom nhóm, tính trung bình toàn bảng Enrollments).
select avg(score) 
from Enrollments;
3. Tìm những Tỉnh/Thành phố (address) có từ 2 sinh viên trở lên đang cư trú.
select address, count(student_id)
from students 
group by address;

