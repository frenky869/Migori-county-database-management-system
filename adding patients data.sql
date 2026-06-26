-- ============================================================
-- 2. POPULATE 50,000 PATIENT VISITS (Last 2 Years)
--    Dynamically uses your existing Citizen IDs (1 to 4994)
-- ============================================================
PRINT 'Generating 50,000 Patient Visits...';

DECLARE @MaxCitizenID INT = (SELECT MAX(CitizenID) FROM Citizen.Citizens);
DECLARE @StartDate DATE = DATEADD(DAY, -730, GETDATE());
DECLARE @EndDate DATE = GETDATE();

WITH DateSequence AS (
    SELECT TOP (DATEDIFF(DAY, @StartDate, @EndDate) + 1)
        DATEADD(DAY, ROW_NUMBER() OVER (ORDER BY (SELECT NULL)) - 1, @StartDate) AS VisitDate
    FROM sys.all_columns a CROSS JOIN sys.all_columns b
),
RandomVisits AS (
    SELECT TOP 50000
        ds.VisitDate,
        f.FacilityID,
        (ABS(CHECKSUM(NEWID())) % @MaxCitizenID) + 1 AS RandomCitizenID,
        CASE (ABS(CHECKSUM(NEWID())) % 5)
            WHEN 0 THEN 'Malaria'
            WHEN 1 THEN 'Respiratory Infection'
            WHEN 2 THEN 'Diarrhea'
            WHEN 3 THEN 'Hypertension'
            ELSE 'Routine Checkup'
        END AS Diagnosis,
        CASE (ABS(CHECKSUM(NEWID())) % 2) WHEN 0 THEN 1 ELSE 0 END AS BedOccupied
    FROM DateSequence ds
    CROSS JOIN Health.Facilities f
)
INSERT INTO Health.PatientVisits (CitizenID, FacilityID, VisitDate, Diagnosis, BedOccupied)
SELECT 
    RandomCitizenID,
    FacilityID,
    VisitDate,
    Diagnosis,
    BedOccupied
FROM RandomVisits;
GO