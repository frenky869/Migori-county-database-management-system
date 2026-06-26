USE MigoriCountyDB;
GO

-- ============================================
-- 1. Clear existing citizens
-- ============================================
PRINT 'Clearing existing citizens...';
DELETE FROM Citizen.Citizens;
DBCC CHECKIDENT ('Citizen.Citizens', RESEED, 0);
GO

-- ============================================
-- 2. Insert 10,000 Citizens with varied names
-- ============================================
PRINT 'Inserting 10,000 citizens...';

DECLARE @FirstNames TABLE (Name NVARCHAR(50));
INSERT INTO @FirstNames VALUES 
('John'),('Peter'),('James'),('Mary'),('Grace'),('David'),('Susan'),('Joseph'),('Mercy'),('Paul'),
('Anne'),('Michael'),('Jane'),('Sarah'),('Elizabeth'),('Daniel'),('Margaret'),('Charles'),('Rose'),('William'),
('Catherine'),('Fred'),('Agnes'),('Thomas'),('Alice'),('Samuel'),('Judith'),('Ezekiel'),('Ruth'),('Simon'),
('Tabitha'),('Kennedy'),('Lydia'),('Faith'),('Brian'),('Joyce'),('Patrick'),('Diana'),('Tony'),('Cynthia');

DECLARE @LastNames TABLE (Name NVARCHAR(50));
INSERT INTO @LastNames VALUES 
('Ochieng'),('Akinyi'),('Otieno'),('Auma'),('Omondi'),('Atieno'),('Were'),('Odhiambo'),('Awino'),('Onyango'),
('Adhiambo'),('Oluoch'),('Amondi'),('Oduor'),('Achieng'),('Okoth'),('Awuor'),('Opie'),('Odera'),('Muganda'),
('Okello'),('Obiero'),('Onduso'),('Oyugi'),('Okeyo'),('Otwori'),('Ouko'),('Nyakora'),('Kadagi'),('Kisaka');

DECLARE @i INT = 1;
WHILE @i <= 10000
BEGIN
    INSERT INTO Citizen.Citizens (NationalID, FirstName, LastName, DateOfBirth, SubCounty, Ward, PhoneNumber)
    SELECT 
        RIGHT('00000000' + CAST(@i AS VARCHAR(8)), 8),   -- unique 8-digit NationalID
        (SELECT TOP 1 Name FROM @FirstNames ORDER BY NEWID()), -- random FirstName
        (SELECT TOP 1 Name FROM @LastNames ORDER BY NEWID()),  -- random LastName
        DATEADD(DAY, -(@i * 20), GETDATE()),            -- pseudo-random DOB
        CASE (@i % 6)                                   -- cycle through subcounties
            WHEN 0 THEN 'Suna East'
            WHEN 1 THEN 'Suna West'
            WHEN 2 THEN 'Awendo'
            WHEN 3 THEN 'Rongo'
            WHEN 4 THEN 'Uriri'
            ELSE 'Nyatike'
        END,
        CONCAT('Ward ', (@i % 15) + 1),                 -- cycle through 15 wards
        CONCAT('07', RIGHT('0000000' + CAST(@i AS VARCHAR(7)), 7)) -- unique phone
    ;

    SET @i = @i + 1;
END;
GO

-- ============================================
-- 3. Verify count
-- ============================================
SELECT COUNT(*) AS TotalCitizens FROM Citizen.Citizens;
GO
