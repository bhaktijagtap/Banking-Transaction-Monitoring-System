
CREATE DATABASE banking_system;
USE banking_system;

CREATE TABLE customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(15),
    city VARCHAR(50)
);

CREATE TABLE accounts (
    account_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    account_type VARCHAR(20),
    balance DECIMAL(12,2) DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE transactions (
    transaction_id INT PRIMARY KEY AUTO_INCREMENT,
    account_id INT,
    transaction_type VARCHAR(20),
    amount DECIMAL(10,2),
    transaction_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(20),
    FOREIGN KEY (account_id) REFERENCES accounts(account_id)
);

INSERT INTO customers (full_name, email, phone, city)
VALUES 
('Rahul Sharma', 'rahul@gmail.com', '9876543210', 'Mumbai'),
('Priya Mehta', 'priya@gmail.com', '9123456780', 'Pune'),
('Amit Patil', 'amit@gmail.com', '9988776655', 'Nagpur');

INSERT INTO accounts (customer_id, account_type, balance)
VALUES
(1, 'Savings', 50000),
(2, 'Current', 120000),
(3, 'Savings', 30000);

INSERT INTO transactions (account_id, transaction_type, amount, status)
VALUES
(1, 'deposit', 10000, 'completed'),
(1, 'withdrawal', 7000, 'completed'),
(2, 'withdrawal', 50000, 'completed'),
(3, 'deposit', 15000, 'completed'),
(2, 'withdrawal', 70000, 'pending');

CREATE INDEX idx_account_id
ON transactions(account_id);

DELIMITER //

CREATE PROCEDURE GetAccountBalance(IN acc_id INT)
BEGIN
    SELECT account_id, balance
    FROM accounts
    WHERE account_id = acc_id;
END //

DELIMITER ;

DELIMITER //

CREATE TRIGGER update_balance_after_transaction
AFTER INSERT ON transactions
FOR EACH ROW
BEGIN
    IF NEW.transaction_type = 'deposit' THEN
        UPDATE accounts
        SET balance = balance + NEW.amount
        WHERE account_id = NEW.account_id;
    END IF;

    IF NEW.transaction_type = 'withdrawal' THEN
        UPDATE accounts
        SET balance = balance - NEW.amount
        WHERE account_id = NEW.account_id;
    END IF;
END //

DELIMITER ;
