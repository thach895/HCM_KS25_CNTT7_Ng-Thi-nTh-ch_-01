create database hackathon_db;
use hackathon_db;

create table Creators(
	creator_id varchar(5) primary key,
    creator_name varchar(100),
    creator_email varchar(100) unique,
    creator_phone varchar(15) unique,
    creator_platform varchar(50)
);

create table Studio(
	studio_id varchar(5) primary key,
    studio_name varchar(100),
    studio_location varchar(100),
    hourly_price decimal(10,2),
    studio_status varchar(20)
);

create table LiveSessions(
	session_id int primary key auto_increment,
    creator_id varchar(5),
    studio_id varchar(5),
    session_date date,
    duration_hours int,
    foreign key(creator_id) references Creators(creator_id),
    foreign key(studio_id) references Studio(studio_id)
);

create table Payments(
	payment_id int primary key auto_increment,
    session_id int,
    payment_method varchar(50),
    payment_amount decimal(10,2),
    payment_date date,
    foreign key(session_id) references LiveSessions(session_id)
);

insert into Creators
values
('CR01','Nguyen Van A','a@live.com','09011111','TikTok'),
('CR02','Nguyen Van B','b@live.com','09022222','Youtube'),
('CR03','Nguyen Van C','c@live.com','09033333','Facebook'),
('CR04','Nguyen Van D','d@live.com','09044444','TikTok'),
('CR05','Nguyen Van E','e@live.com','09055555','Shopee Live');

insert into Studio
values
('ST01','Studio A','Ha Noi',20.00,'Avaliable'),
('ST02','Studio B','HCM',25.00,'Avaliable'),
('ST03','Studio C','Danang',30.00,'Booked'),
('ST04','Studio D','Ha Noi',22.00,'Avaliable'),
('ST05','Studio E','Ha Noi',18.00,'Maintenance');

insert into LiveSessions(creator_id,session_date,duration_hours)
values
('CR01','2025-05-01',3),
('CR02','2025-05-02',4),
('CR03','2025-05-03',2),
('CR01','2025-05-04',5),
('CR05','2025-05-05',1);

insert into Payments(payment_method,payment_amount,payment_date)
values
('Cash',60.00,'2025-05-01'),
('Credit Card',100.00,'2025-05-02'),
('Bank Transfer',60.00,'2025-05-03'),
('Credit Card',110.00,'2025-05-04'),
('Cash',25.00,'2025-05-05');

update Creators
set creator_platform='Youtube'
where creator_id='CR03';

update Studio
set studio_status='Available' and hourly_price=hourly_price*0.9
where studio_id='ST05';

delete from Payments
where payment_method='Cash' and payment_date <'2025-05-03';
-- Phan 2 --
-- 6 --    
select * from Studio
where studio_status='Available' and hourly_price>20.00;
-- 7 --  
select creator_name, creator_phone from Creators
where creator_platform='Tik Tok';
-- 8 --  
select studio_id, studio_name,hourly_price from Studio 
order by hourly_price desc;
-- 9 --  
select * from Payments
where payment_method='Credit Card'
limit 3;
-- 10 --  
select creator_id, creator_name from Creators 
limit 2 offset 2;
-- Phan 3 --
-- 3 --    
select payment_method, sum(payment_amount) as total_payment_method from Payments
group by payment_method;
-- 4 --  
select creator_id, count(creator_id) from LiveSessions
group by creator_id
having  count(creator_id)>=2;
-- 5 --  
select * from Studio
where hourly_price>(select avg(hourly_price) from Studio);







