-- =========================================
-- WEEK 1 DATABASE ASSIGNMENT
-- Project: SpendWise Budget Management System
-- Author: Metto Jackson
-- =========================================

-- 1. Create the database
CREATE DATABASE spendwise_db;

-- 2. Select the database
USE spendwise_db;

-- 3. Create the users table
CREATE TABLE users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 4. Create the categories table
CREATE TABLE categories (
    category_id INT AUTO_INCREMENT PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL,
    category_type ENUM('Income', 'Expense') NOT NULL
);

-- 5. Create the expenses table
CREATE TABLE expenses (
    expense_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    category_id INT NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    description VARCHAR(255),
    expense_date DATE NOT NULL,

    FOREIGN KEY (user_id) REFERENCES users(user_id),
    FOREIGN KEY (category_id) REFERENCES categories(category_id)
);

-- 6. Insert sample users
INSERT INTO users (full_name, email)
VALUES
('John Doe', 'john@example.com'),
('Jane Smith', 'jane@example.com');

-- 7. Insert sample categories
INSERT INTO categories (category_name, category_type)
VALUES
('Salary', 'Income'),
('Food', 'Expense'),
('Transport', 'Expense'),
('Shopping', 'Expense');

-- 8. View all users
SELECT * FROM users;

-- 9. View all categories
SELECT * FROM categories;

-- 10. View all expenses
SELECT * FROM expenses;
