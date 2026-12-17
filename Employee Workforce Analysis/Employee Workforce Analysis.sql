
-- EMPLOYEE WORKFORCE ANALYSIS
-- Reporting date: 16 December 2026

CREATE TABLE Employees (
    EmployeeID INTEGER PRIMARY KEY,
    FirstName TEXT NOT NULL,
    LastName TEXT NOT NULL,
    Department TEXT NOT NULL,
    JobTitle TEXT NOT NULL,
    Gender TEXT NOT NULL,
    Age INTEGER NOT NULL,
    Salary REAL NOT NULL,
    DateJoined TEXT NOT NULL
);

INSERT INTO Employees
(EmployeeID, FirstName, LastName, Department, JobTitle, Gender, Age, Salary, DateJoined)
VALUES
(1, 'John', 'Smith', 'Finance', 'Accountant', 'Male', 32, 18500, '2021-03-15'),
(2, 'Alice', 'Johnson', 'Marketing', 'Marketing Officer', 'Female', 28, 16500, '2022-06-10'),
(3, 'Peter', 'Brown', 'IT', 'Data Analyst', 'Male', 30, 22000, '2020-01-20'),
(4, 'Sarah', 'Williams', 'HR', 'HR Officer', 'Female', 35, 19000, '2019-08-12'),
(5, 'David', 'Miller', 'Sales', 'Sales Representative', 'Male', 26, 14500, '2023-02-01'),
(6, 'Emma', 'Davis', 'Finance', 'Financial Analyst', 'Female', 31, 21000, '2021-11-05'),
(7, 'Michael', 'Wilson', 'IT', 'IT Support Technician', 'Male', 27, 16000, '2022-04-18'),
(8, 'Olivia', 'Taylor', 'HR', 'Recruitment Officer', 'Female', 29, 17500, '2023-01-09'),
(9, 'James', 'Anderson', 'Sales', 'Sales Manager', 'Male', 39, 28000, '2018-05-22'),
(10, 'Sophia', 'Martin', 'Marketing', 'Marketing Manager', 'Female', 36, 26000, '2019-07-14');

CREATE VIEW Workforce_Overview AS
SELECT
    COUNT(*) AS Total_Employees,
    SUM(Salary) AS Total_Salary_Expenditure,
    ROUND(AVG(Salary), 2) AS Average_Salary,
    MIN(Salary) AS Lowest_Salary,
    MAX(Salary) AS Highest_Salary,
    ROUND(AVG(Age), 1) AS Average_Age
FROM Employees;

CREATE VIEW Department_Salary_Analysis AS
SELECT
    Department,
    COUNT(*) AS Employee_Count,
    SUM(Salary) AS Total_Salary,
    ROUND(AVG(Salary), 2) AS Average_Salary
FROM Employees
GROUP BY Department;

CREATE VIEW Gender_Distribution_Analysis AS
SELECT
    Gender,
    COUNT(*) AS Employee_Count,
    ROUND(
        COUNT(*) * 100.0 / (SELECT COUNT(*) FROM Employees), 1
    ) AS Percentage
FROM Employees
GROUP BY Gender;

CREATE VIEW Employee_Salary_Ranking AS
SELECT
    EmployeeID,
    FirstName,
    LastName,
    Department,
    JobTitle,
    Salary,
    RANK() OVER (ORDER BY Salary DESC) AS Salary_Rank
FROM Employees;

CREATE VIEW Employee_Tenure_Analysis AS
SELECT
    EmployeeID,
    FirstName,
    LastName,
    Department,
    DateJoined,
    ROUND(
        (julianday('2026-12-16') - julianday(DateJoined)) / 365.25,
        1
    ) AS Years_Of_Service
FROM Employees;
