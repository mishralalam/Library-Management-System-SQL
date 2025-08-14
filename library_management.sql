-- Library Management System - SQL Version

-- 1. Create Database
CREATE DATABASE LibraryDB;
USE LibraryDB;

-- 2. Create Tables
CREATE TABLE Books (
    BookID INT PRIMARY KEY AUTO_INCREMENT,
    Title VARCHAR(100) NOT NULL,
    Author VARCHAR(100),
    IsIssued BOOLEAN DEFAULT FALSE
);

CREATE TABLE Members (
    MemberID INT PRIMARY KEY AUTO_INCREMENT,
    Name VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE
);

CREATE TABLE Transactions (
    TransactionID INT PRIMARY KEY AUTO_INCREMENT,
    BookID INT,
    MemberID INT,
    IssueDate DATE,
    ReturnDate DATE,
    FOREIGN KEY (BookID) REFERENCES Books(BookID),
    FOREIGN KEY (MemberID) REFERENCES Members(MemberID)
);

-- 3. Insert Sample Data
INSERT INTO Books (Title, Author) VALUES
('Java Basics', 'John Doe'),
('Python for Beginners', 'Jane Smith'),
('Data Structures', 'Robert Brown');

INSERT INTO Members (Name, Email) VALUES
('Alice', 'alice@example.com'),
('Bob', 'bob@example.com');

-- 4. Example Queries

-- View all books
SELECT * FROM Books;

-- Search book by keyword
SELECT * FROM Books WHERE Title LIKE '%Java%';

-- Issue a book
UPDATE Books SET IsIssued = TRUE WHERE BookID = 1;
INSERT INTO Transactions (BookID, MemberID, IssueDate) VALUES (1, 1, CURDATE());

-- Return a book
UPDATE Books SET IsIssued = FALSE WHERE BookID = 1;
UPDATE Transactions SET ReturnDate = CURDATE() WHERE BookID = 1 AND ReturnDate IS NULL;

-- View issued books
SELECT * FROM Books WHERE IsIssued = TRUE;