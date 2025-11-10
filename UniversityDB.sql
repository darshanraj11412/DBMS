CREATE DATABASE UniversityDB;
USE UniversityDB;
CREATE TABLE Departments (
    DeptID INT PRIMARY KEY,
    DeptName VARCHAR(100) NOT NULL
);
CREATE TABLE Professors (
    ProfID INT PRIMARY KEY,
    ProfName VARCHAR(100),
    Salary DECIMAL(10,2),
    DeptID INT,
    FOREIGN KEY (DeptID) REFERENCES Departments(DeptID)
);
CREATE TABLE Courses (
    CourseID INT PRIMARY KEY,
    CourseName VARCHAR(100),
    DeptID INT,
    FOREIGN KEY (DeptID) REFERENCES Departments(DeptID)
);
CREATE TABLE Students (
    StudentID INT PRIMARY KEY,
    StudentName VARCHAR(100),
    Age INT,
    DeptID INT,
    FOREIGN KEY (DeptID) REFERENCES Departments(DeptID)
);
CREATE TABLE Enrollments (
    EnrollmentID INT PRIMARY KEY,
    StudentID INT,
    CourseID INT,
    FOREIGN KEY (StudentID) REFERENCES Students(StudentID),
    FOREIGN KEY (CourseID) REFERENCES Courses(CourseID)
);
ALTER TABLE Students
ADD PhoneNumber VARCHAR(15);
ALTER TABLE Courses
MODIFY CourseName VARCHAR(150);


INSERT INTO Departments (DeptID, DeptName) VALUES
(1, 'Computer Science'),
(2, 'Mechanical Engineering'),
(3, 'Business Administration');

INSERT INTO Professors (ProfID, ProfName, DeptID) VALUES
(101, 'Dr.C Namith Jain ', 1),
(102, 'Dr.Gnana Prakash', 2),
(103, 'Dr.Dakshith Saraf', 3);

INSERT INTO Courses (CourseID, CourseName, DeptID) VALUES
(201, 'Database Management Systems', 1),
(202, 'Thermodynamics', 2),
(203, 'Business Communication', 3);

INSERT INTO Students (StudentID, StudentName, Age, DeptID, PhoneNumber) VALUES
(301, 'Arjun Verma', 20, 1, '9876543210'),
(302, 'Sneha Rao', 21, 2, '9123456780'),
(303, 'Rohit Mehta', 22, 3, '9988776655');

INSERT INTO Enrollments (EnrollmentID, StudentID, CourseID) VALUES
(401, 301, 201),  -- Arjun → DBMS
(402, 302, 202),  -- Sneha → Thermodynamics
(403, 303, 203);  -- Rohit → Business Communication

DROP TABLE Enrollments;












