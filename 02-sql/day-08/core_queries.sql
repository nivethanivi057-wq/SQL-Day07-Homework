
USE paywave;

-- 1. WHERE: Transactions above 1000
SELECT *
FROM transactions
WHERE amount > 1000;

-- 2. WHERE: Transactions with cashback
SELECT *
FROM transactions
WHERE cashback > 0;

-- 3. WHERE: Transactions with a status
SELECT *
FROM transactions
WHERE status IS NOT NULL;

-- 4. WHERE: Merchants in Chennai
SELECT *
FROM merchants
WHERE city = 'Chennai';

-- 5. ORDER BY and LIMIT: Top 5 highest transactions
SELECT *
FROM transactions
ORDER BY amount DESC
LIMIT 5;

-- 6. ORDER BY and LIMIT: Latest 5 registered users
SELECT *
FROM users
ORDER BY signup_date DESC
LIMIT 5;

-- 7. DISTINCT: Unique merchant categories
SELECT DISTINCT category
FROM merchants;

-- 8. DISTINCT: Unique user cities
SELECT DISTINCT city
FROM users;

-- 9. CASE WHEN: Transaction amount category
SELECT
    txn_id,
    amount,
    CASE
        WHEN amount >= 5000 THEN 'High'
        WHEN amount >= 1000 THEN 'Medium'
        ELSE 'Low'
    END AS amount_category
FROM transactions;

-- 10. DATE FUNCTION: Transactions by year
SELECT
    YEAR(txn_time) AS transaction_year,
    COUNT(*) AS total_transactions
FROM transactions
GROUP BY YEAR(txn_time);
