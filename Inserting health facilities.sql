USE MigoriCountyDB;
GO

-- ============================================================
-- 1. POPULATE HEALTH FACILITIES (with Spatial GPS Points)
-- ============================================================
PRINT 'Inserting Health Facilities...';
INSERT INTO Health.Facilities (FacilityName, FacilityLevel, SubCounty, Location)
VALUES
('Migori County Referral Hospital', 4, 'Suna East', geography::Point(-1.063, 34.473, 4326)),
('Awendo Sub-County Hospital', 4, 'Awendo', geography::Point(-0.918, 34.412, 4326)),
('Rongo Sub-County Hospital', 4, 'Rongo', geography::Point(-0.762, 34.544, 4326)),
('Uriri Sub-County Hospital', 3, 'Uriri', geography::Point(-0.812, 34.511, 4326)),
('Nyatike Sub-County Hospital', 3, 'Nyatike', geography::Point(-1.042, 34.142, 4326)),
('Suna West Health Centre', 3, 'Suna West', geography::Point(-1.083, 34.387, 4326)),
('Ranen Health Centre', 2, 'Suna East', geography::Point(-1.045, 34.480, 4326)),
('God Jope Dispensary', 2, 'Awendo', geography::Point(-0.933, 34.380, 4326)),
('Kakrao Dispensary', 2, 'Rongo', geography::Point(-0.722, 34.510, 4326)),
('Kanyasa Dispensary', 2, 'Uriri', geography::Point(-0.780, 34.550, 4326)),
('Muhuru Bay Health Centre', 3, 'Nyatike', geography::Point(-0.982, 34.122, 4326)),
('Kambuoch Dispensary', 2, 'Suna East', geography::Point(-1.080, 34.455, 4326)),
('Osingo Dispensary', 2, 'Awendo', geography::Point(-0.895, 34.433, 4326)),
('Ochuna Health Centre', 2, 'Rongo', geography::Point(-0.782, 34.573, 4326)),
('Kwa Oloo Dispensary', 2, 'Uriri', geography::Point(-0.835, 34.498, 4326));
GO
