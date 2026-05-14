-- ============================================================
--  College Fee Payment System – Database Setup Script
--  Run this in MySQL before deploying the web application
-- ============================================================

-- 1. Create and select the database
CREATE DATABASE IF NOT EXISTS CollegeFeeDB
    CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

USE CollegeFeeDB;

-- 2. Create the FeePayments table
CREATE TABLE IF NOT EXISTS FeePayments (
    PaymentID   INT           PRIMARY KEY AUTO_INCREMENT,
    StudentID   INT           NOT NULL,
    StudentName VARCHAR(100)  NOT NULL,
    PaymentDate DATE          NOT NULL,
    Amount      DECIMAL(10,2) NOT NULL CHECK (Amount > 0),
    Status      VARCHAR(20)   NOT NULL DEFAULT 'Pending'
                              CHECK (Status IN ('Paid','Pending','Overdue'))
) ENGINE=InnoDB;

-- 3. Insert sample data for demonstration
INSERT INTO FeePayments (StudentID, StudentName, PaymentDate, Amount, Status) VALUES
(1001, 'Ravi Kumar',       '2024-01-10', 15000.00, 'Paid'),
(1002, 'Priya Sharma',     '2024-01-15', 12500.00, 'Paid'),
(1003, 'Arun Nair',        '2024-02-05', 15000.00, 'Overdue'),
(1004, 'Sneha Patel',      '2024-02-10', 13000.00, 'Paid'),
(1005, 'Mohammed Ali',     '2024-02-20', 15000.00, 'Pending'),
(1006, 'Divya Menon',      '2024-03-01', 12500.00, 'Overdue'),
(1007, 'Kiran Reddy',      '2024-03-15', 15000.00, 'Paid'),
(1008, 'Pooja Singh',      '2024-03-20', 14000.00, 'Pending'),
(1009, 'Suresh Babu',      '2024-04-01', 15000.00, 'Paid'),
(1010, 'Anjali Gupta',     '2024-04-05', 13500.00, 'Overdue');

-- 4. Verify
SELECT * FROM FeePayments;
SELECT Status, COUNT(*) AS Count, SUM(Amount) AS Total
FROM   FeePayments
GROUP  BY Status;
