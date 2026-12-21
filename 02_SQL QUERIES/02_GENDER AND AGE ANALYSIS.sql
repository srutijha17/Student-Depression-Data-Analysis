
-- 4. Depression analysis by gender
USE StudentDepressionDB;
GO

SELECT
    Gender,
    COUNT(*) AS TotalStudents,
    SUM(CASE WHEN Depression = 1 THEN 1 ELSE 0 END)
        AS StudentsWithDepression,
    CAST(
        100.0 * SUM(CASE WHEN Depression = 1 THEN 1 ELSE 0 END)
        / NULLIF(COUNT(*), 0)
        AS DECIMAL(5,2)
    ) AS DepressionRatePercent
FROM dbo.Student_Depression_Dataset
GROUP BY Gender
ORDER BY DepressionRatePercent DESC;

-- 5. Depression analysis by age group

-- 5. Depression analysis by age group

;WITH AgeGroups AS
(
    SELECT
        CASE
            WHEN Age IS NULL THEN 'UNKNOWN'
            WHEN Age < 18 THEN 'Below 18'
            WHEN Age BETWEEN 18 AND 20 THEN '18-20'
            WHEN Age BETWEEN 21 AND 23 THEN '21-23'
            WHEN Age BETWEEN 24 AND 26 THEN '24-26'
            ELSE 'Above 26'
        END AS AgeGroup,
        Depression
    FROM dbo.Student_Depression_Dataset
)

SELECT
    AgeGroup,
    COUNT(*) AS TotalStudents,
    SUM(CASE WHEN Depression = 1 THEN 1 ELSE 0 END)
        AS StudentsWithDepression,
    CAST(
        100.0 * SUM(CASE WHEN Depression = 1 THEN 1 ELSE 0 END)
        / NULLIF(COUNT(*), 0)
        AS DECIMAL(5,2)
    ) AS DepressionRatePercent

FROM AgeGroups
GROUP BY AgeGroup
ORDER BY
    CASE AgeGroup
        WHEN 'Below 18' THEN 1
        WHEN '18-20' THEN 2
        WHEN '21-23' THEN 3
        WHEN '24-26' THEN 4
        WHEN 'Above 26' THEN 5
        WHEN 'UNKNOWN' THEN 6
    END;

