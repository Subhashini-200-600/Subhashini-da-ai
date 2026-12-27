# DAY 2 — TRUSTBANK EXPLORATION

## 1. How many branches does TrustBank have, and in which cities?

**SQL Command:**

```sql
SELECT * FROM branches;
```

**Answer:**

TrustBank has **12 branches** across **7 cities**:

- Chennai
- Coimbatore
- Madurai
- Bengaluru
- Hyderabad
- Kochi
- Tiruchirappalli

## 2. Pick one customer and find their account types.

**SQL Commands:**

```sql
SELECT * FROM customers LIMIT 10;

SELECT * FROM accounts
WHERE customer_id = 'C00001';
```

**Answer:**

I selected customer **Arun Sharma (C00001)**.

He has two accounts:

1. Savings Account
2. Fixed Deposit (FD)

## 3. What values appear in `transactions.channel`? Are any strange?

**SQL Command:**

```sql
SELECT DISTINCT channel FROM transactions;
```

**Answer:**

The channel values are:

- NEFT
- NEFT-OUT
- Card
- ATM
- Branch
- UPI
- IMPS
- CARD-POS
- RTGS
- BR-CASH
- IMPS-P2A
- ATM-WDL
- UPI-P2M
- UPI-P2P
- RTGS-OUT

Some values have specific suffixes or abbreviations, such as `NEFT-OUT`, `IMPS-P2A`, `ATM-WDL`, and `BR-CASH`.

These represent different transaction types or channel variations and may need further investigation.

## 4. Which `transactions` columns are dates, numbers, and text?

**SQL Command:**

```sql
DESCRIBE transactions;
```

**Answer:**

| Data Type | Columns |
|---|---|
| Date/Time | `txn_datetime` (DATETIME) |
| Numbers | `txn_id` (BIGINT), `amount` (DECIMAL(12,2)) |
| Text | `account_id`, `txn_type`, `channel`, `category` (VARCHAR) |

## 5. Find one loan row and explain each column in simple words.

**SQL Command:**

```sql
SELECT * FROM loans LIMIT 1;
```

**Answer:**

Selected Loan ID: `LN000001`

| Column | Value | Explanation |
|---|---|---|
| Loan Type | Home Loan | Type of loan |
| Principal | ₹18,19,000 | Original loan amount |
| Interest Rate | 9.13% | Annual interest rate |
| Tenure | 240 months | Repayment period |
| Start Date | 2021-06-26 | Date when the loan started |
| EMI | ₹16,518.41 | Monthly payment |
| Outstanding | ₹14,80,211.25 | Remaining loan amount |
| Overdue Days | 0 days | Number of days the payment is overdue |

