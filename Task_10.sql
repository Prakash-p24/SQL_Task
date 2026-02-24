use Project1 ;
GO


SELECT * FROM Project
SELECT * FROM Task
SELECT * FROM Employee_Audit


INSERT INTO Project (ProjectName, StartDate, EndDate, Budget, Status)
VALUES 
    ('Website Redesign', '2024-01-01', '2024-06-30', 15000.00, 'In Progress'),
    ('Mobile App Development', '2024-02-15', '2024-07-15', 25000.00, 'Not Started');

INSERT INTO Task (TaskName, Description, StartDate, DueDate, Priority, Status, ProjectID)
VALUES 
    (' Design1', 'Design phase for the new website', '2024-01-02', '2024-02-28', 'High', 'Completed', 1),
    ('UI Development', 'Development of user interface components', '2024-03-01', '2024-05-15', 'Medium', 'In Progress', 1),
    ('Quality Assurance', 'Testing and quality assurance', '2024-05-16', '2024-06-15', 'High', 'Pending', 1),
    ('API Development', 'Developing APIs for the mobile app', '2024-02-16', '2024-04-30', 'Medium', 'Completed', 2);


DELETE FROM Task
WHERE TaskID=6

UPDATE Task
SET Status = 'pending'
WHERE ProjectID = 2


DROP TABLE Employee_Audit

CREATE TABLE Employee_Audit(
       TaskID int,
	   TaskName varchar(255),
	   ActionType varchar(255),
	   ActionDate Date,
	   OldValue varchar(255),
	   NewValue varchar(255)
	   );

CREATE TRIGGER trg_Audit_Employee
ON Task
AFTER INSERT, UPDATE, DELETE
AS
BEGIN
    SET NOCOUNT ON;

    -- Handle INSERT
    IF EXISTS (SELECT 1 FROM inserted) AND NOT EXISTS (SELECT 1 FROM deleted)
    BEGIN
        INSERT INTO Employee_Audit (TaskID, TaskName, ActionType, ActionDate)
        SELECT TaskID,TaskName, 'INSERT', GETDATE()
        FROM inserted;
    END

    -- Handle DELETE
    IF EXISTS (SELECT 1 FROM deleted) AND NOT EXISTS (SELECT 1 FROM inserted)
    BEGIN
        INSERT INTO Employee_Audit (TaskID, TaskName, ActionType, ActionDate)
        SELECT TaskID, TaskName, 'DELETE', GETDATE()
        FROM deleted;
    END

    -- Handle UPDATE
    IF EXISTS (SELECT 1 FROM inserted) AND EXISTS (SELECT 1 FROM deleted)
    BEGIN
        INSERT INTO Employee_Audit (TaskID, ActionType, ActionDate, OldValue, NewValue)
        SELECT i.TaskID, 'UPDATE', GETDATE(), d.Status, i.Status
        FROM inserted i
        INNER JOIN deleted d ON i.TaskID = d.TaskID;
    END
END;
GO
