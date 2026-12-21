USE StudentDepressionDB; 
GO
-- 6. Depression by family background
SELECT
    Family_background,
    COUNT(*) AS TotalStudents,
    SUM(CASE WHEN Depression = 1 THEN 1 ELSE 0 END)
        AS StudentsWithDepression,
    CAST(
        100.0 * SUM(CASE WHEN Depression = 1 THEN 1 ELSE 0 END)
        / NULLIF(COUNT(*), 0)
        AS DECIMAL(5,2)
    ) AS DepressionRatePercent
FROM dbo.Student_Depression_Dataset
GROUP BY Family_background
ORDER BY DepressionRatePercent DESC;


-- 7. Depression by relationship status
SELECT
    Relationship_status,
    COUNT(*) AS TotalStudents,
    SUM(CASE WHEN Depression = 1 THEN 1 ELSE 0 END)
        AS StudentsWithDepression,
    CAST(
        100.0 * SUM(CASE WHEN Depression = 1 THEN 1 ELSE 0 END)
        / NULLIF(COUNT(*), 0)
        AS DECIMAL(5,2)
    ) AS DepressionRatePercent
FROM dbo.Student_Depression_Dataset
GROUP BY Relationship_status
ORDER BY DepressionRatePercent DESC;


-- 8. Depression by marital status
SELECT
    Marital_status,
    COUNT(*) AS TotalStudents,
    SUM(CASE WHEN Depression = 1 THEN 1 ELSE 0 END)
        AS StudentsWithDepression,
    CAST(
        100.0 * SUM(CASE WHEN Depression = 1 THEN 1 ELSE 0 END)
        / NULLIF(COUNT(*), 0)
        AS DECIMAL(5,2)
    ) AS DepressionRatePercent
FROM dbo.Student_Depression_Dataset
GROUP BY Marital_status
ORDER BY DepressionRatePercent DESC;
