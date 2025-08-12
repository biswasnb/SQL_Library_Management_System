-- Create database
CREATE DATABASE LibraryDB;
USE LibraryDB;

-- Table for storing books
CREATE TABLE Books (
    BookID INT PRIMARY KEY AUTO_INCREMENT,
    Title VARCHAR(100) NOT NULL,
    Author VARCHAR(100),
    Genre VARCHAR(50),
    Available BOOLEAN DEFAULT TRUE
);

-- Table for storing members
CREATE TABLE Members (
    MemberID INT PRIMARY KEY AUTO_INCREMENT,
    Name VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE,
    JoinDate DATE DEFAULT CURRENT_DATE
);

-- Table for storing borrowing records
CREATE TABLE BorrowRecords (
    RecordID INT PRIMARY KEY AUTO_INCREMENT,
    BookID INT,
    MemberID INT,
    BorrowDate DATE DEFAULT CURRENT_DATE,
    ReturnDate DATE,
    FOREIGN KEY (BookID) REFERENCES Books(BookID),
    FOREIGN KEY (MemberID) REFERENCES Members(MemberID)
);

-- Insert sample books
INSERT INTO Books (Title, Author, Genre) VALUES
('The Great Gatsby', 'F. Scott Fitzgerald', 'Fiction'),
('To Kill a Mockingbird', 'Harper Lee', 'Fiction'),
('A Brief History of Time', 'Stephen Hawking', 'Science');

-- Insert sample members
INSERT INTO Members (Name, Email) VALUES
('Alice Johnson', 'alice@example.com'),
('Bob Smith', 'bob@example.com');

-- Record a borrow transaction
INSERT INTO BorrowRecords (BookID, MemberID) VALUES (1, 1);

-- View all borrowed books with member details
SELECT b.Title, m.Name, br.BorrowDate, br.ReturnDate
FROM BorrowRecords br
JOIN Books b ON br.BookID = b.BookID
JOIN Members m ON br.MemberID = m.MemberID;

