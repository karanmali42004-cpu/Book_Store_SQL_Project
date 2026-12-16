CREATE TABLE books(
Book_ID	SERIAL	 PRIMARY KEY,
Title	VARCHAR(100),	
Author	VARCHAR(100),	
Genre	VARCHAR(100),	
Published_Year	INT,	
Price	NUMERIC(10,2),	
Stock	INT	
);

SELECT * FROM books;

CREATE TABLE custmers(
Customer_ID	SERIAL	PRIMARY KEY,
Name	VARCHAR(100),	
Email	VARCHAR(100),	
Phone	VARCHAR(100),	
City	VARCHAR(100),	
Country	VARCHAR(100)	
);

SELECT * FROM custmers;


CREATE TABLE orders(
Order_ID	SERIAL	PRIMARY KEY,	
Customer_ID	INT	REFERENCES	custmers(Customer_ID),
Book_ID	INT	REFERENCES	books(Book_ID),
Order_Date	DATE,		
Quantity	INT,		
Total_Amount	NUMERIC(10,2)		
);
SELECT * FROM orders;
SELECT * FROM custmers;
SELECT * FROM books;

SELECT title, author, genre from books
WHERE genre = 'Fiction';

SELECT title, author, genre, published_year from books
WHERE published_year>1950;

SELECT * FROM custmers
WHERE country = 'Canada';

SELECT * FROM orders;

SELECT * FROM orders
WHERE order_date between '2023-11-01' AND '2023_11-30';

SELECT * from books;

SELECT sum(stock) AS total_stok from books;
 
SELECT * FROM books order bY price desc limit 1;

SELECT * FROM books;

SELECT * from orders
WHERE quantity>1;

SELECT * FROM orders
WHERE total_amount> 20;

SELECT * from orders;

SELECT distinct genre from books ;

SELECT * From books order by stock asc limit 1;

SELECT SUM(total_amount)AS total_revenue from orders;


---ADvance queri 
select * from ;

---1 Retrive the total number of books sold for each genre;
SELECT b.genre, sum(o.quantity)total_books_sold
from books b
join
orders o
on b.book_id = o.book_id
GROUP BY b.genre;


select b.genre, SUm(o.quantity) as total_sold
from books b
join 
orders o
on o.book_id = b.book_id
GROUP BY b. genre;













)


















)