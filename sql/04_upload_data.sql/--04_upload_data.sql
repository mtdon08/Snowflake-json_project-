-- =========================================================
-- File: 04_upload_data.sql
-- Purpose: Create file format, stage JSON file, and copy data
-- into the RAW table for further processing
-- =========================================================

-- Use the correct database and schema
USE DATABASE CUSTOMER_DATA;
USE SCHEMA RAW_DATA;

-- Step 1: Create JSON file format (reusable)
CREATE OR REPLACE FILE FORMAT JSON_FORMAT
    TYPE = 'JSON'
    STRIP_OUTER_ARRAY = TRUE;

-- Step 2: Create an internal stage (if not already created)
CREATE OR REPLACE STAGE CUSTOMER_STAGE
    FILE_FORMAT = JSON_FORMAT;

-- Step 3: (Manual Step) Upload your JSON file to the stage
-- Run this in SnowSQL or Snowflake Web UI:
--   PUT file://<local_path>/customer_data.json @CUSTOMER_STAGE;

-- Step 4: Load JSON data from stage into RAW table
COPY INTO CUSTOMER_RAW
FROM @CUSTOMER_STAGE/customer_data.json
FILE_FORMAT = JSON_FORMAT;
