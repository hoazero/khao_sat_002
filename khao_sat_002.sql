create database khao_sat_002;
use khao_sat_002;

create table Members (
	member_id varchar(5) primary key,
    full_name VARCHAR(100) not null,
    email VARCHAR(100) not null unique,
    phone varchar(15),
    membership_type VARCHAR(50) default 'Basic',
    join_date DATE
);

create table Trainers (
	trainer_id VARCHAR(5) primary key,
    full_name VARCHAR(100) not null,
    specialty VARCHAR(100),
    experience int,
    salary DECIMAL(12,2) 
);

create table Classes (
	class_id VARCHAR(5) primary key,
    class_name VARCHAR(100) not null unique,
    trainer_id VARCHAR(5),
    schedule_time DATETIME,
    max_capacity INT,
    fee DECIMAL(10,2),
    foreign key (trainer_id) references Trainers (trainer_id)
);

create table Enrollments (
	enrollment_id INT primary key auto_increment,
    class_id VARCHAR(5),
    member_id VARCHAR(5),
    foreign key (class_id) references Classes (class_id),
    foreign key (member_id) references Members (member_id),
    status VARCHAR(20) default 'Confirmed',
    enroll_date DATE, 
    unique (class_id, member_id)
);

insert into Members 
values 
('M01','Nguyễn Văn An','an.nguyen@gmail.com','0912345678','Premium','2025-01-15'),
('M02','Trần Thị Bình','binh.tran@gmail.com','0987654321','VIP','2025-01-15'),
('M03','Lê Hoàng Cường','cuong.le@gmail.com','0978123456','Basic','2025-01-15'),
('M04','Phạm Minh Dũng','dung.pham@gmail.com','0909876543','Premium','2025-01-15');

insert into Trainers 
values 
('T01','Coach Alex','Strength Training',8,25000000.00),
('T02','Huấn luyện viên Lan','Yoga & Pilates',6,18000000.00),
('T03','Coach Minh','Functional Fitness',10,30000000.00);

insert into Classes
values  
('C01','Morning Strength','T01','2025-11-10 06:30:00',20,150000.00),
('C02','Yoga Flow','T02','2025-11-10 17:30:00',15,120000.00),
('C03','HIIT Burn','T03','2025-11-11 18:00:00',18,180000.00),
('C04','Power Lifting','T01','2025-11-12 07:00:00',12,200000.00);

insert into Enrollments
values  
(1,'C01','M01','Confirmed','2025-11-01'),
(2,'C02','M02','Confirmed','2025-11-02'),
(3,'C01','M03','Confirmed','2025-11-03'),
(4,'C04','M01','Confirmed','2025-11-05'),
(5,'C03','M04','Pending','2025-11-06');

-- cau 4
update Classes 
set fee = fee*1.2
where class_id = 'C03';

-- cau 5
update Members
set membership_type = 'VIP Elite'
where member_id = 'M02';

update Enrollments
set status = 'Canceled'
where enrollment_id = 3;

-- cau 6
set sql_safe_updates = 0;
delete from Enrollments
where status = 'Canceled';

-- cau 7
alter table Classes 
modify column fee DECIMAL(10,2) check (fee >= 0);

-- cau 8
alter table Enrollments
modify column status varchar(20) default 'Pending';

-- them gender (cau 9)
alter table Members
add column gender VARCHAR(10); 

alter table Members
modify column gender VARCHAR(10) default 'Other';

-- phan 2
-- cau 10
select class_name
from Classes
where trainer_id IN (
	select trainer_id
    from Trainers
    where specialty LIKE '%Strength%' OR specialty LIKE '%Fitness%' 
);

-- cau 11
select full_name, email
from Members
where full_name like '%n%';

-- cau 12
select class_id, class_name, schedule_time, fee
from Classes
order by schedule_time;  -- desc

-- cau 13
select class_id, class_name, schedule_time, fee
from Classes
order by fee
limit 3;

-- cau 14
select c.class_name, t.specialty
from Classes c
inner join Trainers t
on c.trainer_id = t.trainer_id
limit 2 offset 1;

-- cau 15
-- select class_id, class_name, schedule_time, fee
-- from Classes
-- where schedule_time in '1:00:00' OR '12:00:00'

-- cau 16
select Upper(full_name) as up_name
from Members;

-- cau 17
delete from Classes
where fee = 0;

-- cau 18
select t.full_name as trainer_full_name, c.class_name, e.enrollment_id, m.full_name 
from Trainers t
inner join Classes c on t.trainer_id = c.trainer_id
inner join Enrollments e on e.class_id = c.class_id
inner join Members m on m.member_id = e.member_id
where t.trainer_id IN (
	select c.trainer_id
	from Classes c
	where c.class_id IN (
		select e.class_id
		from Enrollments e
		where status = 'Confirmed'
	)
);

-- cau 19
insert into Classes
values ('C05','Morning swimming','T01','2025-11-13 06:00:00',15,100000);

select c.class_name, c.schedule_time, enrollment_id
from Classes c
left join Enrollments e on c.class_id = e.class_id;

-- cau 20
select status, count(enrollment_id) as sum_em_for_sta
from Enrollments
group by status;

-- cau 21
select count(class_id) as total_class, m.full_name
from Enrollments e
inner join Members m on e.member_id = m.member_id
group by e.member_id
having total_class >= 2;

-- cau 22
select avg(fee) as avg_fee
from Classes; -- lay fee trung binh

select class_id,class_name, fee -- lay thong tin lop
from Classes
where fee < (
	select avg(fee) as avg_fee
	from Classes
);

-- cau 23
select full_name, membership_type
from Members
where member_id IN (
	select member_id
	from Enrollments 
	where class_id = (
		select class_id
		from Classes
		where class_name = 'Morning Strength'
	)
);

-- cau 24
select class_name, schedule_time
from Classes
where schedule_time like '%2025-11%';