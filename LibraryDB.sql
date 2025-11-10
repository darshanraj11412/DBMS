CREATE DATABASE LibraryDB;
USE LibraryDB;

CREATE TABLE Book (
  BookID INT PRIMARY KEY,
  Title VARCHAR(100),
  Author VARCHAR(100),
  Price DECIMAL(8,2)
);

CREATE TABLE Member (
  MemID INT PRIMARY KEY,
  MemName VARCHAR(100),
  Dept VARCHAR(50)
);

CREATE TABLE Issue (
  IssueID INT PRIMARY KEY,
  BookID INT,
  MemID INT,
  IssueDate DATE,
  FOREIGN KEY (BookID) REFERENCES Book(BookID),
  FOREIGN KEY (MemID) REFERENCES Member(MemID)
);

INSERT INTO Book VALUES
(1, 'Python Programming', 'Guido Van Rossum', 500),
(2, 'Database Systems', 'C.J. Date', 650),
(3, 'Operating Systems', 'Silberschatz', 700),
(4, 'Computer Networks', 'Tanenbaum', 600),
(5, 'AI Basics', 'Russell', 800);

INSERT INTO Member VALUES
(101, 'Alice', 'CSE'),
(102, 'Bob', 'IT'),
(103, 'Charlie', 'ECE');

INSERT INTO Issue VALUES
(201, 1, 101, '2025-11-01'),
(202, 3, 102, '2025-11-05');

UPDATE Book SET Price = 750 WHERE BookID = 3;

DELETE FROM Member WHERE MemID = 103;

SELECT SUM(Price) AS TotalPrice, AVG(Price) AS AvgPrice FROM Book;

SELECT MAX(LENGTH(Title)) AS LongestTitle FROM Book;

SELECT UPPER(Author) AS AuthorName FROM Book;

SELECT M.MemName, B.Title, I.IssueDate
FROM Issue I
JOIN Member M ON I.MemID = M.MemID
JOIN Book B ON I.BookID = B.BookID;

SELECT M.MemName, COUNT(I.IssueID) AS TotalIssues
FROM Member M
LEFT JOIN Issue I ON M.MemID = I.MemID
GROUP BY M.MemName;

DELIMITER //
CREATE PROCEDURE DiscountBooks()
BEGIN
  UPDATE Book SET Price = Price * 0.95;
END //
DELIMITER ;

DELIMITER //
CREATE TRIGGER PreventDuplicateIssue
BEFORE INSERT ON Issue
FOR EACH ROW
BEGIN
  IF (NEW.BookID IN (SELECT BookID FROM Issue)) THEN
    SIGNAL SQLSTATE '45000'
    SET MESSAGE_TEXT = 'Book already issued!';
  END IF;
END //
DELIMITER ;


