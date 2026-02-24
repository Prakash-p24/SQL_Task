USE Project
GO;

DROP VIEW vw_ActiveProjects

-----------------------------------------Create a view named vw_ActiveProjects that lists all projects that are currently active (i.e., EndDate is NULL).---------------------
CREATE VIEW vw_ActiveProjects AS
SELECT * FROM Project
Where EndDate is NULL OR EndDate > GETDATE()

SELECT * FROM vw_ActiveProjects


---------------------------------------------Create a view named vw_HighPriorityTasks that lists all tasks with Priority set to 'High'.---------------------------------------------
CREATE VIEW vw_HighPriorityTasks AS
SELECT * FROM Task
WHERE Priority = 'High'

SELECT * FROM vw_HighPriorityTasks

------------------------------------------Create a cursor that iterates over all active projects and prints the project names.-------------------------------------

DECLARE 
    @ProjectName VARCHAR(MAX); 
    

DECLARE cursor_product CURSOR
FOR SELECT  ProjectName FROM Project
WHERE EndDate IS NULL OR EndDate > GETDATE()


OPEN cursor_product;

FETCH NEXT FROM cursor_product INTO 
    @ProjectName;

WHILE @@FETCH_STATUS = 0
    BEGIN
        PRINT 'ProjectName: ' + @ProjectName;
        FETCH NEXT FROM cursor_product INTO 
            @ProjectName;
    END;

CLOSE cursor_product;

DEALLOCATE cursor_product;

---------------------------------------Create a cursor that iterates over all tasks, and if the current date is past the DueDate, update the Status to 'Overdue'.---------------------------------------
DECLARE 
	@TaskName varchar(MAX),
	@Description varchar(MAX),
	@StartDate Date,
	@DueDate Date,
	@Priority varchar(MAX),
	@Status varchar(MAX),
	@ProjectID int;
    
DECLARE cursor_task CURSOR
FOR SELECT TaskName, Description, StartDate, DueDate, Priority, Status, ProjectID  FROM Task

OPEN cursor_task;

FETCH NEXT FROM cursor_task INTO 
    @TaskName,
	@Description,
	@StartDate,
	@DueDate,
	@Priority,
	@Status,
	@ProjectID;

WHILE @@FETCH_STATUS = 0
    BEGIN
        UPDATE Task
		SET Status = 'Overdue'
		WHERE DueDate < GETDATE() AND DATEDIFF(DAY, DueDate, GETDATE()) > 0;
        FETCH NEXT FROM cursor_task INTO 
            @TaskName,
	        @Description,
	        @StartDate,
	        @DueDate,
	        @Priority,
	        @Status,
	        @ProjectID;
    END;
	   
	      

CLOSE cursor_task;

DEALLOCATE cursor_task;

SELECT * FROM Task


UPDATE Task
SET Status ='Completed'
WHERE ProjectID in (1,2,3)
