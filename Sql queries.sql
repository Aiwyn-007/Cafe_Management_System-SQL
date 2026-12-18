select * from customers

select * from order_details where item_id = 4;

select * from orders order by order_date ;

select first_name,last_name from customers where first_name like 's%';



select * from order_details where quantity between 1 and 2;


select phone_number as 'PH' from customers;

select concat(first_name , last_name ) as 'full_name' from customers;

select timestampdiff(month,c.registration_date,o.order_date) from customers c
join orders o 
on 
c.customer_id=o.customer_id;

select sum(price_each) from order_details;

select avg(price) from menu_items;

select count(order_id) from orders ;

insert into order_details(order_detail_id , order_id ,item_id , quantity , price_each)
values (9,104,5,1,5.50);


update order_details 
set order_detail_id = 1
where order_detail_id is null;

delete from menu_items where item_name = 'Tea';


select * from customers c
inner join orders o on
c.customer_id = o.customer_id;

select * from orders o
left join order_details od on 
o.order_id = od.order_id;

select * from menu_items mi
right join order_details od on 
mi.item_id = od.item_id

select c.customer_id,c.country ,o.order_date from customers c 
inner join orders o on 
o.customer_id = c.customer_id
where 
c.customer_id = 1;
