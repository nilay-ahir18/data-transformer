create database datatransformer;
use datatransformer;
create table customers (
    customerid int primary key,
    firstname varchar(50),
    lastname varchar(50),
    email varchar(100),
    registrationdate date
);
insert into customers values
(1, 'john', 'doe', 'john.doe@email.com', '2022-03-15'),
(2, 'jane', 'smith', 'jane.smith@email.com', '2021-11-02');

insert into customers values
(3, 'amit', 'patel', 'amit.patel@email.com', '2022-06-10'),
(4, 'riya', 'shah', 'riya.shah@email.com', '2023-01-25'),
(5, 'karan', 'mehta', 'karan.mehta@email.com', '2021-09-14'),
(6, 'neha', 'verma', 'neha.verma@email.com', '2022-12-05'),
(7, 'rohit', 'gupta', 'rohit.gupta@email.com', '2023-03-18');
create table orders (
    orderid int primary key,
    customerid int,
    orderdate date,
    totalamount decimal(10,2),
    foreign key (customerid) references customers(customerid)
);
insert into orders values
(101, 1, '2023-07-01', 150.50),
(102, 2, '2023-07-03', 200.75);
insert into orders values
(103, 3, '2023-07-05', 320.00),
(104, 4, '2023-07-07', 450.25),
(105, 5, '2023-07-09', 800.00),
(106, 6, '2023-07-11', 1200.50),
(107, 7, '2023-07-13', 600.75);


create table employees (
    employeeid int primary key,
    firstname varchar(50),
    lastname varchar(50),
    department varchar(50),
    hiredate date,
    salary decimal(10,2)
);
insert into employees values
(1, 'mark', 'johnson', 'sales', '2020-01-15', 50000),
(2, 'susan', 'lee', 'hr', '2021-03-20', 55000);
insert into employees values
(3, 'raj', 'kumar', 'it', '2019-08-10', 60000),
(4, 'pooja', 'sharma', 'finance', '2022-02-14', 48000),
(5, 'vikas', 'singh', 'sales', '2020-11-30', 52000),
(6, 'anita', 'desai', 'hr', '2021-07-19', 58000),
(7, 'deepak', 'yadav', 'it', '2018-05-22', 70000);
select *
from orders o
inner join customers c
on o.customerid = c.customerid;
select *
from customers c
left join orders o
on c.customerid = o.customerid;

select *
from orders o
right join customers c
on o.customerid = c.customerid;

select *
from customers c
left join orders o on c.customerid = o.customerid
union
select *
from customers c
right join orders o on c.customerid = o.customerid;

select *
from customers
where customerid in (
    select customerid
    from orders
    where totalamount > (select avg(totalamount) from orders)
);


select *
from employees
where salary > (select avg(salary) from employees);

select orderid,
       year(orderdate) as year,
       month(orderdate) as month
from orders;

select orderid,
datediff(curdate(), orderdate) as daysdifference
from orders;

select orderid,
date_format(orderdate, '%d-%b-%y') as formatteddate
from orders;

select concat(firstname, ' ', lastname) as fullname
from customers;

select replace(firstname, 'john', 'jonathan') as updatedname
from customers;

select upper(firstname), lower(lastname)
from customers;

select trim(email)
from customers;

select orderid,
       totalamount,
       sum(totalamount) over (order by orderid) as runningtotal
from orders;

select orderid,
       totalamount,
       rank() over (order by totalamount desc) as rankorder
from orders;

select orderid,
       totalamount,
       case
           when totalamount > 1000 then '10% off'
           when totalamount > 500 then '5% off'
           else 'no discount'
       end as discount
from orders;

select firstname,
       salary,
       case
           when salary > 55000 then 'high'
           when salary between 50000 and 55000 then 'medium'
           else 'low'
       end as category
from employees;