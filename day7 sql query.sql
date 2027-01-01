SELECT * FROM trustbank.branches;
--  How many branches are there, and in which cities
SELECT DISTINCT city FROM trustbank.branches;

-- Pick one customer and find their accounts
SELECT * FROM trustbank.customers LIMIT 10;

-- Find Customer Accounts
SELECT *
FROM trustbank.accounts
WHERE customer_id = 'C00001';

-- What values are in the transactions channel column? Are there any strange ones
SELECT DISTINCT channel
FROM trustbank.transactions;

-- Which columns in transactions are dates, numbers and text
DESCRIBE trustbank.transactions;

-- Find one loan row and explain its columns
SELECT * FROM loans LIMIT 1;

-- 
