USE paywave;

-- Q1: Successful transactions
SELECT *
FROM transactions
WHERE status = 'Success';

-- Q2: Transactions between Rs.500 and Rs.2000
SELECT *
FROM transactions
WHERE amount BETWEEN 500 AND 2000;

-- Q3: P2P and P2M transactions
SELECT *
FROM transactions
WHERE txn_type IN ('P2P', 'P2M');

-- Q4: P2 transactions or missing bank partner
SELECT *
FROM transactions
WHERE txn_type LIKE 'P2%'
   OR bank_partner IS NULL;

-- Q5: Top 10 highest-value transactions
SELECT *
FROM transactions
ORDER BY amount DESC
LIMIT 10;

-- Q6: Latest 10 transactions
SELECT *
FROM transactions
ORDER BY txn_time DESC
LIMIT 10;

-- Q7: Unique transaction types
SELECT DISTINCT txn_type
FROM transactions;

-- Q8: Unique bank partners
SELECT DISTINCT bank_partner
FROM transactions;

-- Q9: Categorize transactions by amount
SELECT
    txn_id,
    amount,
    CASE
        WHEN amount >= 5000 THEN 'High'
        WHEN amount >= 1000 THEN 'Medium'
        ELSE 'Low'
    END AS transaction_category
FROM transactions;

-- Q10: Monthly transaction count
SELECT
    DATE_FORMAT(txn_time, '%Y-%m') AS transaction_month,
    COUNT(*) AS total_transactions
FROM transactions
GROUP BY DATE_FORMAT(txn_time, '%Y-%m')
ORDER BY transaction_month;