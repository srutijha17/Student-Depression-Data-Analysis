
USE StudentDepressionDB;
GO

-- 18. Overall project summary
SELECT
    COUNT(*) AS TotalStudents,
    SUM(CASE WHEN Depression = 1 THEN 1 ELSE 0 END)
        AS StudentsWithDepression,
    SUM(CASE WHEN Depression = 0 THEN 1 ELSE 0 END)
        AS StudentsWithoutDepression,
    CAST(
        100.0 * SUM(CASE WHEN Depression = 1 THEN 1 ELSE 0 END)
        / NULLIF(COUNT(*), 0)
        AS DECIMAL(5,2)
    ) AS DepressionRatePercent,
    CAST(AVG(CAST(Age AS DECIMAL(10,2))) AS DECIMAL(5,2))
        AS AverageAge,
    CAST(AVG(CGPA) AS DECIMAL(5,2)) AS AverageCGPA
FROM dbo.Student_Depression_Dataset;
