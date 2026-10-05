-- SQL Server Database Schema for NoteVerse
IF NOT EXISTS (SELECT name FROM sys.databases WHERE name = N'NoteVerseDB')
BEGIN
    CREATE DATABASE NoteVerseDB;
END
GO

USE NoteVerseDB;
GO

-- Drop tables if they exist (clean setup)
IF OBJECT_ID('dbo.ActivityLogs', 'U') IS NOT NULL DROP TABLE dbo.ActivityLogs;
IF OBJECT_ID('dbo.Purchases', 'U') IS NOT NULL DROP TABLE dbo.Purchases;
IF OBJECT_ID('dbo.Notes', 'U') IS NOT NULL DROP TABLE dbo.Notes;
IF OBJECT_ID('dbo.Categories', 'U') IS NOT NULL DROP TABLE dbo.Categories;
IF OBJECT_ID('dbo.Users', 'U') IS NOT NULL DROP TABLE dbo.Users;
GO

-- 1. Users Table
CREATE TABLE Users (
    UserID INT IDENTITY(1,1) PRIMARY KEY,
    FullName NVARCHAR(100) NOT NULL,
    Email NVARCHAR(100) NOT NULL UNIQUE,
    PasswordHash NVARCHAR(256) NOT NULL,
    UserRole NVARCHAR(20) NOT NULL DEFAULT 'Student', -- 'Student' or 'Admin'
    University NVARCHAR(150) NULL,
    Course NVARCHAR(100) NULL,
    CreatedAt DATETIME NOT NULL DEFAULT GETDATE()
);

-- 2. Categories Table
CREATE TABLE Categories (
    CategoryID INT IDENTITY(1,1) PRIMARY KEY,
    CategoryName NVARCHAR(100) NOT NULL,
    Code NVARCHAR(20) NOT NULL
);

-- 3. Notes Table
CREATE TABLE Notes (
    NoteID INT IDENTITY(1,1) PRIMARY KEY,
    SellerID INT NOT NULL FOREIGN KEY REFERENCES Users(UserID),
    Title NVARCHAR(200) NOT NULL,
    University NVARCHAR(150) NOT NULL,
    Course NVARCHAR(100) NOT NULL,
    Branch NVARCHAR(100) NOT NULL,
    Semester INT NOT NULL,
    Subject NVARCHAR(100) NOT NULL,
    Description NVARCHAR(MAX) NULL,
    FilePath NVARCHAR(300) NOT NULL,
    SuggestedPrice DECIMAL(10,2) NOT NULL DEFAULT 0.00,
    FinalPrice DECIMAL(10,2) NOT NULL DEFAULT 0.00,
    Status NVARCHAR(20) NOT NULL DEFAULT 'Pending', -- 'Pending', 'Approved', 'Rejected'
    AdminComment NVARCHAR(500) NULL,
    PageCount INT NOT NULL DEFAULT 1,
    Rating DECIMAL(3,2) NOT NULL DEFAULT 5.00,
    TotalReviews INT NOT NULL DEFAULT 1,
    TotalSales INT NOT NULL DEFAULT 0,
    UploadedAt DATETIME NOT NULL DEFAULT GETDATE()
);

-- 4. Purchases Table (80% Seller / 20% Admin Split)
CREATE TABLE Purchases (
    OrderID INT IDENTITY(1,1) PRIMARY KEY,
    OrderNumber NVARCHAR(50) NOT NULL UNIQUE,
    BuyerID INT NOT NULL FOREIGN KEY REFERENCES Users(UserID),
    NoteID INT NOT NULL FOREIGN KEY REFERENCES Notes(NoteID),
    Amount DECIMAL(10,2) NOT NULL,
    CommissionAmount DECIMAL(10,2) NOT NULL, -- 20%
    SellerEarning DECIMAL(10,2) NOT NULL,     -- 80%
    PaymentMethod NVARCHAR(50) NOT NULL DEFAULT 'UPI',
    PaymentStatus NVARCHAR(20) NOT NULL DEFAULT 'Completed',
    PurchasedAt DATETIME NOT NULL DEFAULT GETDATE()
);

-- 5. ActivityLogs Table
CREATE TABLE ActivityLogs (
    LogID INT IDENTITY(1,1) PRIMARY KEY,
    ActionType NVARCHAR(50) NOT NULL,
    UserID INT NULL FOREIGN KEY REFERENCES Users(UserID),
    Details NVARCHAR(500) NOT NULL,
    Timestamp DATETIME NOT NULL DEFAULT GETDATE()
);
GO

-- Seed Initial Data

-- Seed Categories
INSERT INTO Categories (CategoryName, Code) VALUES
('Data Structures & Algorithms', 'DSA'),
('Database Management System', 'DBMS'),
('Computer Networks', 'CN'),
('Operating Systems', 'OS'),
('Object-Oriented Programming', 'OOP'),
('AI & Machine Learning', 'AI/ML'),
('Engineering Mathematics', 'Maths'),
('Software Engineering', 'SE');

-- Seed Users (Password hash for "admin123" and "student123" stored as SHA256 hex or plain for simple verification)
-- SHA256 for 'admin123': 240be518fabd2724ddb6f04eeb1da5967448d7e831c08c8fa822809f74c720a9
-- SHA256 for 'student123': 8c6976e5b5410415bde908bd4dee15dfb167a9c873fc4bb8a81f6f2ab448a918

INSERT INTO Users (FullName, Email, PasswordHash, UserRole, University, Course, CreatedAt) VALUES
('NoteVerse Admin', 'admin@noteverse.in', '240be518fabd2724ddb6f04eeb1da5967448d7e831c08c8fa822809f74c720a9', 'Admin', 'NoteVerse University', 'Administration', GETDATE()),
('Arjun Mehta', 'arjun@example.com', '8c6976e5b5410415bde908bd4dee15dfb167a9c873fc4bb8a81f6f2ab448a918', 'Student', 'Delhi University', 'B.Tech CSE', GETDATE()),
('Priya Sharma', 'priya@example.com', '8c6976e5b5410415bde908bd4dee15dfb167a9c873fc4bb8a81f6f2ab448a918', 'Student', 'Mumbai University', 'B.Tech CSE', GETDATE()),
('Rahul Singh', 'rahul@example.com', '8c6976e5b5410415bde908bd4dee15dfb167a9c873fc4bb8a81f6f2ab448a918', 'Student', 'VTU', 'B.Tech ECE', GETDATE()),
('Sneha Patel', 'sneha@example.com', '8c6976e5b5410415bde908bd4dee15dfb167a9c873fc4bb8a81f6f2ab448a918', 'Student', 'Anna University', 'B.Tech IT', GETDATE()),
('Preethi Subramanian', 'preethi@example.com', '8c6976e5b5410415bde908bd4dee15dfb167a9c873fc4bb8a81f6f2ab448a918', 'Student', 'IIT Madras', 'B.Tech AI', GETDATE());

-- Seed Approved & Pending Notes
INSERT INTO Notes (SellerID, Title, University, Course, Branch, Semester, Subject, Description, FilePath, SuggestedPrice, FinalPrice, Status, AdminComment, PageCount, Rating, TotalReviews, TotalSales, UploadedAt) VALUES
(2, 'Data Structures & Algorithms - Complete Notes', 'Delhi University', 'B.Tech', 'CSE', 3, 'DSA', 'Comprehensive notes covering all major topics of Data Structures and Algorithms for 3rd Sem. Includes solved examples, time complexities, and exam-pattern questions. Written in clear, concise language with diagrams. Perfect for university exams and placement preparation.', 'sample_dsa.pdf', 99.00, 99.00, 'Approved', 'Verified quality.', 84, 4.80, 142, 142, GETDATE()-10),

(3, 'Database Management System - Full Notes + Queries', 'Mumbai University', 'B.Tech', 'CSE', 4, 'DBMS', 'Complete DBMS handwritten notes including ER diagrams, SQL queries, Normalization, Relational Algebra, and Transaction Processing.', 'sample_dbms.pdf', 79.00, 79.00, 'Approved', 'Approved by admin.', 65, 4.70, 98, 58, GETDATE()-8),

(4, 'Computer Networks - OSI Model to TCP/IP', 'VTU', 'B.Tech', 'ECE', 5, 'CN', 'Detailed notes covering Network Architectures, OSI layers, IP Addressing, Routing Protocols, and TCP/UDP header analysis.', 'sample_cn.pdf', 89.00, 89.00, 'Approved', 'Verified syllabus match.', 78, 4.90, 211, 0, GETDATE()-6),

(5, 'Operating Systems - Processes, Scheduling & Memory', 'Anna University', 'B.Tech', 'IT', 4, 'OS', 'In-depth notes on CPU Scheduling algorithms, Process Synchronization, Deadlocks, Virtual Memory, and File Systems.', 'sample_os.pdf', 69.00, 69.00, 'Approved', 'Quality verified.', 60, 4.60, 73, 58, GETDATE()-5),

(3, 'Object-Oriented Programming with Java', 'Mumbai University', 'B.Tech', 'CSE', 2, 'OOP', 'Covers OOP concepts, Inheritance, Polymorphism, Abstraction, Exception Handling, Collections Framework and Multithreading with code snippets.', 'sample_oop.pdf', 59.00, 49.00, 'Approved', 'Adjusted price for wider access.', 52, 4.80, 327, 0, GETDATE()-4),

(6, 'Artificial Intelligence & Machine Learning - Concepts', 'IIT Madras', 'B.Tech', 'AI', 6, 'AI/ML', 'Supervised/Unsupervised Learning, Neural Networks, Decision Trees, SVM, and Python ML implementations for semester exams.', 'sample_aiml.pdf', 149.00, 149.00, 'Approved', 'High quality content.', 95, 4.90, 189, 0, GETDATE()-3),

(2, 'Engineering Mathematics - Calculus & Linear Algebra', 'Delhi University', 'B.Tech', 'CSE', 1, 'Maths', 'Matrix theory, Eigenvalues, Vector calculus, Differential equations, and Fourier series with step-by-step solved problems.', 'sample_maths.pdf', 59.00, 59.00, 'Approved', 'Clear solutions.', 72, 4.50, 56, 0, GETDATE()-2),

(3, 'Software Engineering - SDLC, UML & Agile', 'Mumbai University', 'B.Tech', 'CSE', 5, 'SE', 'Software lifecycle models, Requirement Engineering, Use Case diagrams, Class diagrams, Software Testing strategies and Agile methodologies.', 'sample_se.pdf', 79.00, 79.00, 'Approved', 'Good diagrams.', 55, 4.70, 104, 0, GETDATE()-1),

-- Pending Notes for Admin Review
(4, 'Digital Electronics - Logic Gates & Circuits', 'VTU', 'B.Tech', 'ECE', 3, 'DE', 'Combinational and sequential circuits, Flip-flops, Counters, K-Maps, and Boolean algebra simplifications.', 'sample_de.pdf', 69.00, 0.00, 'Pending', NULL, 55, 5.00, 0, 0, GETDATE()),

(5, 'Theory of Computation - Automata & Languages', 'Anna University', 'B.Tech', 'IT', 5, 'TOC', 'DFA, NFA, Context-Free Grammars, Pushdown Automata, Turing Machines, and Decidability proofs.', 'sample_toc.pdf', 99.00, 0.00, 'Pending', NULL, 78, 5.00, 0, 0, GETDATE()),

(2, 'Computer Graphics - Rasterization & OpenGL', 'Delhi University', 'B.Tech', 'CSE', 6, 'CG', 'Line drawing algorithms, 2D/3D transformations, Clipping algorithms, Illumination models, and OpenGL programming.', 'sample_cg.pdf', 89.00, 0.00, 'Pending', NULL, 63, 5.00, 0, 0, GETDATE());

-- Seed Initial Purchases (to populate My Purchases & Admin Published Notes)
INSERT INTO Purchases (OrderNumber, BuyerID, NoteID, Amount, CommissionAmount, SellerEarning, PaymentMethod, PaymentStatus, PurchasedAt) VALUES
('NV-2024-001', 6, 1, 99.00, 19.80, 79.20, 'UPI', 'Completed', GETDATE()-5),
('NV-2024-002', 2, 5, 49.00, 9.80, 39.20, 'Credit Card', 'Completed', GETDATE()-4),
('NV-2024-003', 5, 6, 149.00, 29.80, 119.20, 'UPI', 'Completed', GETDATE()-3),
('NV-2024-004', 3, 4, 69.00, 13.80, 55.20, 'Net Banking', 'Completed', GETDATE()-2);

-- Seed Activity Logs
INSERT INTO ActivityLogs (ActionType, UserID, Details, Timestamp) VALUES
('Note Approved', 1, 'Data Structures & Algorithms by Arjun Mehta – Price set ₹99', GETDATE()-5),
('Payment Received', 6, 'Purchased "Data Structures & Algorithms" – ₹99', GETDATE()-5),
('Note Submitted', 4, 'Submitted "Digital Electronics" for review', GETDATE()-4),
('Price Updated', 1, 'OOP with Java price changed from ₹59 to ₹49', GETDATE()-3),
('User Registered', 6, 'New student registered from IIT Madras – B.Tech AI', GETDATE()-2);
GO
