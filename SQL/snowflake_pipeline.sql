-- ============================================================
-- Project : AgriClimate Analytics
-- Database: Snowflake
-- Cloud   : AWS S3
-- BI Tool : Power BI
-- ============================================================

-- ============================================================
-- 1. CREATE STORAGE INTEGRATION
-- ============================================================

CREATE OR REPLACE STORAGE INTEGRATION PBI_Integration
TYPE = EXTERNAL_STAGE
STORAGE_PROVIDER = 'S3'
ENABLED = TRUE
STORAGE_AWS_ROLE_ARN = '<arn:aws:iam::885629545852:role/owerbi.role>'
STORAGE_ALLOWED_LOCATIONS = ('s3://<owerbi.project>/')
COMMENT = 'Storage Integration for AWS S3';

-- Verify Integration
DESC INTEGRATION PBI_Integration;

-- ============================================================
-- 2. CREATE DATABASE & SCHEMA
-- ============================================================

CREATE DATABASE IF NOT EXISTS PowerBI;

CREATE SCHEMA IF NOT EXISTS PowerBI.PBI_Data;

-- ============================================================
-- 3. CREATE TABLE
-- ============================================================

CREATE OR REPLACE TABLE PowerBI.PBI_Data.PBI_Dataset (

    Year INT,
    Location STRING,
    Area INT,
    Rainfall FLOAT,
    Temperature FLOAT,
    Soil_Type STRING,
    Irrigation STRING,
    Yields INT,
    Humidity FLOAT,
    Crops STRING,
    Price INT,
    Season STRING

);

SELECT * FROM PowerBI.PBI_Data.PBI_Dataset;

-- ============================================================
-- 4. CREATE EXTERNAL STAGE
-- ============================================================

CREATE OR REPLACE STAGE PowerBI.PBI_Data.PBI_Stage

URL = 's3://<owerbi.project>/'

STORAGE_INTEGRATION = PBI_Integration;

-- Verify Stage

LIST @PowerBI.PBI_Data.PBI_Stage;

-- ============================================================
-- 5. LOAD DATA FROM AWS S3
-- ============================================================

COPY INTO PowerBI.PBI_Data.PBI_Dataset

FROM @PowerBI.PBI_Data.PBI_Stage

FILE_FORMAT = (

TYPE = CSV

FIELD_DELIMITER = ','

SKIP_HEADER = 1

)

ON_ERROR = 'CONTINUE';

-- ============================================================
-- 6. CREATE WORKING TABLE
-- ============================================================

CREATE OR REPLACE TABLE Agriculture AS

SELECT *

FROM PowerBI.PBI_Data.PBI_Dataset;

SELECT * FROM Agriculture;

-- ============================================================
-- 7. DATA CLEANING
-- ============================================================

UPDATE Agriculture
SET Rainfall = Rainfall * 1.10;

UPDATE Agriculture
SET Area = Area * 0.90;

SELECT * FROM Agriculture;

-- ============================================================
-- 8. FEATURE ENGINEERING : YEAR GROUP
-- ============================================================

ALTER TABLE Agriculture
ADD COLUMN Year_Group STRING;

UPDATE Agriculture
SET Year_Group = 'Y1'
WHERE Year BETWEEN 2004 AND 2009;

UPDATE Agriculture
SET Year_Group = 'Y2'
WHERE Year BETWEEN 2010 AND 2015;

UPDATE Agriculture
SET Year_Group = 'Y3'
WHERE Year BETWEEN 2016 AND 2019;

SELECT * FROM Agriculture;

-- ============================================================
-- 9. FEATURE ENGINEERING : RAINFALL GROUP
-- ============================================================

ALTER TABLE Agriculture
ADD COLUMN Rainfall_Groups STRING;

UPDATE Agriculture
SET Rainfall_Groups = 'Low'
WHERE Rainfall >= 255
AND Rainfall < 1200;

UPDATE Agriculture
SET Rainfall_Groups = 'Medium'
WHERE Rainfall >= 1200
AND Rainfall < 2800;

UPDATE Agriculture
SET Rainfall_Groups = 'High'
WHERE Rainfall >= 2800;

SELECT * FROM Agriculture;

-- ============================================================
-- END OF SNOWFLAKE DATA PIPELINE
-- ============================================================