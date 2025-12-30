create database Miniproject;
Use Miniproject;
create table Student(
	studentId int not null unique,
    studentName varchar(100) not null,
    email varchar(100) not null,
    phoneNumb varchar(100) not null,
    primary key (studentId)
);
insert into Student(studentId,StudentName,email,phoneNumb)
values
	('01','Nguyen Van A', 'nguyenvana@gmail.com', '0123456789'),
	('02','Nguyen Van B', 'nguyenvanb@gmail.com', '0987654321'),
	('03','Nguyen Van C', 'nguyenvanc@gmail.com', '0918273645'),
    ('04','Nguyen Van D', 'nguyenvand@gmail.com', '0913452326'),
	('05','Nguyen Van E', 'nguyenvane@gmail.com', '0912353456');
create table Course (
	courseId int not null unique,
    courseName varchar(100) not null,
    credit int not null check(credit>0),
    primary key (courseId)
);
insert into Course(courseId,courseName,credit)
values
	('01','Toan', '4'),
	('02','Van', '6'),
	('03','Anh', '1'),
    ('04','The duc', '5'),
	('05','Am nhac', '8');
create table Enrollment (
	studentId int not null unique,
    courseId int not null unique,
    gradle float not null default(0),
    foreign key(studentId) references Student(studentId),
    foreign key(courseId) references Course(courseId)
);
insert into Enrollment(studentId,courseId,gradle)
values
	('01','04', '4.6'),
	('02','05', '6.5'),
	('03','02', '10.0'),
    ('04','07', '5.0'),
	('05','01', '8.2');
select * from Enrollment;
update Enrollment
    set gradle = '9.0'
    where studentId = 2;
update Enrollment
    set gradle = '9.0'
    where courseId = 3;
select * from Enrollment;
select (studentName,email,phoneNumb) from Student;
delete courseId from Course where courseId = 101;
select * from Course;

