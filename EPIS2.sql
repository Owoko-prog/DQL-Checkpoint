--create database EPIS2
--CREATE TABLE Department (
--	Num_S INT IDENTITY(1,1) PRIMARY KEY,
--	DeptLabel VARCHAR(255) NOT NULL ,
--	Manager_Name VARCHAR(255) ,
--);
--CREATE TABLE Employees (
--	Num_E INT IDENTITY(101,1) PRIMARY KEY ,
--	EmployeeName VARCHAR(255) ,
--	Position  VARCHAR(255) ,
--	Salary DECIMAL(10,2) ,
--	Num_S INT 
--	FOREIGN KEY (Num_S) REFERENCES Department (Num_S) 
--);
--CREATE TABLE Project (
--	Num_P INT IDENTITY(201,1) PRIMARY KEY ,
--	Title VARCHAR(255) ,
--	StartDate DATE ,
--	EndDate DATE ,
--	Num_S INT 
--	FOREIGN KEY (Num_S) REFERENCES Department (Num_S) 
--);
--CREATE TABLE Employee_Project (
--	Num_E INT 
--	FOREIGN KEY(Num_E) REFERENCES Employees (Num_E) ,
--	Num_P INT 
--	FOREIGN KEY(Num_P) REFERENCES Project (Num_P) ,
--	ProjectRole VARCHAR(255),
--);
--INSERT INTO Department(DeptLabel, Manager_Name)
--VALUES ('IT', 'Alice Johnson');
--INSERT INTO Department(DeptLabel, Manager_Name)
--VALUES ('HR', 'Bob Smith');
--INSERT INTO Department(DeptLabel, Manager_Name)
--VALUES ('Marketing', 'Clara Bennett');
--SELECT * FROM Department;

--INSERT INTO Employees(EmployeeName, Position, Salary, Num_S)
--VALUES('John Doe', 'Developer', 60000.00, 1);
--INSERT INTO Employees(EmployeeName, Position, Salary, Num_S)
--VALUES('Jane Smith', 'Analyst', 55000.00, 2); 
--INSERT INTO Employees(EmployeeName, Position, Salary, Num_S)
--VALUES('Mike Brown', 'Designer',  50000.00, 3); 
--INSERT INTO Employees(EmployeeName, Position, Salary, Num_S)
--VALUES('Sarah Johnson', 'Data Scientist',  70000.00, 1); 
--INSERT INTO Employees(EmployeeName, Position, Salary, Num_S)
--VALUES('Emma Wilson', 'HR Specialist', 52000.00, 2); 
--SELECT * FROM Employees;

--INSERT INTO Project(Title, startDate, EndDate, Num_S)
--VALUES('Website Redesign', '2024-01-15', '2024-06-30', 1);
--INSERT INTO Project(Title, startDate, EndDate, Num_S)
--VALUES('Employee Onboarding', '2024-03-01', '2024-09-01', 2);
--INSERT INTO Project(Title, startDate, EndDate, Num_S)
--VALUES('Market Research', '2024-02-01', '2024-07-31', 3);
--INSERT INTO Project(Title, startDate, EndDate, Num_S)
--VALUES('IT Infrastructure Setup', '2024-04-01', '2024-12-31', 1);
--SELECT * FROM Project;

--INSERT INTO Employee_Project(Num_E, Num_P, ProjectRole)
--VALUES(101, 201, 'Frontend Developer');
--INSERT INTO Employee_Project(Num_E, Num_P, ProjectRole)
--VALUES(104, 201, 'Backend Developer');
--INSERT INTO Employee_Project(Num_E, Num_P, ProjectRole)
--VALUES(102, 202, 'Trainer');
--INSERT INTO Employee_Project(Num_E, Num_P, ProjectRole)
--VALUES(105, 202, 'Coordinator');
--INSERT INTO Employee_Project(Num_E, Num_P, ProjectRole)
--VALUES(103, 203, 'Research Lead');
--INSERT INTO Employee_Project(Num_E, Num_P, ProjectRole)
--VALUES(101, 204, 'Network Specialist');
--SELECT * FROM Employee_Project;


--UPDATE Employee_Project
--SET ProjectRole = 'Full Stack Developer'
--WHERE Num_E = 101;
--SELECT * FROM Employee_Project;

--DELETE FROM Employee_Project
--WHERE Num_E = 103;

--DELETE FROM Employees
--WHERE Num_E = 103;
--SELECT * FROM Employee_Project;
--SELECT * FROM Employees;

--SELECT 
--    e.EmployeeName,
--    COUNT(ep.Num_P) AS TotalProjects
--FROM Employees e
--JOIN Employee_Project ep ON e.Num_E = ep.Num_E
--GROUP BY e.EmployeeName
--HAVING COUNT(ep.Num_P) > 1;

--SELECT 
--    d.DeptLabel,
--    d.Manager_Name,
--    p.Title AS ProjectTitle
--FROM Department d
--JOIN Project p ON d.Num_S = p.Num_S;

--SELECT 
--    e.EmployeeName,
--    ep.ProjectRole
--FROM Employees e
--JOIN Employee_Project ep ON e.Num_E = ep.Num_E
--JOIN Project p ON ep.Num_P = p.Num_P
--WHERE p.Title = 'Website Redesign';

--SELECT TOP 1
--    d.DeptLabel,
--    d.Manager_Name,
--    COUNT(e.Num_E) AS TotalEmployees
--FROM Department d
--JOIN Employees e ON d.Num_S = e.Num_S
--GROUP BY d.DeptLabel, d.Manager_Name
--ORDER BY COUNT(e.Num_E) DESC;

--SELECT 
--    e.EmployeeName,
--    e.Position,
--    d.DeptLabel
--FROM Employees e
--JOIN Department d ON e.Num_S = d.Num_S
--WHERE e.Salary > 60000;

--SELECT 
--    p.Title AS ProjectTitle,
--    COUNT(ep.Num_E) AS TotalEmployees
--FROM Project p
--LEFT JOIN Employee_Project ep ON p.Num_P = ep.Num_P
--GROUP BY p.Title;

--SELECT 
--    e.EmployeeName,
--    p.Title AS ProjectTitle,
--    ep.ProjectRole
--FROM Employees e
--JOIN Employee_Project ep ON e.Num_E = ep.Num_E
--JOIN Project p ON ep.Num_P = p.Num_P
--ORDER BY e.EmployeeName;

--SELECT 
--    d.DeptLabel,
--    d.Manager_Name,
--    SUM(e.Salary) AS TotalSalaryExpenditure
--FROM Department d
--JOIN Employees e ON d.Num_S = e.Num_S
--GROUP BY d.DeptLabel, d.Manager_Name;

















