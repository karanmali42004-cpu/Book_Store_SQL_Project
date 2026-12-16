SELECT * FROM books;

SELECT * FROM custmers;

SELECt * FROM orders;

SELECT * FROM orders
where quantity >1;
----- Advanc queri
---Retrive  the total number of books sold for each genre
SELECT B.genre, SUm(o.quantity) as total_sold
FROM books b
join
orders o
on b.book_id = o.book_id
group by genre;
---
---- find the avrege price of books in the genre fantasy
select avg(price) as avg_price from books
where genre = 'Fantasy';

----list customers who have placed at list 2 order
select o.customer_id, c.name, count(o.order_id) as total_custmer from orders o join custmers c
on c.customer_id = o.customer_id
group by o.customer_id, c.name
having count(order_id)>=2;

SELECt * from orders;
SELECt * from books;
SELECT * FROM custmers;

----find the most frequently order book
SELECt book_id, count(order_id) as total_book from orders
group by book_id
order by total_book desc;




 

