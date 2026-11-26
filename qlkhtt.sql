create database QuanLyKhoaHocTrucTuyen;
use QuanLyKhoaHocTrucTuyen;
create table teachers(
teacher_id varchar(10) primary key,
teacher_name varchar(100) not null,
email varchar (100) not null unique
);
create table students(
student_id varchar(10)primary key,
student_name varchar(100) not null,
email varchar (100) not null unique
);
create table courses(
course_id varchar(10) primary key,
course_name varchar(100) not null,
descriptions text not null,
price int not null,
teacher_id varchar(10)not null,
foreign key(teacher_id)references teachers(teacher_id)
);
create table enrollments(
student_id varchar(10),
course_id varchar(10),
primary key(student_id,course_id),
foreign key (student_id)references students(student_id),
foreign key(course_id)references courses(course_id)
);
alter table courses 
add constraint check_price check (price> 0);
drop table enrollments;