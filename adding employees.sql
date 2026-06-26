-- ============================================================
-- 3. POPULATE 200 EMPLOYEES
-- ============================================================
PRINT 'Generating 200 Employees...';

DECLARE @MaxCitID INT = (SELECT MAX(CitizenID) FROM Citizen.Citizens);

WITH EmployeeNumbers AS (
    SELECT TOP 200 ROW_NUMBER() OVER (ORDER BY (SELECT NULL)) AS n
    FROM sys.all_columns a CROSS JOIN sys.all_columns b
)
INSERT INTO HR.Employees (CitizenID, JobTitle, Department, HireDate, Salary)
SELECT 
    (ABS(CHECKSUM(NEWID())) % @MaxCitID) + 1 AS CitizenID,
    CASE (ABS(CHECKSUM(NEWID())) % 6)
        WHEN 0 THEN 'Revenue Clerk'
        WHEN 1 THEN 'Health Records Officer'
        WHEN 2 THEN 'Land Surveyor'
        WHEN 3 THEN 'Nurse'
        WHEN 4 THEN 'Clinical Officer'
        ELSE 'Administrative Assistant'
    END,
    CASE (ABS(CHECKSUM(NEWID())) % 4)
        WHEN 0 THEN 'Health'
        WHEN 1 THEN 'Revenue'
        WHEN 2 THEN 'Lands'
        ELSE 'Administration'
    END,
    DATEADD(DAY, ABS(CHECKSUM(NEWID())) % 5000, '2005-01-01'),
    ROUND(30000 + (ABS(CHECKSUM(NEWID())) % 100000) / 10.0 * 10, 2)
FROM EmployeeNumbers;
GO

