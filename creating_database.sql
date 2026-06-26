-- 1. Create the main database
---CREATE DATABASE MigoriCountyDB;
--GO

-- 2. Switch to the new database
USE MigoriCountyDB;
GO

-- 3. Create logical schemas to organize data by department

CREATE SCHEMA Revenue AUTHORIZATION dbo;
GO
CREATE SCHEMA Health AUTHORIZATION dbo;
GO
CREATE SCHEMA Land AUTHORIZATION dbo;
GO
CREATE SCHEMA HR AUTHORIZATION dbo;
GO
CREATE SCHEMA Citizen AUTHORIZATION dbo;
GO
