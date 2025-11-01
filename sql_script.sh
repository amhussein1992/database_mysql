CREATE DATABASE LibraryDB;
USE LibraryDB;

SHOW DATABASES;

CREATE TABLE Books (
    BookID INT PRIMARY KEY,
    Title VARCHAR(100) NOT NULL,
    Author VARCHAR(100),
    ISBN VARCHAR(13) UNIQUE,
    PublishedYear INT,
    CopiesAvailable INT DEFAULT 0
);

CREATE TABLE Members (
    MemberID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    MembershipDate DATE
);

CREATE TABLE Loans (
    LoanID INT PRIMARY KEY,
    MemberID INT,
    BookID INT,
    LoanDate DATE,
    ReturnDate DATE,
    FOREIGN KEY (MemberID) REFERENCES Members(MemberID),
    FOREIGN KEY (BookID) REFERENCES Books(BookID)
);


INSERT INTO Books (BookID, Title, Author, ISBN, PublishedYear, CopiesAvailable) VALUES
(1, 'The Great Gatsby', 'F. Scott Fitzgerald', '9780743273565', 1925, 3),
(2, 'To Kill a Mockingbird', 'Harper Lee', '9780061120084', 1960, 2),
(3, '1984', 'George Orwell', '9780451524935', 1949, 5),
(4, 'Pride and Prejudice', 'Jane Austen', '9780141439518', 1813, 4),
(5, 'The Hobbit', 'J.R.R. Tolkien', '9780547928227', 1937, 1);

INSERT INTO Members (MemberID, FirstName, LastName, MembershipDate) VALUES
(101, 'John', 'Smith', '2023-01-15'),
(102, 'Sarah', 'Johnson', '2023-03-20'),
(103, 'Michael', 'Brown', '2023-05-10');

INSERT INTO Loans (LoanID, MemberID, BookID, LoanDate, ReturnDate) VALUES
(1001, 101, 1, '2024-01-10', NULL),
(1002, 102, 3, '2024-01-12', '2024-01-20');



SELECT * FROM Books;
SELECT * FROM Members WHERE MembershipDate > '2023-02-01';
SELECT * FROM Books WHERE CopiesAvailable > 5;


UPDATE Books SET CopiesAvailable = CopiesAvailable - 1 WHERE BookID = 1;
INSERT INTO Members (MemberID, FirstName, LastName, MembershipDate) VALUES
(104, 'Emily', 'Davis', '2023-06-01');
DELETE FROM Members 
WHERE MemberID NOT IN (SELECT DISTINCT MemberID FROM Loans);



SELECT m.FirstName, m.LastName, b.Title, l.LoanDate
FROM Members m
JOIN Loans l ON m.MemberID = l.MemberID
JOIN Books b ON l.BookID = b.BookID;

SELECT m.MemberID, m.FirstName, m.LastName, COUNT(l.LoanID) AS BooksBorrowed
FROM Members m
LEFT JOIN Loans l ON m.MemberID = l.MemberID
GROUP BY m.MemberID, m.FirstName, m.LastName;

