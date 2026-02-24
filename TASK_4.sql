USE Project
GO

----------------------------Retrieve tasks along with their project details-----------------
SELECT  * FROM Task
INNER JOIN Project ON Task.ProjectID = Project.ProjectID
ORDER BY Task.TaskID;
GO

----------------------------Retrieve all projects and any associated tasks, including projects with no tasks--------
SELECT  * FROM Project
LEFT JOIN Task ON Task.ProjectID = Project.ProjectID
ORDER BY Project.ProjectID;
GO

--------------Retrieve all tasks and any associated projects, including tasks with no associated project---
SELECT  * FROM Project
RIGHT JOIN Task ON Task.ProjectID = Project.ProjectID
ORDER BY Task.TaskID;
GO


--------------Add New Column as ParentProjectId as nullable in project Table, Enter valid Record for ParentProjectID----------------------------

ALTER TABLE Project
ADD ParentProjectId int 
GO


UPDATE Project
SET ParentProjectId = 1
WHERE ProjectName = 'Website Redesign'

UPDATE Project
SET ParentProjectId = 4
WHERE ProjectName = 'Market Research'


SELECT  b.ProjectID ,b.ProjectName,b.Status, b.Budget, b.ParentProjectId , b.ProjectName as ParentProjectName FROM Project AS a
JOIN Project AS b                            
 ON a.ProjectID = b.ParentProjectId

----------------------------Returns the current date and time (there are two function verify those).----------------

SELECT CAST(GETDATE() AS DATE);

SELECT CONVERT(TIME, GETDATE());

----------------------------------Extracts a specific part of a date of Any record in Project Start and End Date.
SELECT DATEPART(yy, StartDate) AS DatePartInt FROM Project;
SELECT DATEPART(yy, EndDate) AS DatePartInt FROM Project;

SELECT DATENAME(MONTH, StartDate) AS DatePartInt FROM Project;
SELECT DATEPART(month, EndDate) AS DatePartInt FROM Project;

SELECT DATENAME(WEEKDAY, StartDate) AS DatePartInt FROM Project;
SELECT DATEPART(d, EndDate) AS DatePartInt FROM Project;


-------------------------------------------------------Returns the difference between two dates of Any record in Project Start and End Date.
SELECT DATEDIFF(year, StartDate, EndDate) AS DateDiff FROM Project;

SELECT DATEDIFF(month,StartDate, EndDate) AS DateDiff FROM Project;

SELECT DATEDIFF(day, StartDate, EndDate) AS DateDiff FROM Project;

-------------------------------------------------- Formats a date to 'yyyy-MM-dd' of Any record in Project Start Date.

SELECT FORMAT(StartDate, 'yyyy-MM-dd') AS FormattedDate FROM Project;

---------------------------------------------------------------Retrieve Tasks for Each Project Using CROSS APPLY.
SELECT Task.TaskName, Project.ProjectName 
FROM Task
CROSS JOIN Project 



SELECT  * FROM Project