create database EduPro;
use EduPro;

create table teachers (
    id int primary key auto_increment,
    full_name varchar(100) not null,
    salary decimal(10,2) not null
);

create table courses (
    id int primary key auto_increment,
    course_name varchar(100) not null,
    teacher_id int,
    credits int not null,
    tuition_fee decimal(10,2) not null,
    foreign key (teacher_id) references teachers(id)
);

create table students (
    id int primary key auto_increment,
    full_name varchar(100) not null,
    date_of_birth date,
    gender enum('Male','Female')
);

create table enrollments (
    id int primary key auto_increment,
    student_id int,
    course_id int,
    date date,
    score decimal(5,2),
    foreign key (student_id) references students(id),
    foreign key (course_id) references courses(id)
);

insert into teachers (full_name, salary) values
('Nguyen Van A - IT', 1000),
('Tran Thi B - Marketing', 900),
('Le Van C - IT', 1100);

insert into courses (course_name, teacher_id, credits, tuition_fee) values
('SQL Basics', 1, 3, 300),
('Web Development', 1, 4, 400),
('Marketing 101', 2, 3, 350),
('Data Structures', 3, 4, 450),
('Soft Skills', NULL, 2, 200);

insert into students (full_name, date_of_birth, gender) values
('Student 1', '2000-01-01', 'Male'),
('Student 2', '2001-02-02', 'Female'),
('Student 3', '2000-03-03', 'Male'),
('Student 4', '2001-04-04', 'Female'),
('Student 5', '2000-05-05', 'Male');

insert into enrollments (student_id, course_id, date, score) values
(1,1,'2025-01-01',8),
(2,1,'2025-01-01',7),
(3,2,'2025-01-02',9),
(4,3,'2025-01-03',6),
(5,4,'2025-01-04',8),
(1,2,'2025-01-05',9),
(2,3,'2025-01-06',NULL), 
(3,5,'2025-01-07',NULL);

update teachers
set salary = salary * 1.10
where full_name like '%IT%';

select * from teachers;

select * from courses where teacher_id is null;

select * from enrollments where score is null;

select 
    c.course_name,
    t.full_name as teacher_name
from courses c
left join teachers t 
    on c.teacher_id = t.id;

select *
from students
where year(date_of_birth) = 2005;

select 
    s.full_name,
    s.id as student_id,
    e.score
from enrollments e
join students s 
    on e.student_id = s.id
join courses c 
    on e.course_id = c.id
where c.course_name = 'Lập trình Web'
order by e.score desc;

select 
    s.full_name as student_name,
    c.course_name,
    t.full_name as teacher_name
from enrollments e
join students s 
    on e.student_id = s.id
join courses c 
    on e.course_id = c.id
left join teachers t 
    on c.teacher_id = t.id;