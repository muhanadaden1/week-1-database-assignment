-- =====================================================
-- Week 1 Assignment: Library Management Database
-- File: answer.sql
-- =====================================================

-- 1. Create the database
CREATE DATABASE IF NOT EXISTS library_db;

-- 2. Select the database to use
USE library_db;

-- 3. Create the tables

-- Authors table
CREATE TABLE authors (
    author_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    country VARCHAR(50)
);

-- Books table
CREATE TABLE books (
    book_id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(150) NOT NULL,
    author_id INT NOT NULL,
    genre VARCHAR(50),
    published_year YEAR,
    copies_available INT DEFAULT 1,
    FOREIGN KEY (author_id) REFERENCES authors(author_id)
);

-- Members table
CREATE TABLE members (
    member_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(20),
    join_date DATE NOT NULL
);

-- Borrowings table
CREATE TABLE borrowings (
    borrowing_id INT AUTO_INCREMENT PRIMARY KEY,
    book_id INT NOT NULL,
    member_id INT NOT NULL,
    borrow_date DATE NOT NULL,
    return_date DATE,
    FOREIGN KEY (book_id) REFERENCES books(book_id),
    FOREIGN KEY (member_id) REFERENCES members(member_id)
);

-- 4. Insert sample data

INSERT INTO authors (first_name, last_name, country) VALUES
('Chinua', 'Achebe', 'Nigeria'),
('Ngugi', 'wa Thiong''o', 'Kenya'),
('Nuruddin', 'Farah', 'Somalia'),
('George', 'Orwell', 'United Kingdom');

INSERT INTO books (title, author_id, genre, published_year, copies_available) VALUES
('Things Fall Apart', 1, 'Fiction', 1958, 5),
('A Grain of Wheat', 2, 'Fiction', 1967, 3),
('Maps', 3, 'Fiction', 1986, 2),
('1984', 4, 'Dystopian', 1949, 4);

INSERT INTO members (full_name, email, phone, join_date) VALUES
('Amina Hassan', 'amina@example.com', '0700111222', '2026-01-10'),
('John Kamau', 'john@example.com', '0700333444', '2026-02-05'),
('Fadumo Ali', 'fadumo@example.com', '0700555666', '2026-03-15');

INSERT INTO borrowings (book_id, member_id, borrow_date, return_date) VALUES
(1, 1, '2026-04-01', '2026-04-15'),
(3, 2, '2026-04-03', NULL),
(4, 3, '2026-04-10', NULL);

-- 5. Basic queries to check the data

-- View all tables
SHOW TABLES;

-- View all books
SELECT * FROM books;

-- Books with their authors
SELECT b.title, a.first_name, a.last_name, b.genre
FROM books b
JOIN authors a ON b.author_id = a.author_id;

-- Books that are currently borrowed (not yet returned)
SELECT m.full_name, b.title, br.borrow_date
FROM borrowings br
JOIN members m ON br.member_id = m.member_id
JOIN books b ON br.book_id = b.book_id
WHERE br.return_date IS NULL;

-- 6. Update and delete examples

-- Update: mark a book as returned
UPDATE borrowings
SET return_date = '2026-04-20'
WHERE borrowing_id = 2;

-- Update: change number of copies
UPDATE books
SET copies_available = 6
WHERE book_id = 1;

-- Delete: remove a member's borrowing record
DELETE FROM borrowings
WHERE borrowing_id = 3;
