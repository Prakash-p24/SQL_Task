USE Project;
GO

DROP TABLE IF EXISTS #LocalTempTable;
---------------------------------Create a Local Temporary Table:
CREATE TABLE #LocalTempTable(
   ID int IDENTITY(1,1),
   Name nvarchar(100),
   StartDate Date,
   Priority nvarchar(20)
);
GO

--------------------------------Insert Sample Data:
INSERT INTO #LocalTempTable(Name, StartDate, Priority)
VALUES  ('Survey Analysis','2024-03-02',  'Low');
GO


SELECT * FROM #LocalTempTable;
GO
------------------------------------Query the Table:
                   

DROP TABLE IF EXISTS ##GlobalTempTable;
----------------------------------------------------------------------
CREATE TABLE ##GlobalTempTable(
   ID int IDENTITY(1,1),
   ProjectName varchar(100),
   Budget DECIMAL(18,2),
   Priority nvarchar(20)
);
GO

-----------------------------------------------------------------------
INSERT INTO ##GlobalTempTable(ProjectName, Budget, Priority)
VALUES ('UI Development',15000.00, 'Medium'),
('API Development',25000.00, 'Medium'),
('Report Drafting', 10000.00, 'Medium'),
('Client Feedback Incorporation',12000.00,'Medium');
GO

--------------------------------------------------------------------------
SELECT * FROM ##GlobalTempTable;
GO

---------------------------------------Declare a Table Variable

DECLARE @TableVariable TABLE( 
     TaskID int IDENTITY(1,1),
	 TaskName varchar(100),
	 DueDate Date,
	 Priority nvarchar(20)

);

------------------------------------------------
INSERT INTO @TableVariable
VALUES ('Initial Design','2024-02-28', 'High'),('Quality Assurance', '2024-06-15', 'High'),
     ('Beta Testing', '2024-06-30', 'High'),('Financial Statements',  '2024-07-15', 'High'),
    ('Final Review','2024-12-15', 'High'),('Launch Preparation','2024-07-01', 'High')
--------------------------------------------------------
SELECT * FROM @TableVariable;