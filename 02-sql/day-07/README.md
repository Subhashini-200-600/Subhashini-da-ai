# Day 01 — Concepts in My Own Words

## 1. SQL vs MySQL vs RDBMS vs MySQL Workbench

**SQL:** A language used to communicate with databases and manage data.

**MySQL:** Database software used to store and manage data in tables.

**RDBMS:** A database management system that stores data in related tables using keys.

**MySQL Workbench:** A graphical tool used to write SQL queries, execute them, and view the results.

## 2. Client vs Server

A **Client** is an application that sends requests to a server.

A **Server** receives the requests, processes them, and sends back the results.

**Example:** When a student checks exam results using a college website, the website acts as a client, and the college server provides the requested results.

## 3. Primary Key vs Foreign Key

**Primary Key (PK):** Uniquely identifies each record in a table. It does not allow duplicate or NULL values.

**Foreign Key (FK):** Connects two tables by referring to the Primary Key of another table.

**TrustBank Example:**

- `customer_id` in the `customers` table is the Primary Key.
- `customer_id` in the `accounts` table is the Foreign Key because it refers to the `customers` table.

## 4. Banking Concepts

**Savings Account:** An account used by individuals to save money, receive salaries, and make daily payments. It provides a small amount of interest.

**Current Account:** An account mainly used by businesses for frequent transactions. It usually does not provide interest.

**Fixed Deposit (FD):** Money deposited for a fixed period to earn a higher interest rate.

**NPA (Non-Performing Asset):** A loan becomes an NPA when its payment is overdue for more than 90 days.

**CASA (Current Account Savings Account):** It represents the total money held in Current and Savings accounts. Banks prefer higher CASA because these deposits have low interest costs.
