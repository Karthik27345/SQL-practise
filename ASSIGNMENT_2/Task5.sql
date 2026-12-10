CREATE DATABASE bank;
USE bank;
DROP TABLE transactions;
CREATE TABLE transactions(
transaction_id INT PRIMARY KEY AUTO_INCREMENT,
customer_name VARCHAR(50) NOT NULL,
account_type VARCHAR(30) NOT NULL,
transaction_type VARCHAR(30) NOT NULL,
amount DECIMAL(10,2) CHECK(amount>0),
transaction_date DATE,
branch VARCHAR(30));

INSERT INTO transactions
(transaction_id, customer_name, account_type,
 transaction_type, amount, transaction_date, branch)
VALUES
(1, 'Arun', 'Savings', 'Deposit', 25000, '2024-01-10', 'Chennai'),
(2, 'Priya', 'Current', 'Withdrawal', 12000, '2024-01-15', 'Bangalore'),
(3, 'Karthik', 'Savings', 'Deposit', 18000, '2024-02-05', 'Chennai'),
(4, 'Divya', 'Current', 'Withdrawal', 22000, '2024-02-20', 'Mumbai'),
(5, 'Ravi', 'Savings', 'Deposit', 30000, '2024-03-12', 'Bangalore'),
(6, 'Meena', 'Savings', 'Withdrawal', 8000, '2024-03-18', 'Chennai'),
(7, 'Suresh', 'Current', 'Deposit', 45000, '2024-04-10', 'Mumbai'),
(8, 'Nisha', 'Savings', 'Withdrawal', 15000, '2024-04-15', 'Chennai'),
(9, 'Vignesh', 'Current', 'Deposit', 35000, '2024-05-05', 'Bangalore'),
(10, 'Kiran', 'Savings', 'Withdrawal', 10000, '2024-05-20', 'Mumbai');

SELECT * FROM transactions;
SELECT UPPER(customer_name) AS result FROM transactions;
SELECT MONTH(transaction_date) AS Month_No , YEAR(transaction_date) AS YEAR_NO FROM transactions;
SELECT * FROM transactions WHERE amount>10000;
SELECT branch ,SUM(amount) AS Total_Transactions FROM transactions GROUP BY branch;
SELECT branch ,AVG(amount) as Average_Transactions FROM transactions GROUP BY branch HAVING Average_Transactions >15000;
SELECT COUNT(CASE WHEN transaction_type = 'Deposit' THEN 1 END) AS Deposit_Transaction,
COUNT(CASE WHEN transaction_type = 'Withdrawal' THEN 1 END) AS Withdrawal_Transaction 
FROM transactions;
SELECT branch ,SUM(amount) AS Total_Transactions FROM transactions GROUP BY branch ORDER BY Total_transactions DESC LIMIT 1;
SELECT customer_name FROM transactions WHERE customer_name LIKE '%n';


