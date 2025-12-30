-- cau 1: tao bang
create database quanlythuvien;
use quanlythuvien;

create table reader (
    reader_id int primary key auto_increment,
    reader_name varchar(100) not null,
    phone varchar(15) unique,
    register_date date default (current_date)
);

create table book (
    book_id int primary key,
    book_title varchar(150) not null,
    author varchar(100),
    publish_year int check (publish_year >= 1900)
);

create table borrow (
    reader_id int,
    book_id int,
    borrow_date date default (current_date),
    return_date date
);

-- cau 2: sua doi bang
alter table reader add column email varchar(100) unique;

alter table book modify column author varchar(150);

alter table borrow add constraint chk_date check (return_date >= borrow_date);

-- cau 3: thao tac du lieu

-- 1. them du lieu
insert into reader (reader_id, reader_name, phone, email, register_date) values 
(1, 'nguyen van an', '0901234567', 'an.nguyen@gmail.com', '2024-09-01'),
(2, 'tran thi binh', '0912345678', 'binh.tran@gmail.com', '2024-09-05'),
(3, 'le minh chau', '0923456789', 'chau.le@gmail.com', '2024-09-10');

insert into book (book_id, book_title, author, publish_year) values 
(101, 'lap trinh c can ban', 'nguyen van a', 2018),
(102, 'co so du lieu', 'tran thi b', 2020),
(103, 'lap trinh java', 'le minh c', 2019),
(104, 'he quan tri mysql', 'pham van d', 2021);

insert into borrow (reader_id, book_id, borrow_date, return_date) values 
(1, 101, '2024-09-15', null),
(1, 102, '2024-09-15', '2024-09-25'),
(2, 103, '2024-09-18', null);

-- 2. cap nhat
update borrow set return_date = '2024-10-01' where reader_id = 1;

update book set publish_year = 2023 where publish_year >= 2021;

-- 3. xoa
delete from borrow where borrow_date < '2024-09-18';

-- 4. truy van
select * from reader;
select * from book;
select * from borrow;