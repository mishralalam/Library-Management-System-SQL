# Library Management System (SQL) – Submission Package

**Author:** Lalam Mishra  
**Date:** 2025-08-14 15:14

## 1) Problem Statement
Build a Library Management System using SQL to store and manage data about books, members, and transactions.

## 2) Tech Stack
- **Database:** MySQL (works with MariaDB, PostgreSQL with slight syntax changes)
- **Data Storage:** Relational tables
- **Operations:** CRUD (Create, Read, Update, Delete)

## 3) Features Implemented
- Add and view books
- Search books by title
- Add members
- Issue and return books
- Track book transactions

## 4) How to Run
1. Open MySQL command line or GUI tool (e.g., phpMyAdmin, MySQL Workbench)
2. Execute `library_management.sql` to create the database and tables
3. Run provided queries to test functionality

## 5) Sample Queries
- **View All Books:**
```sql
SELECT * FROM Books;
```
- **Search Books:**
```sql
SELECT * FROM Books WHERE Title LIKE '%Java%';
```
- **Issue Book:**
```sql
UPDATE Books SET IsIssued = TRUE WHERE BookID = 1;
```

## 6) Future Enhancements
- Add due dates and fines
- Implement role-based access (Admin/Member)
- Create stored procedures for issue/return operations