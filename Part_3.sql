SELECT * FROM books;

SELECT * FROM custmers;

SELECT * FROM orders;

SELECT b.genre, sum(o.quantity) as total_book_sold
from books b
join
orders o
on b.book_id = o.book_id
group by genre;

select AVG(price)as avg_price from books
where genre = 'Fantasy';

SELECT o.customer_id, c.name, count(o.order_id) as order_count from orders o join custmers c on c.customer_id = o.customer_id
group by o.customer_id, c.name
having COUNT(order_id)>=2;

select * from books;

---4 find the most frequently ordered book
SELECT o.book_id,b.title, COUNT(o.order_id) as total_order from orders o join books b on b.book_id = o.book_id
group by o.book_id, b.title
order by total_order desc limit 1;

---5 show the top 3 most expensive book of Fantasy genre

select * from books;
select * from orders;
select title, price, genre from books
Where genre = 'Fantasy'
order by price desc limit 3;

---Retrive the total quantity of books sold by each author;

select b.author, sum(o.quantity)as total_quantity from books b join orders o 
on b.book_id = o.book_id
group by b.author;

select * from books;











