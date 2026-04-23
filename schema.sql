CREATE TABLE Users (
    id INT PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100)
);

CREATE TABLE Accounts (
    account_id INT PRIMARY KEY,
    user_id INT,
    balance DECIMAL,
    FOREIGN KEY (user_id) REFERENCES Users(id)
);

CREATE TABLE Transactions (
    transaction_id INT PRIMARY KEY,
    from_account INT,
    to_account INT,
    amount DECIMAL
);

-- Add constraints for data integrity
ALTER TABLE Accounts
ADD CONSTRAINT chk_balance CHECK (balance >= 0);

ALTER TABLE Transactions
ADD CONSTRAINT chk_amount CHECK (amount > 0);

-- Add ENUM-like restriction (MySQL)
ALTER TABLE Transactions
MODIFY status ENUM('PENDING', 'SUCCESS', 'FAILED') DEFAULT 'PENDING';

-- Add UNIQUE constraint
ALTER TABLE Accounts
ADD CONSTRAINT unique_user_account UNIQUE (user_id, account_type);

CREATE TABLE Transaction_Audit (
    audit_id INT PRIMARY KEY AUTO_INCREMENT,
    transaction_id INT,
    action VARCHAR(50),
    action_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);