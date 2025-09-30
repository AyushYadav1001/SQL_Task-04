CREATE TABLE Departments (
    DeptID INT PRIMARY KEY,
    DeptName VARCHAR(50)
);

SELECT * FROM Departments;

INSERT INTO Departments (DeptID, DeptName)
VALUES
(1, 'Human Resources'),
(2, 'Finance'),
(3, 'Marketing'),
(4, 'Sales'),
(5, 'Research and Development'),
(6, 'Information Technology'),
(7, 'Customer Support'),
(8, 'Logistics'),
(9, 'Legal'),
(10, 'Administration');

SELECT * FROM Departments;


CREATE TABLE Employees (
    EmpID INT PRIMARY KEY,
    EmpName VARCHAR(50),
    Salary DECIMAL(10,2),
    DeptID INT,
    FOREIGN KEY (DeptID) REFERENCES Departments(DeptID)
);

SELECT * FROM Employees;

INSERT INTO Employees (EmpID, EmpName, Salary, DeptID) 
VALUES
(1, 'Amit Sharma', 55000.00, 1),  
(2, 'Priya Verma', 65000.00, 2),
(3, 'Rahul Singh', 60000.00, 3),
(4, 'Neha Patel', 72000.00, 4),  
(5, 'Vikram Rao', 80000.00, 5),
(6, 'Sneha Iyer', 70000.00, 6),
(7, 'Rohan Das', 50000.00, 7),
(8, 'Kavita Joshi', 58000.00, 8),
(9, 'Anil Mehta', 90000.00, 9),
(10, 'Meera Nair', 62000.00, 10);

SELECT * FROM Employees;

SELECT EmpName, Salary, DeptName
FROM Employees
LEFT JOIN Departments ON Employees.DeptID = Departments.DeptID;