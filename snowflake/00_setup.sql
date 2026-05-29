-- =============================================================================
-- Snowflake + Azure APJ Demo
-- File: 00_setup.sql
-- Run after: N/A (first file)
-- =============================================================================
USE DATABASE SNOWFLAKE_AZURE_DEMO;
USE WAREHOUSE AZURE_DEMO_WH;

-- =============================================================================
-- SECTION 1: WAREHOUSE & DATABASE
-- =============================================================================

CREATE WAREHOUSE IF NOT EXISTS AZURE_DEMO_WH
  WAREHOUSE_SIZE = 'X-SMALL'
  AUTO_SUSPEND = 60
  AUTO_RESUME = TRUE
  COMMENT = 'Demo warehouse for Snowflake + Azure APJ demo';

CREATE DATABASE IF NOT EXISTS SNOWFLAKE_AZURE_DEMO
  COMMENT = 'Snowflake + Azure APJ Demo Database';

-- =============================================================================
-- SECTION 2: SCHEMAS
-- =============================================================================

CREATE SCHEMA IF NOT EXISTS SNOWFLAKE_AZURE_DEMO.RETAIL
  COMMENT = 'Retail scenario: Coles supermarkets + Domino''s QSR';

CREATE SCHEMA IF NOT EXISTS SNOWFLAKE_AZURE_DEMO.FINANCIAL
  COMMENT = 'Financial scenario: Westpac + ASB Bank';

CREATE SCHEMA IF NOT EXISTS SNOWFLAKE_AZURE_DEMO.AVIATION
  COMMENT = 'Aviation scenario: IndiGo + DHL';

USE DATABASE SNOWFLAKE_AZURE_DEMO;
USE WAREHOUSE AZURE_DEMO_WH;
