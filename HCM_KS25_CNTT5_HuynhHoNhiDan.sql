create database BookStoreDB;
use BookStoreDB;

create table categories (
	category_id int primary key auto_increment,
    category_name varchar(100) not null,
    description varchar(255)
);

create table books (
	book_id int primary key auto_increment,
    title varchar(50) not null,
    status int default 1,
    publish_date date,
    price decimal(10,4),
    
    category_id int not null,
    foreign key(category_id) references categories(category_id)
);

create table book_order (
	order_id int primary key auto_increment,
    customer_name varchar(100) not null,
    order_date date default(current_date),
    delivery_date date,
    
    book_id int not null,
    foreign key(book_id) references books(book_id) on delete cascade
);

alter table books
add column author_name varchar(100) not null;

alter table book_order
modify column customer_name varchar(200);

alter table book_order
add constraint ck_delivery_date check(delivery_date >= order_date);
	

INSERT INTO categories (category_id, category_name, description)
VALUES
(1, 'IT & Tech', 'Sách lập trình'),
(2, 'Business', 'Sách kinh doanh'),
(3, 'Novel', 'Tiểu thuyết');

INSERT INTO books (book_id, title, status, publish_date, price, category_id, author_name)
VALUES
(1, 'Clean Code', 1, '2020-05-10', 500000, 1, 'Robert C. Martin'),
(2, 'Đắc Nhân Tâm', 0, '2018-08-20', 150000, 2, 'Dale Carnegie'),
(3, 'JavaScript Nâng cao', 1, '2023-01-15', 350000, 1, 'Kyle Simpson'),
(4, 'Nhà Giả Kim', 0, '2015-11-25', 120000, 3, 'Paulo Coelho');

INSERT INTO book_order (order_id, customer_name, book_id, order_date, delivery_date)
VALUES
(101, 'Nguyen Hai Nam', 1, '2025-01-10', '2025-01-15'),
(102, 'Tran Bao Ngoc', 3, '2025-02-05', '2025-02-10'),
(103, 'Le Hoang Yen', 4, '2025-03-12', NULL);



update books
set price = price + 50000
where category_id =
(select category_id from categories
where category_name = 'IT & Tech');

update book_order
set delivery_date = '2025-12-31' 
where delivery_date is null;

delete from book_order
where order_date =  '2025-02-01';



select title, author_name, 
case
	when status=1 then 'Còn hàng'
    else 'Hết hàng'
end as status_name 
from books;

select UPPER(title), (YEAR(NOW()) - YEAR(publish_date)) AS amount_year from books;

select b.title, b.price, c.category_name
from books b
join categories c
on b.category_id = c.category_id;

select * from books
order by price desc
limit 2;
