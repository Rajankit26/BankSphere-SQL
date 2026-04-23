# 💳 BankSphere SQL Database

This repository contains the SQL database design and query implementations for the **BankSphere** banking application. The goal of this project is to model real-world banking operations such as user management, account handling, and secure fund transfers using relational database concepts.

---

## 📌 Features

- User management (create and manage users)
- Account management with balance tracking
- Secure money transfer between accounts
- Transaction history tracking
- Audit logging using triggers
- Data integrity using constraints

---

## 🗂️ Database Schema

The database consists of the following main tables:

### 1. Users
Stores user information such as name and email.

### 2. Accounts
Stores account details linked to users, including balance and account type.

### 3. Transactions
Tracks money transfers between accounts with status and timestamps.

### 4. Transaction_Audit
Maintains logs of transaction-related actions using database triggers.

---

## ⚙️ SQL Concepts Used

- Primary and Foreign Keys  
- Constraints (CHECK, UNIQUE)  
- Indexing for performance  
- JOIN operations  
- Aggregate functions  
- Subqueries  
- Window functions (RANK, running total)  
- Stored Procedures (for fund transfer logic)  
- Transactions (to maintain data consistency)

---

## 🔄 Key Operations

- Fetch account balance  
- Retrieve transaction history  
- Transfer money between accounts using stored procedure  
- Identify top users by balance  
- Generate monthly transaction reports  

---

## 🚀 How to Use

1. Run the `schema.sql` file to create tables and database structure  
2. Execute `queries.sql` to test queries and operations  
3. Use the stored procedure `TransferMoney` for simulating transactions  

---

## 🎯 Learning Outcome

Through this project, I gained hands-on experience in designing relational databases, writing efficient SQL queries, and implementing advanced database concepts such as triggers, stored procedures, and transaction management. This helped me understand how databases support real-world applications like banking systems.

---

## 📎 Project Context

This database is part of the backend system for the **BankSphere** application, which is designed using a microservices architecture.
