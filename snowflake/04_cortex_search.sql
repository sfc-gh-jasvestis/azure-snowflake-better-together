-- =============================================================================
-- Snowflake + Azure APJ Demo
-- File: 04_cortex_search.sql
-- Run after: 03_aviation.sql
-- =============================================================================
USE DATABASE SNOWFLAKE_AZURE_DEMO;
USE WAREHOUSE AZURE_DEMO_WH;

-- =============================================================================
-- SECTION 6: CORTEX SEARCH SERVICES
-- =============================================================================

-- Retail: Customer Feedback Search
CREATE OR REPLACE CORTEX SEARCH SERVICE SNOWFLAKE_AZURE_DEMO.RETAIL.CUSTOMER_FEEDBACK_SEARCH
  ON feedback_text
  ATTRIBUTES store_id, customer_id, rating
  WAREHOUSE = AZURE_DEMO_WH
  TARGET_LAG = '1 hour'
  AS
    SELECT feedback_id, customer_id, store_id, feedback_text, rating, feedback_date
    FROM SNOWFLAKE_AZURE_DEMO.RETAIL.CUSTOMER_FEEDBACK;

-- Financial: Loan Notes Search
CREATE OR REPLACE CORTEX SEARCH SERVICE SNOWFLAKE_AZURE_DEMO.FINANCIAL.LOAN_NOTES_SEARCH
  ON notes
  ATTRIBUTES customer_id, loan_type, status, amount_requested
  WAREHOUSE = AZURE_DEMO_WH
  TARGET_LAG = '1 hour'
  AS
    SELECT app_id, customer_id, loan_type, amount_requested, status, application_date, notes
    FROM SNOWFLAKE_AZURE_DEMO.FINANCIAL.LOAN_APPLICATIONS;

-- Aviation: Incident Search
CREATE OR REPLACE CORTEX SEARCH SERVICE SNOWFLAKE_AZURE_DEMO.AVIATION.INCIDENT_SEARCH
  ON description
  ATTRIBUTES flight_id, crew_id, incident_type, severity
  WAREHOUSE = AZURE_DEMO_WH
  TARGET_LAG = '1 hour'
  AS
    SELECT incident_id, flight_id, crew_id, incident_type, severity, description, incident_date
    FROM SNOWFLAKE_AZURE_DEMO.AVIATION.FLIGHT_INCIDENTS;
