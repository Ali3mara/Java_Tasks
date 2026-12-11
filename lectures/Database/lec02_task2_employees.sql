-- =====================================================
-- Lecture 2 - Task 2: Employees
-- Schema: lec2 (Oracle 21c XE, XEPDB1)
-- =====================================================


-- Step 1: create the Employees table
CREATE TABLE Employees (
EmployeeID NUMBER PRIMARY KEY, -- so that id doesn't get repeated, and can't left empty
FirstName VARCHAR2(20), -- made it to fit 20 chars to fit any name
LastName VARCHAR2(20), -- made it to fit 20 chars to fit any name
Department VARCHAR2(30), -- made it to fit 30 chars to fit any dep, even if it was written in its long form
Salary NUMBER(6) -- made it to fit 6 digits, so it can fit up to 999999
);


-- Step 2: insert the 5 employees (101 - 105)
INSERT ALL
    INTO Employees (EmployeeID, FirstName, LastName, Department, Salary)
    VALUES (101, 'John1', 'Doe1', 'HR', 20000)

    INTO Employees (EmployeeID, FirstName, LastName, Department, Salary)
    VALUES (102, 'John2', 'Doe2', 'IT', 50000)

    INTO Employees (EmployeeID, FirstName, LastName, Department, Salary)
    VALUES (103, 'John3', 'Doe3', 'CS', 40000)

    INTO Employees (EmployeeID, FirstName, LastName, Department, Salary)
    VALUES (104, 'John4', 'Doe4', 'IT', 10000)

    INTO Employees (EmployeeID, FirstName, LastName, Department, Salary)
    VALUES (105, 'John5', 'Doe5', 'ZX', 30000)

SELECT * FROM DUAL;

-- check: all 5 rows are there
SELECT * FROM Employees;


-- Step 3: update employee 101's salary to 600000
UPDATE Employees SET Salary = 600000 WHERE EmployeeID = 101;

-- check: 101 now has 600000
SELECT * FROM Employees;


-- Step 4: delete the record of employee 101
-- (the task says "Department = 101", but 101 is an EmployeeID)
DELETE FROM Employees WHERE EmployeeID = 101;

-- check: no rows back = 101 is gone
SELECT * FROM Employees WHERE EmployeeID = 101;


-- Step 5: show the employees in the IT department
SELECT * FROM Employees WHERE Department = 'IT';


-- Step 6: concatenate FirstName and LastName in one column
SELECT FirstName || ' ' || LastName AS "Full Name" FROM Employees;
