create database baLam;
use baLam;

create table teachers (
teacher_id int auto_increment primary key,
full_name varchar(100) not null,
salary decimal(12,2) check(salary >=0) -- lương
);

create table courses ( -- các khóa học
course_id int auto_increment primary key,
course_name varchar(100) not null,
teacher_id int,
courses_credits int not null check(courses_credits >=0),  -- tín chỉ
tuition_fee decimal(12,2) not null check(tuition_fee > 0) , -- học phí
foreign key (teacher_id) references teachers(teacher_id)
);

create table students(
student_id int auto_increment primary key,
full_name varchar(100) not null,
date_of_birth date not null,
gender varchar(15) check(gender = 'Nam'  OR gender = 'Nữ' ) default 'Nữ'
);

create table enrollments( -- tuyển sinh
id int auto_increment primary key,
student_id int,
course_id varchar(100) not null,
enrollment_date date not null,
score int check(score >= 0),
foreign key (student_id) references students(student_id)
);

-- thêm 3 giảng viên
insert into teachers (full_name, salary) 
values
('Nguyen Van A', 15000000),
('Tran Thi B', 18000000),
('Le Van C', 20000000);

-- thêm 6 khóa học(1 khóa học chưa phân công giảng viên)
insert into courses (course_name, teacher_id, courses_credits, tuition_fee) 
values
('SQL', 1, 3, 2000000),
('Python', 2, 4, 3000000),
('Java', 3, 3, 2500000),
('Java và Java', 1, 4, 3500000),
('Python và Python', 2, 3, 2800000),
('SQL và SQL', NULL, 5, 5000000); 

-- thêm 10 sinh viên
insert into students (full_name, date_of_birth, gender) 
values
('Nguyen Van D', '2000-01-01', 'Nam'),
('Tran Thi E', '2001-02-02', 'Nu'),
('Le Van F', '2005-03-03', 'Nam'),
('Pham Thi G', '2002-04-04', 'Nu'),
('Hoang Van H', '2001-05-05', 'Nam'),
('Do Thi I', '2005-06-06', 'Nu'),
('Bui Van K', '2002-07-07', 'Nam'),
('Dang Thi L', '2001-08-08', 'Nu'),
('Ngo Van M', '2000-09-09', 'Nam'),
('Phan Thi N', '2002-10-10', 'Nu');

-- thêm 15 lượt đăng ký, 2 không có điểm
insert into enrollments (student_id, course_id, enrollment_date, score) 
values
(1,1,'2025-01-01',8.5),
(2,1,'2025-01-02',7.0),
(3,2,'2025-01-03',9.0),
(4,2,'2025-01-04',6.5),
(5,3,'2025-01-05',7.5),
(6,3,'2025-01-06',8.0),
(7,4,'2025-01-07',9.5),
(8,4,'2025-01-08',8.0),
(9,5,'2025-01-09',7.0),
(10,5,'2025-01-10',6.0),
(1,2,'2025-01-11',8.0),
(2,3,'2025-01-12',7.5),
(3,4,'2025-01-13',NULL), 
(4,5,'2025-01-14',NULL), 
(5,6,'2025-01-15',9.0);

-- câu 1
select *
from students
where date_of_birth > (
select date_of_birth
from students
where student_id = '1'
);

-- câu 3
select *
from students s
left join enrollments e on s.student_id = e.student_id
where e.student_id is null;

-- câu 4
delete from courses
where course_name = 'Python';

