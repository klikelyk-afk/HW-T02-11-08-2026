USE master;
GO

DROP DATABASE IF EXISTS Academy;
GO

CREATE DATABASE Academy;
GO

USE Academy;
GO

CREATE TABLE Groups (
    Id INT PRIMARY KEY IDENTITY(1,1) NOT NULL,
    Name NVARCHAR(10) NOT NULL UNIQUE CHECK (Name <> ''),
    Rating INT NOT NULL CHECK (Rating BETWEEN 0 AND 5),
    Year INT NOT NULL CHECK (Year BETWEEN 1 AND 5)
);
GO

CREATE TABLE Departments (
    Id INT PRIMARY KEY IDENTITY(1,1) NOT NULL,
    Financing MONEY NOT NULL DEFAULT 0 CHECK (Financing >= 0),
    Name NVARCHAR(100) NOT NULL UNIQUE CHECK (Name <> '')
);
GO

CREATE TABLE Faculties (
    Id INT PRIMARY KEY IDENTITY(1,1) NOT NULL,
    Name NVARCHAR(100) NOT NULL UNIQUE CHECK (Name <> '')
);
GO

CREATE TABLE Teachers (
    Id INT PRIMARY KEY IDENTITY(1,1) NOT NULL,
    EmploymentDate DATE NOT NULL CHECK (EmploymentDate >= '1990-01-01'),
    Name NVARCHAR(MAX) NOT NULL CHECK (Name <> ''),
    Premium MONEY NOT NULL DEFAULT 0 CHECK (Premium >= 0),
    Salary MONEY NOT NULL CHECK (Salary > 0),
    Surname NVARCHAR(MAX) NOT NULL CHECK (Surname <> '')
);
GO

INSERT INTO Groups (Name, Rating, Year) VALUES 
(N'P11', 5, 2),
(N'F22', 4, 1);

INSERT INTO Departments (Financing, Name) VALUES 
(150000, N'Програмування'),
(80000, N'Дизайн');

INSERT INTO Faculties (Name) VALUES 
(N'Комп''ютерні науки'),
(N'Графічний дизайн');

INSERT INTO Teachers (EmploymentDate, Name, Premium, Salary, Surname) VALUES 
('1995-03-15', N'Олександр', 1200, 25000, N'Шевченко'),
('2005-09-01', N'Олена', 800, 20000, N'Коваленко');
GO

SELECT * FROM Groups;
SELECT * FROM Departments;
SELECT * FROM Faculties;
SELECT * FROM Teachers;