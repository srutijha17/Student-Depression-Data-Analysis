USE StudentDepressionDB; 
GO
-- 12. Depression by CGPA range
SELECT
    CASE
        WHEN CGPA < 6 THEN 'Below 6'
        WHEN CGPA < 7 THEN '6 to below 7'
        WHEN CGPA < 8 THEN '7 to below 8'
        WHEN CGPA < 9 THEN '8 to below 9'
        ELSE '9 and above'
    END AS CGPARange,
    COUNT(*) AS TotalStudents,
    SUM(CASE WHEN Depression = 1 THEN 1 ELSE 0 END)
        AS StudentsWithDepression,
    CAST(
        100.0 * SUM(CASE WHEN Depression = 1 THEN 1 ELSE 0 END)
        / NULLIF(COUNT(*), 0)
        AS DECIMAL(5,2)
    ) AS DepressionRatePercent
FROM dbo.Student_Depression_Dataset
GROUP BY
    CASE
        WHEN CGPA < 6 THEN 'Below 6'
        WHEN CGPA < 7 THEN '6 to below 7'
        WHEN CGPA < 8 THEN '7 to below 8'
        WHEN CGPA < 9 THEN '8 to below 9'
        ELSE '9 and above'
    END
ORDER BY CGPARange;


-- 13. Depression by friend circle size
SELECT
    friend_circle,
    COUNT(*) AS TotalStudents,
    SUM(CASE WHEN Depression = 1 THEN 1 ELSE 0 END)
        AS StudentsWithDepression,
    CAST(
        100.0 * SUM(CASE WHEN Depression = 1 THEN 1 ELSE 0 END)
        / NULLIF(COUNT(*), 0)
        AS DECIMAL(5,2)
    ) AS DepressionRatePercent
FROM dbo.Student_Depression_Dataset
GROUP BY friend_circle
ORDER BY friend_circle;


-- 14. Depression by study-related cost
SELECT
    CASE
        WHEN Cost_without_study < 5000 THEN 'Below 5000'
        WHEN Cost_without_study < 10000 THEN '5000-9999'
        WHEN Cost_without_study < 15000 THEN '10000-14999'
        ELSE '15000 and above'
    END AS CostRange,
    COUNT(*) AS TotalStudents,
    SUM(CASE WHEN Depression = 1 THEN 1 ELSE 0 END)
        AS StudentsWithDepression,
    CAST(
        100.0 * SUM(CASE WHEN Depression = 1 THEN 1 ELSE 0 END)
        / NULLIF(COUNT(*), 0)
        AS DECIMAL(5,2)
    ) AS DepressionRatePercent
FROM dbo.Student_Depression_Dataset
GROUP BY
    CASE
        WHEN Cost_without_study < 5000 THEN 'Below 5000'
        WHEN Cost_without_study < 10000 THEN '5000-9999'
        WHEN Cost_without_study < 15000 THEN '10000-14999'
        ELSE '15000 and above'
    END
ORDER BY CostRange;

-- 15. Depression by home division
SELECT
    Home_division,
    COUNT(*) AS TotalStudents,
    SUM(CASE WHEN Depression = 1 THEN 1 ELSE 0 END)
        AS StudentsWithDepression,
    CAST(
        100.0 * SUM(CASE WHEN Depression = 1 THEN 1 ELSE 0 END)
        / NULLIF(COUNT(*), 0)
        AS DECIMAL(5,2)
    ) AS DepressionRatePercent
FROM dbo.Student_Depression_Dataset
GROUP BY Home_division
ORDER BY DepressionRatePercent DESC;
