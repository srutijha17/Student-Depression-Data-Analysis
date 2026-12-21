USE StudentDepressionDB; 
GO
-- 9. Depression by living style
SELECT
    Living_style,
    COUNT(*) AS TotalStudents,
    SUM(CASE WHEN Depression = 1 THEN 1 ELSE 0 END)
        AS StudentsWithDepression,
    CAST(
        100.0 * SUM(CASE WHEN Depression = 1 THEN 1 ELSE 0 END)
        / NULLIF(COUNT(*), 0)
        AS DECIMAL(5,2)
    ) AS DepressionRatePercent
FROM dbo.Student_Depression_Dataset
GROUP BY Living_style
ORDER BY DepressionRatePercent DESC;


-- 10. Depression by current semester
SELECT
    Current_semester,
    COUNT(*) AS TotalStudents,
    SUM(CASE WHEN Depression = 1 THEN 1 ELSE 0 END)
        AS StudentsWithDepression,
    CAST(
        100.0 * SUM(CASE WHEN Depression = 1 THEN 1 ELSE 0 END)
        / NULLIF(COUNT(*), 0)
        AS DECIMAL(5,2)
    ) AS DepressionRatePercent
FROM dbo.Student_Depression_Dataset
GROUP BY Current_semester
ORDER BY Current_semester;


-- 11. Depression by health condition
SELECT
    Health_condition,
    COUNT(*) AS TotalStudents,
    SUM(CASE WHEN Depression = 1 THEN 1 ELSE 0 END)
        AS StudentsWithDepression,
    CAST(
        100.0 * SUM(CASE WHEN Depression = 1 THEN 1 ELSE 0 END)
        / NULLIF(COUNT(*), 0)
        AS DECIMAL(5,2)
    ) AS DepressionRatePercent
FROM dbo.Student_Depression_Dataset
GROUP BY Health_condition
ORDER BY DepressionRatePercent DESC;
