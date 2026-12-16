SELECT * FROM books;

select * from custmers;

select * from orders;

---- list the cities where customers who spent over 30 are located
select distinct c.city, o.customer_id, o.total_amount from custmers c join orders o 
on c.customer_id = o.customer_id
where o.total_amount>30;

---find the customer who spent the most on orders

