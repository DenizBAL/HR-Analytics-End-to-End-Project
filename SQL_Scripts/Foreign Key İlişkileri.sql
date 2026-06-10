-- FOREIGN KEY İlişkileri

ALTER TABLE PerformanceRating
ADD CONSTRAINT FK_Employee_Performance FOREIGN KEY (EmployeeID) REFERENCES Employee(EmployeeID)

ALTER TABLE Employee
ADD CONSTRAINT FK_Employee_Education FOREIGN KEY (Education) REFERENCES EducationLevel(EducationLevelID);

ALTER TABLE PerformanceRating
ADD CONSTRAINT FK_Performance_JobSatisFaction FOREIGN KEY (JobSatisfaction) REFERENCES SatisfiedLevel(SatisfactionID)

ALTER TABLE PerformanceRating
ADD CONSTRAINT FK_Performance_EnvironmentSatisfaction FOREIGN KEY (EnvironmentSatisfaction) REFERENCES RatingLevel(RatingID)

ALTER TABLE PerformanceRating
ADD CONSTRAINT FK_Performance_RelationshipSatisfaction FOREIGN KEY (RelationshipSatisfaction) REFERENCES RatingLevel(RatingID)

ALTER TABLE PerformanceRating
ADD CONSTRAINT FK_Performance_WorkLifeBalance FOREIGN KEY (WorkLifeBalance) REFERENCES RatingLevel(RatingID)


-- NULL DEĞERLER

DECLARE @TableName NVARCHAR(255) = 'Employee';
DECLARE @SQL NVARCHAR(MAX) = 'SELECT * FROM ' + @TableName + ' WHERE ';

SELECT @SQL = @SQL + COLUMN_NAME + ' IS NULL OR '
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = @TableName;

-- Sondaki fazla ' OR ' kısmını temizleyip sorguyu çalıştıralım
SET @SQL = LEFT(@SQL, LEN(@SQL) - 3);

EXEC sp_executesql @SQL;
----- Tablolarda null değerler bulunamamıştır.