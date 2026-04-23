-- Check balance
SELECT balance FROM Accounts WHERE account_id = 1;

-- Transaction history
SELECT * FROM Transactions WHERE from_account = 1;

-- Join example
SELECT Users.name, Accounts.balance
FROM Users
JOIN Accounts ON Users.id = Accounts.user_id;

--  Get total balance per user
SELECT u.name, SUM(a.balance) AS total_balance
FROM Users u
JOIN Accounts a ON u.user_id = a.user_id
GROUP BY u.user_id;

--  Get top 5 users by balance
SELECT u.name, SUM(a.balance) AS total_balance
FROM Users u
JOIN Accounts a ON u.user_id = a.user_id
GROUP BY u.user_id
ORDER BY total_balance DESC
LIMIT 5;

--  Transaction history with user details
SELECT t.transaction_id, u1.name AS sender, u2.name AS receiver, t.amount, t.status
FROM Transactions t
JOIN Accounts a1 ON t.from_account = a1.account_id
JOIN Users u1 ON a1.user_id = u1.user_id
JOIN Accounts a2 ON t.to_account = a2.account_id
JOIN Users u2 ON a2.user_id = u2.user_id;

--  Find users with no transactions
SELECT u.name
FROM Users u
LEFT JOIN Accounts a ON u.user_id = a.user_id
LEFT JOIN Transactions t ON a.account_id = t.from_account
WHERE t.transaction_id IS NULL;

--  Monthly transaction summary
SELECT 
    MONTH(created_at) AS month,
    SUM(amount) AS total_amount
FROM Transactions
GROUP BY MONTH(created_at);

--  Window Function
SELECT 
    transaction_id,
    amount,
    SUM(amount) OVER (ORDER BY created_at) AS running_total
FROM Transactions;

--  Rank users by balance
SELECT 
    u.name,
    SUM(a.balance) AS total_balance,
    RANK() OVER (ORDER BY SUM(a.balance) DESC) AS rank_position
FROM Users u
JOIN Accounts a ON u.user_id = a.user_id
GROUP BY u.user_id;

--  Subquery: Users with above average balance
SELECT name
FROM Users
WHERE user_id IN (
    SELECT user_id FROM Accounts
    GROUP BY user_id
    HAVING AVG(balance) > (
        SELECT AVG(balance) FROM Accounts
    )
);

--  Failed transactions
SELECT * FROM Transactions WHERE status = 'FAILED';

-- Call stored procedure
CALL TransferMoney(1, 2, 500.00);