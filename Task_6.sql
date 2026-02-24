USE Project;
GO

-----------------------------------Insert
CREATE PROCEDURE TaskOne
(
    @TaskName varchar(255), 
    @Description varchar(255), 
    @StartDate Date, 
    @DueDate Date, 
    @Priority varchar(255), 
    @Status varchar(255),
	@ProjectID int
)
AS 
BEGIN
    INSERT INTO Task(TaskName, Description, StartDate, DueDate, Priority, Status, ProjectID)
    VALUES (@TaskName, @Description, @StartDate, @DueDate, @Priority, @Status, @ProjectID)
END;
 
EXEC TaskOne 'Task 1', 'churchstreet', '2024-01-02', '2024-02-28','High','Completed', 1;

SELECT * FROM Task;
GO

DROP PROCEDURE IF EXISTS TaskOne;
GO

------------------------------------------------------------------Update

CREATE PROCEDURE UpdateTask (
@Status varchar(255),
@ProjectID int
)
AS
BEGIN
UPDATE Task
SET Status = @Status
WHERE ProjectID = @ProjectID;
END;
GO

EXEC UpdateTask 'Pending',1;

SELECT * FROM Task;
GO

DROP PROCEDURE IF EXISTS UpdateTask;
GO
--------------------------------------------- Delete

CREATE PROCEDURE DeleteTask (
@TaskName varchar(255)
)
AS
BEGIN
DELETE FROM Task
WHERE TaskName = @TaskName;
END;
GO

EXEC DeleteTask 'Task 1'

SELECT * FROM Task;
GO

DROP PROCEDURE IF EXISTS DeleteTask;
GO
-------------------------------------------------Select 

CREATE FUNCTION dbo.GetTask (@ProjectID INT)
RETURNS TABLE
AS
RETURN 
(

    SELECT * FROM Task
    WHERE ProjectID = @ProjectID
);
GO

SELECT * FROM dbo.GetTask(3);
GO

DROP FUNCTION IF EXISTS dbo.GetTask;
GO



