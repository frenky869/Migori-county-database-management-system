USE MigoriCountyDB;
GO

-- ============================================
-- 1. Insert Revenue Streams (auto IDs)
-- ============================================
PRINT 'Inserting Revenue Streams...';

-- Let SQL Server generate StreamID automatically
INSERT INTO Revenue.Streams (StreamName, IsActive)
VALUES
('Parking Fees', 1),
('Market Dues', 1),
('Cess (Agricultural)', 1),
('Single Business Permit', 1),
('Land Rates', 1),
('House Rent (County Houses)', 1),
('Liquor Licenses', 1),
('Boda Boda Registration', 1),
('Health Facility Levy', 1),
('Cattle Auction Fees', 1);
GO

-- ============================================
-- 2. Insert Citizens with EXPLICIT IDs 1–20
--    (matching your CSV references)
-- ============================================
PRINT 'Inserting 20 sample Citizens...';

SET IDENTITY_INSERT Citizen.Citizens ON;  -- Allow explicit CitizenID

INSERT INTO Citizen.Citizens (CitizenID, NationalID, FirstName, LastName, DateOfBirth, SubCounty, Ward, PhoneNumber)
VALUES
(1,  '12345678', 'John',  'Ochieng',  '1985-03-15', 'Suna East', 'Ward 1', '0712345678'),
(2,  '23456789', 'Mary',  'Akinyi',   '1990-07-22', 'Suna West', 'Ward 2', '0723456789'),
(3,  '34567890', 'Peter', 'Otieno',   '1978-11-02', 'Awendo',    'Ward 3', '0734567890'),
(4,  '45678901', 'Grace', 'Auma',     '1982-05-10', 'Rongo',     'Ward 4', '0745678901'),
(5,  '56789012', 'David', 'Omondi',   '1995-09-18', 'Uriri',     'Ward 5', '0756789012'),
(6,  '67890123', 'Susan', 'Atieno',   '1988-12-25', 'Nyatike',   'Ward 6', '0767890123'),
(7,  '78901234', 'James', 'Were',     '1975-04-30', 'Suna East', 'Ward 7', '0778901234'),
(8,  '89012345', 'Jane',  'Odhiambo', '1992-08-14', 'Suna West', 'Ward 8', '0789012345'),
(9,  '90123456', 'Joseph','Awino',    '1980-10-05', 'Awendo',    'Ward 9', '0790123456'),
(10, '01234567', 'Mercy', 'Onyango',  '1986-02-20', 'Rongo',     'Ward 10','0701234567'),
(11, '11223344', 'Paul',  'Adhiambo', '1993-06-17', 'Uriri',     'Ward 1', '0711223344'),
(12, '22334455', 'Anne',  'Oluoch',   '1984-03-09', 'Nyatike',   'Ward 2', '0722334455'),
(13, '33445566', 'Michael','Amondi',  '1977-11-21', 'Suna East', 'Ward 3', '0733445566'),
(14, '44556677', 'Sarah', 'Oduor',    '1991-07-07', 'Suna West', 'Ward 4', '0744556677'),
(15, '55667788', 'Elizabeth','Achieng','1989-01-12', 'Awendo',   'Ward 5', '0755667788'),
(16, '66778899', 'Daniel', 'Okoth',   '1983-09-03', 'Rongo',     'Ward 6', '0766778899'),
(17, '77889900', 'Margaret','Awuor',  '1976-05-28', 'Uriri',     'Ward 7', '0777889900'),
(18, '88990011', 'Charles','Opie',    '1994-12-15', 'Nyatike',   'Ward 8', '0788990011'),
(19, '99001122', 'Rose',  'Odera',    '1981-08-19', 'Suna East', 'Ward 9', '0799001122'),
(20, '00112233', 'William','Muganda', '1987-04-02', 'Suna West', 'Ward 10','0700112233');

SET IDENTITY_INSERT Citizen.Citizens OFF;
GO

