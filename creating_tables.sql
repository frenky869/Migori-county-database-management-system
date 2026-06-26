-- ============================================
-- 2A. CITIZEN REGISTRY (Master Data)
-- ============================================
CREATE TABLE Citizen.Citizens (
    CitizenID INT IDENTITY(1,1) PRIMARY KEY,
    NationalID CHAR(8) NOT NULL UNIQUE, -- Kenya ID
    FirstName NVARCHAR(50) NOT NULL,
    LastName NVARCHAR(50) NOT NULL,
    DateOfBirth DATE NOT NULL,
    SubCounty NVARCHAR(50), -- e.g., Rongo, Awendo, Uriri
    Ward NVARCHAR(50),
    PhoneNumber NVARCHAR(15),
    IsActive BIT DEFAULT 1
);

-- ============================================
-- 2B. REVENUE COLLECTION (Transactional)
-- ============================================
CREATE TABLE Revenue.Streams (
    StreamID INT IDENTITY(1,1) PRIMARY KEY,
    StreamName NVARCHAR(100) NOT NULL, -- e.g., "Market Fees", "Cess", "Parking"
    IsActive BIT DEFAULT 1
);

CREATE TABLE Revenue.Transactions (
    TransactionID BIGINT IDENTITY(1,1) PRIMARY KEY,
    CitizenID INT FOREIGN KEY REFERENCES Citizen.Citizens(CitizenID),
    StreamID INT FOREIGN KEY REFERENCES Revenue.Streams(StreamID),
    SubCounty NVARCHAR(50) NOT NULL,
    TransactionDate DATETIME NOT NULL DEFAULT GETDATE(),
    Amount DECIMAL(18,2) NOT NULL CHECK (Amount > 0),
    PaymentMethod NVARCHAR(20) -- 'Mobile', 'Cash', 'Bank'
);

-- ============================================
-- 2C. LAND REGISTRY & URBAN PLANNING (SPATIAL)
-- Note: Using SQL Server's GEOGRAPHY type for real-world coordinates
-- ============================================
CREATE TABLE Land.Parcels (
    ParcelID INT IDENTITY(1,1) PRIMARY KEY,
    ParcelNumber NVARCHAR(50) NOT NULL UNIQUE,
    OwnerID INT FOREIGN KEY REFERENCES Citizen.Citizens(CitizenID),
    LandUseType NVARCHAR(50), -- 'Residential', 'Commercial', 'Agricultural'
    AreaInHectares DECIMAL(10,2),
    -- **CRUCIAL SPATIAL COLUMN**: Stores the polygon boundary of the land
    GeographicBoundary GEOGRAPHY, 
    LastUpdated DATETIME DEFAULT GETDATE()
);

-- ============================================
-- 2D. HEALTH RECORDS
-- ============================================
CREATE TABLE Health.Facilities (
    FacilityID INT IDENTITY(1,1) PRIMARY KEY,
    FacilityName NVARCHAR(100) NOT NULL,
    FacilityLevel INT, -- Level 1 (Community) to Level 6 (National Referral)
    SubCounty NVARCHAR(50),
    Location GEOGRAPHY -- Spatial point for GPS coordinates of the hospital
);

CREATE TABLE Health.PatientVisits (
    VisitID BIGINT IDENTITY(1,1) PRIMARY KEY,
    CitizenID INT FOREIGN KEY REFERENCES Citizen.Citizens(CitizenID),
    FacilityID INT FOREIGN KEY REFERENCES Health.Facilities(FacilityID),
    VisitDate DATETIME NOT NULL DEFAULT GETDATE(),
    Diagnosis NVARCHAR(200),
    BedOccupied BIT DEFAULT 0 -- For resource utilization
);

-- ============================================
-- 2E. HUMAN RESOURCES (Staff)
-- ============================================
CREATE TABLE HR.Employees (
    EmployeeID INT IDENTITY(1,1) PRIMARY KEY,
    CitizenID INT FOREIGN KEY REFERENCES Citizen.Citizens(CitizenID),
    JobTitle NVARCHAR(100),
    Department NVARCHAR(50), -- 'Health', 'Revenue', 'Lands'
    HireDate DATE,
    Salary DECIMAL(18,2)
);

-- ============================================
-- 2F. INDEXING STRATEGY (Performance)
-- ============================================
-- Standard Index for Date Filtering in Revenue
CREATE INDEX IDX_Revenue_Date ON Revenue.Transactions(TransactionDate);

-- Spatial Index for the Land Parcels (Speeds up GIS queries like 'find parcels in Rongo')
CREATE SPATIAL INDEX SIndx_Parcel_Boundary 
ON Land.Parcels(GeographicBoundary);

-- Index for Health visits by date for BI reports
CREATE INDEX IDX_Health_VisitDate ON Health.PatientVisits(VisitDate);
GO