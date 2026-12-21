
USE StudentDepressionDB;
GO

SELECT COUNT(*) AS TotalRecords
FROM dbo.Student_Depression_Dataset;

SELECT TOP 10 *
FROM dbo.Student_Depression_Dataset;

SELECT
    Depression,
    COUNT(*) AS TotalStudents
FROM dbo.Student_Depression_Dataset
GROUP BY Depression;

