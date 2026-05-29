-- =============================================================================
-- Snowflake + Azure APJ Demo
-- File: 03_aviation.sql
-- Run after: 02_financial.sql
-- =============================================================================
USE DATABASE SNOWFLAKE_AZURE_DEMO;
USE WAREHOUSE AZURE_DEMO_WH;

-- =============================================================================
-- SECTION 5: AVIATION SCHEMA — IndiGo + DHL
-- =============================================================================

USE SCHEMA AVIATION;

CREATE OR REPLACE TABLE AVIATION.AIRCRAFT (
    aircraft_id     VARCHAR(10)    PRIMARY KEY,
    aircraft_type   VARCHAR(50)    NOT NULL,
    registration    VARCHAR(15)    NOT NULL UNIQUE,
    capacity        INT,
    airline         VARCHAR(50)    NOT NULL,
    status          VARCHAR(20)    COMMENT 'active / maintenance / retired'
);

CREATE OR REPLACE TABLE AVIATION.FLIGHTS (
    flight_id       VARCHAR(10)    PRIMARY KEY,
    flight_number   VARCHAR(10)    NOT NULL,
    aircraft_id     VARCHAR(10)    REFERENCES AVIATION.AIRCRAFT(aircraft_id),
    origin          VARCHAR(5)     NOT NULL COMMENT 'IATA airport code',
    destination     VARCHAR(5)     NOT NULL COMMENT 'IATA airport code',
    scheduled_dep   TIMESTAMP      NOT NULL,
    scheduled_arr   TIMESTAMP      NOT NULL,
    actual_dep      TIMESTAMP,
    actual_arr      TIMESTAMP,
    status          VARCHAR(20)    COMMENT 'scheduled / departed / arrived / delayed / cancelled',
    delay_minutes   INT            DEFAULT 0
);

CREATE OR REPLACE TABLE AVIATION.CARGO (
    cargo_id        VARCHAR(10)    PRIMARY KEY,
    flight_id       VARCHAR(10)    REFERENCES AVIATION.FLIGHTS(flight_id),
    shipper         VARCHAR(100)   NOT NULL,
    consignee       VARCHAR(100)   NOT NULL,
    weight_kg       NUMBER(10,2)   NOT NULL,
    category        VARCHAR(50)    COMMENT 'general / perishable / dangerous goods / valuables',
    status          VARCHAR(20)    COMMENT 'booked / loaded / in-transit / delivered',
    origin_city     VARCHAR(50),
    dest_city       VARCHAR(50)
);

CREATE OR REPLACE TABLE AVIATION.CREW (
    crew_id         VARCHAR(10)    PRIMARY KEY,
    name            VARCHAR(100)   NOT NULL,
    role            VARCHAR(30)    COMMENT 'Captain / First Officer / Cabin Crew / Ground',
    license_type    VARCHAR(20),
    base_airport    VARCHAR(5),
    years_experience INT
);

CREATE OR REPLACE TABLE AVIATION.FLIGHT_INCIDENTS (
    incident_id     VARCHAR(10)    PRIMARY KEY,
    flight_id       VARCHAR(10)    REFERENCES AVIATION.FLIGHTS(flight_id),
    crew_id         VARCHAR(10)    REFERENCES AVIATION.CREW(crew_id),
    incident_type   VARCHAR(50)    NOT NULL,
    severity        VARCHAR(10)    COMMENT 'low / medium / high',
    description     VARCHAR(2000)  NOT NULL,
    incident_date   DATE
);

-- Aviation: Aircraft
INSERT INTO AVIATION.AIRCRAFT VALUES
  ('AC001', 'Airbus A320neo', 'VT-IUA', 180, 'IndiGo',    'active'),
  ('AC002', 'Airbus A320',    'VT-IXB', 180, 'IndiGo',    'active'),
  ('AC003', 'Airbus A321neo', 'VT-IZC', 220, 'IndiGo',    'active'),
  ('AC004', 'Boeing 737-800', 'VT-IDD', 189, 'IndiGo',    'maintenance'),
  ('AC005', 'ATR 72-600',     'VT-IRE', 70,  'IndiGo',    'active'),
  ('AC006', 'Boeing 757-200F','D-ALEF', 0,   'DHL Aviation','active'),
  ('AC007', 'Boeing 767-300F','D-ALBF', 0,   'DHL Aviation','active'),
  ('AC008', 'Airbus A330-200F','D-AALF',0,   'DHL Aviation','active');

-- Aviation: Flights (APJ routes: DEL, BOM, SIN, SYD, NRT, BKK, CGK)
INSERT INTO AVIATION.FLIGHTS VALUES
  ('FL001','6E-201', 'AC001','DEL','BOM','2024-03-01 06:00:00','2024-03-01 08:05:00','2024-03-01 06:10:00','2024-03-01 08:15:00','arrived',     0),
  ('FL002','6E-544', 'AC002','BOM','SIN','2024-03-01 09:00:00','2024-03-01 14:30:00','2024-03-01 09:35:00','2024-03-01 15:20:00','arrived',    50),
  ('FL003','6E-081', 'AC003','DEL','SYD','2024-03-02 01:00:00','2024-03-02 16:00:00','2024-03-02 01:00:00','2024-03-02 16:00:00','arrived',     0),
  ('FL004','6E-112', 'AC001','SIN','BKK','2024-03-02 08:00:00','2024-03-02 09:30:00','2024-03-02 08:20:00','2024-03-02 09:55:00','arrived',    25),
  ('FL005','6E-311', 'AC005','DEL','JAI','2024-03-03 11:00:00','2024-03-03 12:10:00',NULL,               NULL,               'delayed',    90),
  ('FL006','6E-892', 'AC002','SYD','SIN','2024-03-03 22:00:00','2024-03-04 04:00:00','2024-03-03 22:00:00','2024-03-04 04:00:00','arrived',     0),
  ('FL007','6E-441', 'AC003','BOM','NRT','2024-03-04 02:00:00','2024-03-04 12:00:00','2024-03-04 02:15:00','2024-03-04 12:30:00','arrived',    30),
  ('FL008','DH-701', 'AC006','SIN','SYD','2024-03-04 20:00:00','2024-03-05 06:00:00','2024-03-04 20:00:00','2024-03-05 06:00:00','arrived',     0),
  ('FL009','DH-332', 'AC007','HKG','SIN','2024-03-05 03:00:00','2024-03-05 07:00:00','2024-03-05 03:00:00','2024-03-05 07:00:00','arrived',     0),
  ('FL010','6E-755', 'AC001','DEL','CGK','2024-03-05 15:00:00','2024-03-05 22:00:00','2024-03-05 15:45:00','2024-03-05 22:50:00','arrived',    50),
  ('FL011','6E-203', 'AC002','DEL','BOM','2024-03-06 07:00:00','2024-03-06 09:05:00','2024-03-06 07:05:00','2024-03-06 09:10:00','arrived',     5),
  ('FL012','DH-518', 'AC008','SYD','SIN','2024-03-06 11:00:00','2024-03-06 17:30:00','2024-03-06 11:00:00','2024-03-06 17:30:00','arrived',     0),
  ('FL013','6E-622', 'AC003','SIN','DEL','2024-03-07 08:00:00','2024-03-07 11:30:00','2024-03-07 08:00:00','2024-03-07 11:30:00','arrived',     0),
  ('FL014','6E-009', 'AC004','BOM','DEL','2024-03-08 10:00:00','2024-03-08 12:10:00',NULL,               NULL,               'cancelled',   0),
  ('FL015','6E-345', 'AC005','HYD','DEL','2024-03-08 14:00:00','2024-03-08 16:15:00','2024-03-08 14:00:00','2024-03-08 16:20:00','arrived',     5);

-- Aviation: Cargo
INSERT INTO AVIATION.CARGO VALUES
  ('CG001', 'FL008', 'Samsung Electronics',   'JB Hi-Fi Australia',    8500.00, 'valuables',      'delivered', 'Singapore', 'Sydney'),
  ('CG002', 'FL008', 'Fonterra NZ',           'Costco Singapore',      3200.00, 'perishable',     'delivered', 'Auckland',  'Sydney'),
  ('CG003', 'FL009', 'LVMH Hong Kong',        'Luxury Retail SIN',      450.00, 'valuables',      'delivered', 'Hong Kong', 'Singapore'),
  ('CG004', 'FL012', 'Rio Tinto',             'Nippon Steel Tokyo',    12000.00, 'general',        'delivered', 'Sydney',    'Singapore'),
  ('CG005', 'FL001', 'Tata Chemicals',        'Gujarat Industries',     2100.00, 'dangerous goods','delivered', 'Delhi',     'Mumbai'),
  ('CG006', 'FL007', 'HCL Technologies',      'Fujitsu Japan',           850.00, 'valuables',      'delivered', 'Mumbai',    'Tokyo'),
  ('CG007', 'FL003', 'Queensland Beef',       'Hong Kong Importers',   5600.00, 'perishable',     'delivered', 'Brisbane',  'Sydney'),
  ('CG008', 'FL002', 'Reliance Industries',   'Petronas Malaysia',     4400.00, 'dangerous goods','delivered', 'Mumbai',    'Singapore'),
  ('CG009', 'FL010', 'Wipro Technologies',    'PT Telkom Indonesia',    1200.00, 'valuables',      'in-transit','Delhi',     'Jakarta'),
  ('CG010', 'FL006', 'Woolworths Group',      'Coles Singapore',        780.00, 'general',        'delivered', 'Sydney',    'Singapore'),
  ('CG011', 'FL013', 'Singtel',               'Airtel India',          2300.00, 'valuables',      'delivered', 'Singapore', 'Delhi'),
  ('CG012', 'FL004', 'Thai Union',            'Restaurant Partners SIN',1900.00,'perishable',     'delivered', 'Bangkok',   'Singapore');

-- Aviation: Crew
INSERT INTO AVIATION.CREW VALUES
  ('CR001', 'Captain Rajesh Malhotra',  'Captain',      'ATPL',  'DEL', 22),
  ('CR002', 'FO Priyanka Sharma',       'First Officer','CPL',   'BOM', 8),
  ('CR003', 'Captain Arjun Pillai',     'Captain',      'ATPL',  'BOM', 18),
  ('CR004', 'FO Sunita Reddy',          'First Officer','CPL',   'DEL', 5),
  ('CR005', 'Captain Michael Wong',     'Captain',      'ATPL',  'SIN', 25),
  ('CR006', 'FO Laura Chen',            'First Officer','CPL',   'SYD', 6),
  ('CR007', 'Anita Mehta',              'Cabin Crew',   'CC',    'DEL', 10),
  ('CR008', 'Rohan Das',                'Cabin Crew',   'CC',    'BOM', 7),
  ('CR009', 'Sarah Greenfield',         'Cabin Crew',   'CC',    'SYD', 4),
  ('CR010', 'Ground Sgt. Vijay Kumar',  'Ground',       'AME',   'DEL', 15);

-- Aviation: Flight Incidents (rich descriptions for Cortex Search)
INSERT INTO AVIATION.FLIGHT_INCIDENTS VALUES
  ('INC001', 'FL002', 'CR001', 'Engine anomaly',        'medium', 
   'During cruise phase at FL350 over Bay of Bengal, the left engine (CFM56-5B) generated an ENG FAULT ECAM message indicating marginal oil pressure fluctuation. Captain Malhotra initiated standard engine monitoring checklist. Oil pressure stabilised within 12 minutes — suspected temporary sensor fault. Flight continued to Singapore with no further anomalies. Aircraft grounded on arrival for full engine borescope inspection by MRO team at SIN. Passengers and crew unaffected. Airworthiness directive raised with maintenance control.', '2024-03-01'),
  ('INC002', 'FL004', 'CR003', 'Turbulence — passenger injury', 'high',
   'Encountered severe clear air turbulence (CAT) at FL320 approximately 200nm east of Bangkok. Sudden onset — seat belt sign had been off for 45 minutes after a clear weather radar picture. One passenger (elderly female, 72) sustained a fractured wrist after being thrown against overhead locker. Cabin crew member Anita Mehta also reported soft tissue neck injury. Emergency medical assistance coordinated with Bangkok ATC for priority landing. Both individuals transported to hospital on arrival. Incident reported to DGCA under Mandatory Occurrence Reporting (MOR) framework. Crew counselling provided. Revised turbulence avoidance procedures under review.', '2024-03-02'),
  ('INC003', 'FL005', 'CR004', 'Ground delay — ATC slot',  'low',
   'Flight 6E-311 DEL-JAI experienced a 90-minute ground delay due to ATC slot restrictions at Indira Gandhi International Airport during the peak morning banking period. Aircraft was fully loaded and ready for departure at scheduled time. Crew completed extended holding checklist. Passengers provided with refreshments and updates. On-time performance impact logged. No safety concerns. Delay attributed to congestion from multiple international arrivals. Coordination with DIAL (Delhi International Airport) operations recommended to review slot allocation protocols during peak windows.', '2024-03-03'),
  ('INC004', 'FL007', 'CR005', 'Bird strike on departure', 'medium',
   'During rotation on Runway 27R at CSIA Mumbai, the aircraft sustained a confirmed bird strike on the starboard engine intake. EFAS warning activated immediately post-rotation. Captain Wong declared PAN-PAN to ATC and requested return to Mumbai. Aircraft circled overhead to reduce fuel load before precautionary landing. Post-landing engine inspection revealed minor fan blade damage on Engine 2 — assessed as within serviceable limits by qualified AME. Flight delayed by 6 hours pending engineering sign-off. No passenger or crew injuries. Occurrence reported to AAIB. Bird strike hazard management report filed with airport operations.', '2024-03-04'),
  ('INC005', 'FL010', 'CR001', 'Pressurisation warning',  'high',
   'Approximately 2 hours into flight from DEL to CGK, the aircraft experienced a CABIN PRESSURE warning at FL380. Crew immediately initiated emergency descent to FL100 as per QRH. Oxygen masks deployed in cabin. Subsequent investigation determined the bleed air valve on engine 1 had partially failed causing gradual pressure loss. Crew performance during the emergency was exemplary — descent completed within 4 minutes. Aircraft diverted to VABB Mumbai for engineering assessment. No passenger injuries — 4 passengers treated for ear discomfort. DGCA incident report filed. All 180 passengers accommodated at Mumbai with next available flights. Corrective maintenance completed; full pressurisation test passed before release to service.', '2024-03-05'),
  ('INC006', 'FL011', 'CR002', 'Wildlife on runway',      'low',
   'Before departure from DEL on runway 10/28, a feral dog was sighted on the runway threshold by the first officer during pre-takeoff checks. Captain Malhotra held short of the runway and immediately notified ATC. Airport emergency services deployed to clear the runway. 12-minute delay resulted. No damage or injury. This is the third wildlife incursion recorded at DEL in the past 30 days. Formal report submitted to DGCA airport safety directorate recommending enhanced perimeter fencing review and increased wildlife patrol frequency especially during early morning operations.', '2024-03-06'),
  ('INC007', 'FL014', 'CR003', 'Technical — aircraft AOG', 'medium',
   'Flight 6E-009 BOM-DEL cancelled following discovery of a hydraulic leak in the nose gear bay during pre-flight checks. Ground engineer Vijay Kumar identified a fractured hydraulic line fitting during walk-around. Aircraft declared AOG (Aircraft on Ground). 156 passengers rebooked on subsequent services. Hydraulic component replaced and system pressure-tested by certified AME over 4 hours. Aircraft returned to service for evening operations. Cause attributed to micro-fatigue cracking — likely related to the aircraft''s age and recent heavy utilisation cycle. Fleet-wide precautionary inspection of the same component initiated across all 737-800 aircraft in the IndiGo fleet.', '2024-03-08'),
  ('INC008', 'FL003', 'CR006', 'Inflight medical emergency', 'medium',
   'A 58-year-old male passenger reported severe chest pains and shortness of breath approximately 4 hours into the DEL-SYD ultra-long sector. Cabin crew Sarah Greenfield and First Officer Laura Chen (medically trained) administered supplemental oxygen and aspirin from the aircraft medical kit. A doctor travelling as a passenger assisted with assessment and suspected NSTEMI (heart attack). Captain maintained routing to Sydney as nearest suitable major medical facility with cardiology capability. ACARS relay to airline medical desk confirmed management plan. Paramedics met the aircraft on arrival. Patient admitted to Royal Prince Alfred Hospital. Recovery reported satisfactory. In-flight medical response praised by hospital team.', '2024-03-02');
