CREATE DATABASE Theatre;
USE Theatre;
CREATE TABLE movie_bookings(
booking_id INT PRIMARY KEY ,
customer_name VARCHAR(50) NOT NULL,
movie_name VARCHAR(50) NOT NULL,
theatre_name VARCHAR(50) NOT NULL,
tickets INT UNIQUE,
ticket_price DECIMAL(10,2),
booking_date DATE);

INSERT INTO movie_bookings
(booking_id, customer_name, movie_name, theatre_name,
 tickets, ticket_price, booking_date)
VALUES
(1, 'Arun', 'Leo', 'PVR Chennai', 12, 200, '2024-01-10'),
(2, 'Priya', 'Jailer', 'INOX Chennai', 15, 180, '2024-02-15'),
(3, 'Karthik', 'Leo', 'PVR Chennai', 11, 200, '2024-03-05'),
(4, 'Divya', 'Vikram', 'AGS Cinemas', 8, 250, '2024-03-12'),
(5, 'Ravi', 'Jailer', 'PVR Chennai', 10, 180, '2024-04-20'),
(6, 'Meena', 'Master', 'INOX Chennai', 25, 150, '2024-04-25');

SELECT * FROM movie_bookings;
SELECT UPPER(movie_name) AS result FROM movie_bookings;
SELECT YEAR(booking_date) AS result FROM movie_bookings;
SELECT movie_name ,SUM(tickets*ticket_price) AS Total_Revenue FROM movie_bookings GROUP BY movie_name;
SELECT theatre_name,SUM(tickets) AS Total_tickets FROM movie_bookings GROUP BY theatre_name;
SELECT movie_name ,SUM(tickets) AS Total_tickets FROM movie_bookings GROUP BY movie_name HAVING Total_tickets>20;
SELECT theatre_name ,SUM(tickets*ticket_price) AS Total_Revenue FROM movie_bookings GROUP BY theatre_name ORDER BY Total_Revenue DESC LIMIT 1;
SELECT customer_name FROM movie_bookings WHERE customer_name LIKE '%a%';

