USE Project;
GO

INSERT INTO Project (ProjectName, StartDate, EndDate, Budget, Status)
VALUES 
    ('Website Redesign', '2024-01-01', '2024-06-30', 15000.00, 'In Progress'),
    ('Mobile App Development', '2024-02-15', '2024-07-15', 25000.00, 'Not Started'),
    ('Market Research', '2024-03-01', '2024-05-31', 10000.00, 'Completed'),
    ('Annual Report Preparation', '2024-04-01', '2024-12-31', 12000.00, 'In Progress');
GO

INSERT INTO Task (TaskName, Description, StartDate, DueDate, Priority, Status, ProjectID)
VALUES 
    ('Initial Design', 'Design phase for the new website', '2024-01-02', '2026-01-28', 'High', 'Pending', 1),
    ('UI Development', 'Development of user interface components', '2024-03-01', '2024-05-15', 'Medium', 'In Progress', 1),
    ('Quality Assurance', 'Testing and quality assurance', '2024-05-16', '2024-06-15', 'High', 'Pending', 1),
    ('API Development', 'Developing APIs for the mobile app', '2024-02-16', '2024-04-30', 'Medium', 'Completed', 2),
    ('Beta Testing', 'Conducting beta testing for the mobile app', '2024-05-01', '2024-06-30', 'High', 'In Progress', 2),
    ('Survey Analysis', 'Analyzing market research surveys', '2024-03-02', '2024-04-15', 'Low', 'Completed', 3),
    ('Report Drafting', 'Drafting the final report based on research', '2024-04-16', '2024-05-30', 'Medium', 'Pending', 3),
    ('Financial Statements', 'Preparing financial statements for the annual report', '2024-04-02', '2024-07-15', 'High', 'In Progress', 4),
    ('Final Review', 'Final review and submission of the annual report', '2024-07-16', '2024-12-15', 'High', 'Pending', 4),
    ('Client Feedback Incorporation', 'Incorporating feedback from the client into the project', '2024-02-01', '2024-03-15', 'Medium', 'In Progress', 1),
    ('Launch Preparation', 'Preparing for the official launch of the mobile app', '2024-06-01', '2024-07-01', 'High', 'Pending', 2);
GO

--UPDATE Project
--SET EndDate = '2025-06-30'
--WHERE ProjectID = 1

--UPDATE Project
--SET StartDate = '2025-01-01'
--WHERE ProjectID = 1

--UPDATE Task
--SET DueDate =  '2026-06-15'
--WHERE TaskName = 'Quality Assurance';

--UPDATE Task
--SET DueDate = '2026-01-28'
--WHERE ProjectID = 2


---------------------Retrieve all tasks ordered by their start date-------------
SELECT * FROM Task
ORDER BY StartDate;
GO

----------------------Retrieve the number of tasks for each project, ordered by the number of tasks in descending order---------------------
SELECT P.ProjectName, COUNT(T.ProjectID) AS NumberOfTasks
FROM Project P
INNER JOIN Task T ON P.ProjectID = T.ProjectID
GROUP BY P.ProjectName
ORDER BY NumberOfTasks DESC;
GO

------------------------Retrieve the total number of tasks and total budget for projects, ordered by total budget.-------------------------------
SELECT P.ProjectName, COUNT(T.ProjectID) AS NumberOfTasks, P.Budget
FROM Project P
INNER JOIN Task T ON P.ProjectID = T.ProjectID
GROUP BY  P.ProjectName, P.Budget
ORDER BY P.Budget;
GO

------------------------------Retrieve all projects with a status of 'In Progress' and a budget between $10,000 and $50,000.--------------------
SELECT * FROM Project
WHERE Status = 'In Progress' and Budget BETWEEN 10000 AND 50000;
GO

-------------------------------Retrieve all tasks with a start date in 2024 and a status of 'Completed'-----------------------------------
SELECT * FROM Task
WHERE YEAR(StartDate) = 2024 AND Status = 'Completed';
GO

SELECT * FROM Task
WHERE StartDate LIKE '2024%' AND Status = 'Completed'

--------------------------------Retrieve all tasks with a due date in the next month and a status of 'Pending'--------------------------------
SELECT * FROM Task
WHERE DueDate >= GETDATE() AND DueDate <= DATEADD(month, 1, GETDATE()) AND Status = 'Pending';
GO

----------------------------------Retrieve all tasks that belong to the 'Website Redesign' project and have a high priority------------------------
SELECT TaskName,Priority FROM Task
INNER JOIN Project ON Task.ProjectID = Project.ProjectID
WHERE ProjectName = 'Website Redesign' AND Priority = 'High';
GO

-----------------------------------Retrieve projects that have at least one task that is overdue (i.e., DueDate is in the past and Status is not 'Completed', -----------------
SELECT Project.ProjectName,Task.TaskName FROM Project
INNER JOIN Task ON Project.ProjectID = Task.ProjectID
WHERE DueDate IN (SELECT DueDate FROM Task WHERE GETDATE() > DueDate AND Status != 'Completed')
GO

-------------------------------Retrieve tasks that belong to the most recent project started (i.e., the project with the latest StartDate)-----------------------------------
SELECT * FROM Task
WHERE StartDate = (SELECT MAX(StartDate) FROM Project)
GO

------------------------------------Retrieve all projects that have both tasks with 'High' priority and tasks with 'Low' priority---------------------------------------
SELECT DISTINCT Project.ProjectName,Task.Priority FROM Project
INNER JOIN Task ON Project.ProjectID = Task.ProjectID
WHERE Priority IN (SELECT Priority FROM Task WHERE Priority IN ('High','Low'));
GO

------------------------ Retrieve all tasks where the task name starts with 'Design'.----------------------------------------
SELECT * FROM Task
WHERE TaskName LIKE 'Design%';
GO

---------------------------Retrieve tasks where the task name contains 'Review' but does not start with 'Pre':----------------------------
SELECT * FROM Task
WHERE TaskName LIKE '%Review%' and TaskName NOT LIKE 'Pre%' ;
GO

---------------------------Retrieve tasks where the task name contains any letter from 'A' to 'M' followed by exactly three characters.---------------------
SELECT * FROM Task
WHERE TaskName LIKE '[A-M]___';
GO

SELECT * FROM Project;
SELECT * FROM Task;