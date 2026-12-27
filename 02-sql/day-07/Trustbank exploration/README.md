**DAY 2 — TRUSTBANK EXPLORATION**



**1. How many branches does TrustBank have, and in which cities?**



**SQL Command:**

SELECT \* FROM branches;



**Answer:**

TrustBank has 12 branches across 7 cities: Chennai, Coimbatore, Madurai, Bengaluru, Hyderabad, Kochi and Tiruchirappalli.



**2. Pick one customer and find their account types.**



**SQL Command:**

SELECT \* FROM customers LIMIT 10;



SELECT \* FROM accounts

WHERE customer\_id = 'C00001';



**Answer:**

I selected customer Arun Sharma (C00001). He has two accounts: Savings and Fixed Deposit (FD).



**3. What values appear in transactions.channel? Are any strange?**



**SQL Command:**

SELECT DISTINCT channel FROM transactions;



**Answer:**

The channel values are NEFT, NEFT-OUT, Card, ATM, Branch, UPI, IMPS, CARD-POS, RTGS, BR-CASH, IMPS-P2A, ATM-WDL, UPI-P2M, UPI-P2P and RTGS-OUT.



Some values have specific suffixes or abbreviations, such as NEFT-OUT, IMPS-P2A, ATM-WDL and BR-CASH.



**4. Which transactions columns are dates, numbers and text?**



**SQL Command:**

DESCRIBE transactions;



**Answer:**

Date/Time: txn\_datetime (DATETIME)



Numbers: txn\_id (BIGINT), amount (DECIMAL(12,2))



Text: account\_id, txn\_type, channel and category (VARCHAR).



**5. Find one loan row and explain each column in simple words.**



**SQL Command:**

SELECT \* FROM loans LIMIT 1;



**Answer:**

Selected Loan ID: LN000001



Loan Type: Home Loan.



Principal: Original loan amount (₹18,19,000).



Interest Rate: Annual interest rate (9.13%).



Tenure: Repayment period (240 months).



Start Date: Loan started on 2021-06-26.



EMI: Monthly payment (₹16,518.41).



Outstanding: Remaining loan amount (₹14,80,211.25).



Overdue Days: 0 days.



Status: Active.



