USE Project ;
Go

SELECT * FROM Project
SELECT * FROM Task

----------------------------------------------------------------------------------------------------------------------

BEGIN
	BEGIN TRY
		BEGIN TRANSACTION Trans_One

		        DECLARE @ReferToID INT

				INSERT INTO Project (ProjectName, StartDate, EndDate, Budget, Status)
				VALUES 
					('Machine Learning237', '2024-01-01', '2024-06-30', 15000.00, 'In Progress');

                SELECT @ReferToID = SCOPE_IDENTITY() ;

				INSERT INTO Task (TaskName, Description, StartDate, DueDate, Priority, Status, ProjectID)
				VALUES 
					(' LLM1', 'Design phase for the new website', '2024-01-02', '2023-02-28', 'High', 'Completed', @ReferToID),
					(' DS1', 'Design phase for the new website', '2024-01-02', '2024-02-28', 'High', 'Completed', @ReferToID),
					( 'AI1' , 'Design phase for the new website', '2024-01-02', '2024-02-28', 'High', 'Completed', @ReferToID);
		COMMIT TRANSACTION Trans_One
	END TRY
	BEGIN CATCH
		 ROLLBACK TRANSACTION Trans_One
		 PRINT  'ERROR MESSAGE :' + ERROR_MESSAGE();
	END CATCH
END
-------------------------------------------------------------------------------------------------------------------------
BEGIN
	BEGIN TRY
		BEGIN TRANSACTION Trans_Two
				UPDATE Project
				SET Budget = 30000
				WHERE ProjectID = 1

				UPDATE Task
				SET Priority = 'Loww'
				WHERE ProjectID = 1
		COMMIT TRANSACTION Trans_Two
	END TRY
	BEGIN CATCH
		ROLLBACK TRANSACTION Trans_Two
		PRINT 'ERROR MESSAGE :' +  ERROR_MESSAGE();
	END CATCH
END

----------------------------------------------------------------------------------------------------------------------------------
CREATE PROCEDURE Insert_data(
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

    BEGIN TRY

	   BEGIN TRANSACTION Trans_Three

	       INSERT INTO Task(TaskName, Description, StartDate, DueDate, Priority, Status, ProjectID)
           VALUES (@TaskName, @Description, @StartDate, @DueDate, @Priority, @Status, @ProjectID);

	  COMMIT TRANSACTION Trans_Three

    END TRY

	BEGIN CATCH
	 
	    ROLLBACK TRANSACTION Trans_Three
		PRINT 'ERROR MESSAGE :' +  ERROR_MESSAGE();
         
	END CATCH

END;


EXEC Insert_data @TaskName = 'Task', @Description = 'churchstreet',@StartDate =  '2024-01-02', @DueDate = '2023-01-28', @Priority = 'Low', @Status = 'Completed', @ProjectID = 1;
SELECT * FROM Task
------------------------------------------------------------------------------------------------------------------------------------------
DROP PROCEDURE Insert_data

DROP PROCEDURE Update_data

CREATE PROCEDURE Update_data(
    @TaskID INT,
    @TaskName VARCHAR(255) = NULL,
    @Status VARCHAR(255) = NULL,
    @Description VARCHAR(255) = NULL,
    @StartDate DATE = NULL,
    @DueDate DATE = NULL,
    @Priority VARCHAR(255) = NULL,
    @ProjectID INT = NULL


)
AS 
BEGIN
    SET NOCOUNT ON;

    BEGIN TRY
        BEGIN TRANSACTION;

        UPDATE Task
        SET 
            TaskName   = ISNULL(@TaskName, TaskName),
            Status     = ISNULL(@Status, Status),		       
            Description = ISNULL(@Description, Description),
            StartDate  = ISNULL(@StartDate, StartDate),
            DueDate    = ISNULL(@DueDate, DueDate),
            Priority   = ISNULL(@Priority, Priority),
            ProjectID  = ISNULL(@ProjectID, ProjectID)
        WHERE TaskID = @TaskID;

        COMMIT TRANSACTION;
    END TRY
    BEGIN CATCH
       
            ROLLBACK TRANSACTION;


        PRINT 'ERROR MESSAGE: ' + ERROR_MESSAGE();

    END CATCH
END


EXEC Update_data @TaskID = 110, @DueDate = '2024-04-23';
SELECT * FROM Task

-------------------------------------------------------------------------------------------------------------------

DROP PROCEDURE Delete_data

CREATE PROCEDURE Delete_data(
    @TaskID int
   
)
AS 
BEGIN

     BEGIN TRY
	    
        IF NOT EXISTS (SELECT 1 FROM Task WHERE TaskID = @TaskID)
        BEGIN
            RAISERROR ('Please Enter the Valid Task ID', 16, 1);
            RETURN;
        END

		ELSE
			BEGIN TRANSACTION Trans_Five;

				DELETE FROM Task
				WHERE TaskID = @TaskID;

			COMMIT TRANSACTION Trans_Five;
       
    END TRY
  

	BEGIN CATCH
	 
		ROLLBACK TRANSACTION Trans_Five
		PRINT  ERROR_MESSAGE();
	

	END CATCH

END

EXEC Delete_data 111;
SELECT * FROM Task
--------------------------------------------------------------------------------------------------------------------

CREATE PROCEDURE Select_data
AS
BEGIN

	    SELECT * FROM Task

END

EXEC Select_data


--BEGIN TRY
--    SELECT 1 / 0;
--END TRY
--BEGIN CATCH
--    PRINT 'Error Message: ' + ERROR_MESSAGE();
--    THROW;
--END CATCH

--delete from task
--where TaskID = 1000