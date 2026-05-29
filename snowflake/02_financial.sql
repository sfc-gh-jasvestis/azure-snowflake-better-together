-- =============================================================================
-- Snowflake + Azure APJ Demo
-- File: 02_financial.sql
-- Run after: 01_retail.sql
-- =============================================================================
USE DATABASE SNOWFLAKE_AZURE_DEMO;
USE WAREHOUSE AZURE_DEMO_WH;

-- =============================================================================
-- SECTION 4: FINANCIAL SCHEMA — Westpac + ASB Bank
-- =============================================================================

USE SCHEMA FINANCIAL;

CREATE OR REPLACE TABLE FINANCIAL.BRANCHES (
    branch_id       VARCHAR(10)    PRIMARY KEY,
    branch_name     VARCHAR(100)   NOT NULL,
    city            VARCHAR(50)    NOT NULL,
    country         VARCHAR(50)    NOT NULL,
    region          VARCHAR(50)
);

CREATE OR REPLACE TABLE FINANCIAL.CUSTOMERS (
    customer_id     VARCHAR(10)    PRIMARY KEY,
    customer_name   VARCHAR(100)   NOT NULL,
    email           VARCHAR(150),
    segment         VARCHAR(30)    COMMENT 'retail / business / private wealth',
    onboarding_date DATE,
    branch_id       VARCHAR(10)    REFERENCES FINANCIAL.BRANCHES(branch_id)
);

CREATE OR REPLACE TABLE FINANCIAL.ACCOUNTS (
    account_id      VARCHAR(15)    PRIMARY KEY,
    customer_id     VARCHAR(10)    REFERENCES FINANCIAL.CUSTOMERS(customer_id),
    account_type    VARCHAR(20)    COMMENT 'savings / checking / mortgage / business',
    balance         NUMBER(15,2)   NOT NULL,
    opened_date     DATE,
    status          VARCHAR(20)
);

CREATE OR REPLACE TABLE FINANCIAL.TRANSACTIONS (
    txn_id          VARCHAR(15)    PRIMARY KEY,
    account_id      VARCHAR(15)    REFERENCES FINANCIAL.ACCOUNTS(account_id),
    txn_type        VARCHAR(20)    COMMENT 'credit / debit / transfer',
    amount          NUMBER(15,2)   NOT NULL,
    description     VARCHAR(200),
    txn_date        TIMESTAMP      NOT NULL,
    channel         VARCHAR(30)    COMMENT 'branch / online / mobile / ATM'
);

CREATE OR REPLACE TABLE FINANCIAL.LOAN_APPLICATIONS (
    app_id          VARCHAR(10)    PRIMARY KEY,
    customer_id     VARCHAR(10)    REFERENCES FINANCIAL.CUSTOMERS(customer_id),
    loan_type       VARCHAR(20)    COMMENT 'personal / mortgage / business',
    amount_requested NUMBER(15,2)  NOT NULL,
    status          VARCHAR(20)    COMMENT 'approved / pending / rejected',
    application_date DATE,
    notes           VARCHAR(2000)
);

-- Financial: Branches
INSERT INTO FINANCIAL.BRANCHES VALUES
  ('BR001', 'Westpac Martin Place', 'Sydney',     'Australia',   'NSW'),
  ('BR002', 'Westpac Collins St',   'Melbourne',  'Australia',   'VIC'),
  ('BR003', 'Westpac Queen St',     'Brisbane',   'Australia',   'QLD'),
  ('BR004', 'ASB Auckland CBD',     'Auckland',   'New Zealand', 'NZ North'),
  ('BR005', 'ASB Wellington',       'Wellington', 'New Zealand', 'NZ South'),
  ('BR006', 'Westpac Perth CBD',    'Perth',      'Australia',   'WA'),
  ('BR007', 'Westpac Adelaide',     'Adelaide',   'Australia',   'SA');

-- Financial: Customers
INSERT INTO FINANCIAL.CUSTOMERS VALUES
  ('FC001', 'Andrew Blackwood',   'andrew.bw@westpac.com.au',  'private wealth',  '2015-03-10', 'BR001'),
  ('FC002', 'Sarah O''Brien',     'sarah.ob@gmail.com',        'retail',          '2020-07-14', 'BR002'),
  ('FC003', 'Tama Wikitoa',       'tama.w@asb.co.nz',          'business',        '2018-02-28', 'BR004'),
  ('FC004', 'Michael Soo',        'msoo@techcorp.com.au',      'business',        '2019-11-05', 'BR001'),
  ('FC005', 'Catherine Larsen',   'c.larsen@outlook.com',      'retail',          '2022-01-20', 'BR003'),
  ('FC006', 'Bao Nguyen',         'bao.nguyen@icloud.com',     'retail',          '2021-08-15', 'BR006'),
  ('FC007', 'Rachel Hollingsworth','rachel.h@auckland.ac.nz',  'retail',          '2023-03-01', 'BR004'),
  ('FC008', 'David Patterson',    'david.p@bigbiz.com.au',     'business',        '2017-06-22', 'BR002'),
  ('FC009', 'Mei Lin Zhang',      'meilin.z@gmail.com',        'private wealth',  '2014-09-08', 'BR001'),
  ('FC010', 'James Fitzgerald',   'jfitz@startup.io',          'business',        '2023-09-12', 'BR005');

-- Financial: Accounts
INSERT INTO FINANCIAL.ACCOUNTS VALUES
  ('ACC-001', 'FC001', 'mortgage',  1250000.00, '2015-04-01', 'active'),
  ('ACC-002', 'FC001', 'savings',    580000.00, '2015-04-01', 'active'),
  ('ACC-003', 'FC002', 'checking',    12500.00, '2020-08-01', 'active'),
  ('ACC-004', 'FC002', 'savings',     34000.00, '2020-08-01', 'active'),
  ('ACC-005', 'FC003', 'business',   245000.00, '2018-03-15', 'active'),
  ('ACC-006', 'FC004', 'business',   890000.00, '2019-12-01', 'active'),
  ('ACC-007', 'FC005', 'checking',     8200.00, '2022-02-01', 'active'),
  ('ACC-008', 'FC006', 'savings',     62000.00, '2021-09-01', 'active'),
  ('ACC-009', 'FC007', 'checking',     5400.00, '2023-03-15', 'active'),
  ('ACC-010', 'FC008', 'mortgage',   780000.00, '2017-07-10', 'active'),
  ('ACC-011', 'FC009', 'savings',   2100000.00, '2014-10-01', 'active'),
  ('ACC-012', 'FC010', 'business',    45000.00, '2023-10-01', 'active');

-- Financial: Transactions
INSERT INTO FINANCIAL.TRANSACTIONS VALUES
  ('FT-0001', 'ACC-003', 'debit',    850.00, 'Rent payment - Feb 2024',          '2024-02-01 09:00:00', 'online'),
  ('FT-0002', 'ACC-003', 'credit',  3500.00, 'Salary deposit - Feb 2024',        '2024-02-15 08:30:00', 'online'),
  ('FT-0003', 'ACC-004', 'credit',   500.00, 'Transfer from checking',           '2024-02-16 10:00:00', 'mobile'),
  ('FT-0004', 'ACC-005', 'debit',  15000.00, 'Supplier payment - NZ Dairy',      '2024-02-20 11:00:00', 'online'),
  ('FT-0005', 'ACC-006', 'credit',125000.00, 'Invoice settlement - Q4 2023',     '2024-02-22 14:00:00', 'branch'),
  ('FT-0006', 'ACC-001', 'debit',   4200.00, 'Monthly mortgage repayment',       '2024-03-01 00:00:00', 'online'),
  ('FT-0007', 'ACC-002', 'debit',  10000.00, 'Investment transfer to SMSF',      '2024-03-05 15:30:00', 'online'),
  ('FT-0008', 'ACC-007', 'debit',    180.00, 'Power bill - Origin Energy',       '2024-03-07 09:00:00', 'mobile'),
  ('FT-0009', 'ACC-008', 'credit',  1500.00, 'Freelance income',                 '2024-03-10 14:00:00', 'mobile'),
  ('FT-0010', 'ACC-010', 'debit',   3800.00, 'Monthly mortgage repayment',       '2024-03-01 00:00:00', 'online'),
  ('FT-0011', 'ACC-011', 'credit', 50000.00, 'Dividend income - portfolio Q1',   '2024-03-15 10:00:00', 'online'),
  ('FT-0012', 'ACC-012', 'debit',   8500.00, 'Equipment lease payment',          '2024-03-18 11:30:00', 'online'),
  ('FT-0013', 'ACC-003', 'debit',    250.00, 'Grocery shopping - Coles',         '2024-03-20 16:45:00', 'ATM'),
  ('FT-0014', 'ACC-009', 'credit',  2800.00, 'Part-time work income',            '2024-03-22 09:00:00', 'mobile'),
  ('FT-0015', 'ACC-005', 'debit',   3200.00, 'Payroll - staff March 2024',       '2024-03-29 09:00:00', 'online'),
  ('FT-0016', 'ACC-006', 'credit', 75000.00, 'Contract payment received',        '2024-03-30 16:00:00', 'branch'),
  ('FT-0017', 'ACC-004', 'credit',  1000.00, 'Tax refund ATO 2024',              '2024-04-01 08:00:00', 'online'),
  ('FT-0018', 'ACC-008', 'debit',   4500.00, 'Car service and registration',     '2024-04-03 11:00:00', 'ATM'),
  ('FT-0019', 'ACC-002', 'credit',  8000.00, 'Quarterly bonus',                  '2024-04-05 09:30:00', 'online'),
  ('FT-0020', 'ACC-011', 'debit',  25000.00, 'Property tax payment',             '2024-04-08 14:00:00', 'branch');

-- Financial: Loan Applications (rich notes for Cortex Search)
INSERT INTO FINANCIAL.LOAN_APPLICATIONS VALUES
  ('LA001', 'FC001', 'mortgage',   850000.00, 'approved',  '2015-03-15',
   'Applicant is a high-net-worth individual employed as a senior partner at a law firm in Sydney CBD. Income verified at $480,000 p.a. with additional investment income of $120,000. Excellent credit history with no defaults. LVR at 68% — well within policy. Property is a 4-bedroom residence in Mosman NSW valued at $1.25M by accredited valuer. Recommended for approval with standard rate.'),
  ('LA002', 'FC002', 'personal',    25000.00, 'approved',  '2023-11-01',
   'Applicant requests personal loan for home renovation (kitchen and bathroom remodel). Stable employment as nurse at Royal Melbourne Hospital for 6 years. Salary $72,000. No outstanding loans. Good repayment history on previous credit card facility. Loan-to-income ratio is manageable at 0.35x. Approved at standard personal rate with 48-month term.'),
  ('LA003', 'FC003', 'business',   500000.00, 'approved',  '2018-02-15',
   'Applicant is a dairy exporter based in Auckland supplying products to Southeast Asian markets. Business has been operating for 8 years with steady revenue growth (CAGR 12%). Audited financials show net profit of NZD $180,000 in FY2023. The loan will fund a new refrigeration facility in Waikato. Security offered over commercial property and equipment. Risk rated BB+. Approved with quarterly review clause.'),
  ('LA004', 'FC004', 'business',  2000000.00, 'pending',   '2024-02-28',
   'Application received from technology services company seeking working capital facility and equipment financing for data centre expansion. Revenue of $8.5M in FY2024. Director has personal guarantee capacity. Application under review pending receipt of 3-year financial projections and independent technology valuation report. Credit team to reassess once documentation is complete.'),
  ('LA005', 'FC005', 'mortgage',   420000.00, 'rejected',  '2023-09-10',
   'Applicant is a casual retail worker with variable income. Average monthly income over 12 months is $3,800 — insufficient to service the proposed $420,000 mortgage with an estimated repayment of $2,100/month (55% DTI ratio). Two prior missed payments recorded on credit file from 2022. LVR at 85% would require LMI. Application declined under responsible lending obligations. Applicant advised to reduce loan amount or increase deposit and reapply.'),
  ('LA006', 'FC006', 'personal',    15000.00, 'approved',  '2024-01-05',
   'Applicant is an IT professional with stable employment and strong savings history. Loan purpose is to purchase a used vehicle for commuting. Income verified at $95,000. No existing debts. Approved at competitive rate with 36-month term.'),
  ('LA007', 'FC007', 'personal',    10000.00, 'pending',   '2024-03-20',
   'University graduate student requesting study assistance loan supplement. Part-time employment only ($1,200/month). Relying on student support payments. Application referred to specialist student banking team for assessment under student lending policy framework. Co-signer (parent) documentation being collected.'),
  ('LA008', 'FC008', 'mortgage',  1100000.00, 'approved',  '2017-06-15',
   'Commercial property mortgage for warehouse facility in Dandenong South, VIC. Borrower is a well-established logistics company with 15 years of operating history. Revenue $22M, EBITDA $3.4M. Property independently valued at $1.38M. LVR 79.7% — acceptable under commercial policy with additional security over business assets. Fixed rate for 5 years then variable. Senior credit committee approval obtained.'),
  ('LA009', 'FC009', 'mortgage',  3500000.00, 'approved',  '2022-07-01',
   'High-net-worth private banking client acquiring luxury residential property at Toorak VIC. Client has a long-standing relationship with Westpac Private Bank since 2014. Total assets under management exceed $15M. Mortgage represents a low LVR of 23%. Applicant confirmed offshore income streams from Hong Kong and Singapore subsidiaries. AML documentation complete. Approved by Private Banking Credit desk with dedicated relationship manager.'),
  ('LA010', 'FC010', 'business',   120000.00, 'approved',  '2023-10-20',
   'Early-stage technology startup seeking seed-stage business loan to fund product development and initial marketing. Founders have strong technical backgrounds and prior startup exit experience. Business plan reviewed — revenue projections conservative. Loan secured by personal guarantees from two directors. Approved under the SME innovation lending framework with milestone-based drawdown schedule.');
