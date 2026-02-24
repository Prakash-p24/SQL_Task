USE Project;
GO

SELECT * FROM Project;
GO

DROP TRIGGER IF EXISTS trg_UpdateProjectStatus;
GO


CREATE TRIGGER trg_UpdateProjectStatus
ON Project
AFTER UPDATE
AS
BEGIN
     IF TRIGGER_NESTLEVEL() > 1 RETURN;
     UPDATE p
     SET Status = CASE
                    WHEN i.EndDate IS NULL OR i.EndDate > GETDATE() THEN 'In Progress'
                    WHEN i.EndDate IS NOT NULL OR i.EndDate < GETDATE() THEN 'Completed'
                 END
    FROM Project p
    INNER JOIN inserted i ON p.ProjectID = i.ProjectID;        
END;
GO

UPDATE Project
SET EndDate = '2026-06-30'
WHERE ProjectID = 46;


UPDATE Project
SET EndDate = null
WHERE ProjectID = 11;

UPDATE Project
SET EndDate = '2025-01-06'
WHERE ProjectID = 38;

SELECT * FROM Project;
--------------------------------TaskAudit Table ------------------------------
DROP TABLE TaskAudit

CREATE TABLE TaskAudit(
    AuditID int IDENTITY(1,1),
	OldTaskName varchar(255),
	NewTaskName varchar(255),
	OldDescription varchar(255),
	NewDescription varchar(255),
	OldStartDate Date,
	NewStartDate Date,
	OldDueDate Date,
	NewDueDate Date,
	OldPriority varchar(255),
	NewPriority varchar(255),
	OldStatus varchar(255),
	NewStatus varchar(255),
	ProjectID int,
	NewProjectID int,
    UpdatedOn Datetime,
	ActionType varchar(255)
);
GO



DROP TRIGGER IF EXISTS trg_AuditTaskChanges;
GO

CREATE TRIGGER trg_AuditTaskChanges
ON Task
AFTER INSERT, UPDATE, DELETE
AS
BEGIN

    IF EXISTS (SELECT 1 FROM inserted) AND NOT EXISTS (SELECT 1 FROM deleted)
    BEGIN
			INSERT INTO TaskAudit (NewTaskName, NewDescription,  NewStartDate, NewDueDate,  NewPriority, NewStatus, NewProjectID,  UpdatedOn, ActionType)
			SELECT i.TaskName, i.Description, i.StartDate, i.DueDate, i.Priority, i.Status, i.ProjectID,  GETDATE(),'INSERTED'
			FROM inserted i;
    END

	IF EXISTS (SELECT 1 FROM deleted) AND NOT EXISTS (SELECT 1 FROM inserted)
    BEGIN
			INSERT INTO TaskAudit (OldTaskName, OldDescription, OldStartDate,  OldDueDate,  OldPriority,  OldStatus,  ProjectID,  UpdatedOn, ActionType)
			SELECT d.TaskName, d.Description, d.StartDate, d.DueDate, d.Priority,  d.Status, d.ProjectID, GETDATE(),'DELETED'
			FROM deleted d;
    END

	IF EXISTS (SELECT 1 FROM inserted) AND EXISTS (SELECT 1 FROM deleted)
	BEGIN
			 INSERT INTO TaskAudit(OldTaskName, NewTaskName, OldDescription,NewDescription, OldStartDate, NewStartDate, OldDueDate, NewDueDate, OldPriority, NewPriority, OldStatus, NewStatus, ProjectID, NewProjectID, UpdatedOn, ActionType)
			 SELECT d.TaskName, i.TaskName, d.Description, i.Description, d.StartDate, i.StartDate, d.DueDate, i.DueDate, d.Priority, i.Priority, d.Status, i.Status ,d.ProjectID, i.ProjectID, GETDATE(),'UPDATED'
			 FROM deleted d
			 INNER JOIN inserted i on d.TaskID = i.TaskID
	END

END
GO

SELECT * FROM Task
SELECT * FROM TaskAudit

UPDATE Task
SET Status = 'Completed'
WHERE TaskID = 1

INSERT INTO Task (TaskName, Description, StartDate, DueDate, Priority, Status, ProjectID)
VALUES ('pk', 'Preparing for the official launch of the mobile app', '2024-06-01', '2024-07-01', 'High', 'Pending', 2);

DELETE FROM Task
WHERE TaskID = 440



