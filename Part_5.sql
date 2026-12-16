select * from books;

select * from custmers;


select * from orders;

select distinct c.city, o.total_amount from custmers c join orders o
on c.customer_id = o.customer_id

where total_amount>30;

---find the customer who spent the most on orders;
select c.customer_id, sum(o.total_amount) as total_spent, c.name from orders o join custmers c on c.customer_id = o.customer_id
group by c.customer_id, c.name
order by total_spent desc limit 1;

----calculate the stok remaning after fulfilling all orders
select b.book_id, b.title, b.stock, COALESCE(SUM(o.quantity),0) as order_quantity,
b.stock- COALESCE(SUM(o.quantity),0) as remaining_quantity from books b 
left join orders o on b.book_id = o.book_id
GROUP BY b.book_id;