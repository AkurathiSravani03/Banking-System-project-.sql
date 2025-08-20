-- Create and Use Database
CREATE DATABASE BankingSystem;
USE BankingSystem;

-- Customers Table
CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100)
);

-- Accounts Table
CREATE TABLE Accounts (
    account_id INT PRIMARY KEY,
    customer_id INT,
    account_type VARCHAR(50),
    balance DECIMAL(12, 2),
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);

-- Transactions Table
CREATE TABLE Transactions (
    transaction_id INT PRIMARY KEY AUTO_INCREMENT,
    account_id INT,
    amount DECIMAL(12, 2),
    transaction_type VARCHAR(10), -- 'DEPOSIT' or 'WITHDRAWAL'
    transaction_date DATE,
    FOREIGN KEY (account_id) REFERENCES Accounts(account_id)
);

-- Sample Data: Customers
INSERT INTO Customers VALUES
(1, 'Alice', 'alice@gmail.com'),
(2, 'Bob', 'bob@yahoo.com'),
(3, 'Charlie', 'charlie@gmail.com');

SELECT * FROM Customers;

-- Sample Data: Accounts
INSERT INTO Accounts VALUES
(1001, 1, 'Savings', 50000.00),
(1002, 2, 'Current', 30000.00),
(1003, 3, 'Savings', 100000.00);

SELECT * FROM Accounts;

-- Sample Data: Transactions
INSERT INTO Transactions (account_id, amount, transaction_type, transaction_date) VALUES
(1001, 5000.00, 'DEPOSIT', '2025-08-10'),
(1002, 2000.00, 'WITHDRAWAL', '2025-08-11'),
(1003, 15000.00, 'DEPOSIT', '2025-08-12');

SELECT * FROM Transactions;

-- UPDATE: Change email of a customer
UPDATE Customers
SET email = 'new_alice@gmail.com'
WHERE customer_id = 1;

-- DELETE: Remove an account
DELETE FROM Accounts
WHERE account_id = 1003;

-- WHERE: Select customers with Gmail accounts
SELECT * FROM Customers
WHERE email LIKE '%@gmail.com';

-- Aggregate Functions: Total balance and average balance
SELECT 
    COUNT(*) AS total_accounts,
    SUM(balance) AS total_balance,
    AVG(balance) AS avg_balance
FROM Accounts;

-- GROUP BY: Total transactions for each account
SELECT 
    A.account_id,
    SUM(T.amount) AS total_transacted
FROM Transactions T
JOIN Accounts A ON T.account_id = A.account_id
GROUP BY A.account_id;

-- HAVING: Accounts with total transaction amount over 3000
SELECT 
    A.account_id,
    SUM(T.amount) AS total_transacted
FROM Transactions T
JOIN Accounts A ON T.account_id = A.account_id
GROUP BY A.account_id
HAVING SUM(T.amount) > 3000;

-- LIKE: Find all accounts of type containing 'Sav'
SELECT * FROM Accounts
WHERE account_type LIKE '%Sav%';

-- Subquery: Find customers who have at least one account
SELECT * FROM Customers
WHERE customer_id IN (SELECT DISTINCT customer_id FROM Accounts);

-- Find accounts with balance greater than average balance
SELECT * FROM Accounts
WHERE balance > (SELECT AVG(balance) FROM Accounts);
