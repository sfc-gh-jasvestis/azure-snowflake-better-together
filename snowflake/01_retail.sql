-- =============================================================================
-- Snowflake + Azure APJ Demo
-- File: 01_retail.sql
-- Run after: 00_setup.sql
-- =============================================================================
USE DATABASE SNOWFLAKE_AZURE_DEMO;
USE WAREHOUSE AZURE_DEMO_WH;

-- =============================================================================
-- SECTION 3: RETAIL SCHEMA — Coles + Domino's
-- =============================================================================

USE SCHEMA RETAIL;

CREATE OR REPLACE TABLE RETAIL.STORES (
    store_id        VARCHAR(10)    PRIMARY KEY,
    store_name      VARCHAR(100)   NOT NULL,
    city            VARCHAR(50)    NOT NULL,
    country         VARCHAR(50)    NOT NULL,
    store_type      VARCHAR(20)    NOT NULL COMMENT 'supermarket / QSR',
    region          VARCHAR(50)
);

CREATE OR REPLACE TABLE RETAIL.PRODUCTS (
    product_id      VARCHAR(10)    PRIMARY KEY,
    product_name    VARCHAR(100)   NOT NULL,
    category        VARCHAR(50)    NOT NULL,
    subcategory     VARCHAR(50),
    unit_price      NUMBER(10,2)   NOT NULL,
    supplier        VARCHAR(100)
);

CREATE OR REPLACE TABLE RETAIL.CUSTOMERS (
    customer_id     VARCHAR(10)    PRIMARY KEY,
    customer_name   VARCHAR(100)   NOT NULL,
    email           VARCHAR(150),
    loyalty_tier    VARCHAR(20)    COMMENT 'Bronze / Silver / Gold / Platinum',
    signup_date     DATE,
    preferred_store_id VARCHAR(10) REFERENCES RETAIL.STORES(store_id)
);

CREATE OR REPLACE TABLE RETAIL.TRANSACTIONS (
    txn_id          VARCHAR(15)    PRIMARY KEY,
    store_id        VARCHAR(10)    REFERENCES RETAIL.STORES(store_id),
    customer_id     VARCHAR(10)    REFERENCES RETAIL.CUSTOMERS(customer_id),
    product_id      VARCHAR(10)    REFERENCES RETAIL.PRODUCTS(product_id),
    quantity        INT            NOT NULL,
    amount          NUMBER(10,2)   NOT NULL,
    txn_date        TIMESTAMP      NOT NULL,
    channel         VARCHAR(20)    COMMENT 'in-store / online / app'
);

CREATE OR REPLACE TABLE RETAIL.CUSTOMER_FEEDBACK (
    feedback_id     VARCHAR(10)    PRIMARY KEY,
    customer_id     VARCHAR(10)    REFERENCES RETAIL.CUSTOMERS(customer_id),
    store_id        VARCHAR(10)    REFERENCES RETAIL.STORES(store_id),
    feedback_text   VARCHAR(2000)  NOT NULL,
    rating          INT            NOT NULL COMMENT '1-5 scale',
    feedback_date   DATE
);

-- Retail: Stores (AU/NZ)
INSERT INTO RETAIL.STORES VALUES
  ('ST001', 'Coles Westfield Sydney',         'Sydney',     'Australia', 'supermarket', 'NSW'),
  ('ST002', 'Coles Melbourne Central',         'Melbourne',  'Australia', 'supermarket', 'VIC'),
  ('ST003', 'Coles Brisbane CBD',              'Brisbane',   'Australia', 'supermarket', 'QLD'),
  ('ST004', 'Coles Perth Carousel',            'Perth',      'Australia', 'supermarket', 'WA'),
  ('ST005', 'Coles Auckland City',             'Auckland',   'New Zealand','supermarket','NZ North'),
  ('ST006', 'Domino''s George St Sydney',      'Sydney',     'Australia', 'QSR',         'NSW'),
  ('ST007', 'Domino''s Collins St Melbourne',  'Melbourne',  'Australia', 'QSR',         'VIC'),
  ('ST008', 'Domino''s Queen St Brisbane',     'Brisbane',   'Australia', 'QSR',         'QLD'),
  ('ST009', 'Coles Adelaide Rundle Mall',      'Adelaide',   'Australia', 'supermarket', 'SA'),
  ('ST010', 'Domino''s Wellington CBD',        'Wellington', 'New Zealand','QSR',        'NZ South');

-- Retail: Products
INSERT INTO RETAIL.PRODUCTS VALUES
  ('P001', 'Full Cream Milk 2L',       'Dairy',    'Milk',        2.80, 'Norco Co-operative'),
  ('P002', 'Free Range Eggs 12pk',     'Dairy',    'Eggs',        6.50, 'Eco Eggs Australia'),
  ('P003', 'Coles Sourdough Bread',    'Bakery',   'Bread',       3.40, 'Coles Bakery'),
  ('P004', 'Beef Mince 500g',          'Meat',     'Beef',        9.00, 'JBS Australia'),
  ('P005', 'Atlantic Salmon Fillet',   'Seafood',  'Fish',       16.00, 'Huon Aquaculture'),
  ('P006', 'Broccoli Head',            'Produce',  'Vegetables',  2.20, 'Fresh Direct Farms'),
  ('P007', 'Doritos 200g',             'Snacks',   'Chips',       4.50, 'Smiths Snackfood'),
  ('P008', 'Coca-Cola 1.25L',          'Beverages','Soft Drink',  3.10, 'Coca-Cola Australia'),
  ('P009', 'Domino''s Margherita Lg',  'Pizza',    'Classic',    14.95, 'Domino''s Kitchen'),
  ('P010', 'Domino''s Pepperoni Lg',   'Pizza',    'Meat',       16.95, 'Domino''s Kitchen'),
  ('P011', 'Domino''s Garlic Bread',   'Sides',    'Bread',       5.95, 'Domino''s Kitchen'),
  ('P012', 'Greek Yoghurt 500g',       'Dairy',    'Yoghurt',     4.20, 'Chobani Australia'),
  ('P013', 'Chicken Breast 1kg',       'Meat',     'Chicken',    12.00, 'Inghams Enterprises'),
  ('P014', 'Penne Pasta 500g',         'Pantry',   'Pasta',       2.50, 'San Remo'),
  ('P015', 'Olive Oil Extra Virgin 750ml','Pantry','Oil',         12.00, 'Red Island');

-- Retail: Customers
INSERT INTO RETAIL.CUSTOMERS VALUES
  ('C001', 'Liam Nguyen',      'liam.nguyen@email.com.au',    'Gold',     '2019-03-15', 'ST001'),
  ('C002', 'Sophie Mitchell',  'sophie.m@gmail.com',          'Platinum', '2017-08-22', 'ST002'),
  ('C003', 'Aroha Te Awa',     'aroha.teawa@xtra.co.nz',      'Silver',   '2021-01-10', 'ST005'),
  ('C004', 'James Kowalski',   'jkowalski@outlook.com',       'Bronze',   '2023-06-05', 'ST003'),
  ('C005', 'Priya Sharma',     'priya.sharma@hotmail.com',    'Gold',     '2018-11-30', 'ST001'),
  ('C006', 'William Chen',     'wchen@company.com.au',        'Platinum', '2016-04-18', 'ST002'),
  ('C007', 'Emma Thompson',    'emma.t@bigpond.com',          'Silver',   '2022-09-14', 'ST006'),
  ('C008', 'Oliver Davis',     'odavis@icloud.com',           'Gold',     '2020-07-20', 'ST007'),
  ('C009', 'Isla Brown',       'isla.brown@gmail.com',        'Bronze',   '2024-02-01', 'ST004'),
  ('C010', 'Ravi Patel',       'ravi.patel@gmail.com',        'Silver',   '2021-12-12', 'ST009');

-- Retail: Transactions
INSERT INTO RETAIL.TRANSACTIONS VALUES
  ('TXN-001', 'ST001', 'C001', 'P001', 2, 5.60,  '2024-03-01 09:15:00', 'in-store'),
  ('TXN-002', 'ST001', 'C001', 'P004', 1, 9.00,  '2024-03-01 09:15:00', 'in-store'),
  ('TXN-003', 'ST002', 'C002', 'P005', 1, 16.00, '2024-03-01 11:30:00', 'online'),
  ('TXN-004', 'ST002', 'C002', 'P012', 2, 8.40,  '2024-03-01 11:30:00', 'online'),
  ('TXN-005', 'ST005', 'C003', 'P003', 1, 3.40,  '2024-03-02 08:00:00', 'app'),
  ('TXN-006', 'ST005', 'C003', 'P008', 1, 3.10,  '2024-03-02 08:00:00', 'app'),
  ('TXN-007', 'ST003', 'C004', 'P007', 3, 13.50, '2024-03-02 14:45:00', 'in-store'),
  ('TXN-008', 'ST001', 'C005', 'P013', 2, 24.00, '2024-03-03 17:20:00', 'in-store'),
  ('TXN-009', 'ST001', 'C005', 'P014', 3, 7.50,  '2024-03-03 17:20:00', 'in-store'),
  ('TXN-010', 'ST002', 'C006', 'P015', 1, 12.00, '2024-03-04 10:00:00', 'online'),
  ('TXN-011', 'ST006', 'C007', 'P009', 1, 14.95, '2024-03-04 19:30:00', 'app'),
  ('TXN-012', 'ST006', 'C007', 'P011', 2, 11.90, '2024-03-04 19:30:00', 'app'),
  ('TXN-013', 'ST007', 'C008', 'P010', 1, 16.95, '2024-03-05 12:15:00', 'in-store'),
  ('TXN-014', 'ST004', 'C009', 'P002', 1, 6.50,  '2024-03-05 08:30:00', 'app'),
  ('TXN-015', 'ST009', 'C010', 'P006', 2, 4.40,  '2024-03-06 16:00:00', 'in-store'),
  ('TXN-016', 'ST001', 'C001', 'P003', 2, 6.80,  '2024-03-06 09:00:00', 'in-store'),
  ('TXN-017', 'ST002', 'C002', 'P007', 1, 4.50,  '2024-03-07 13:00:00', 'online'),
  ('TXN-018', 'ST006', 'C007', 'P009', 2, 29.90, '2024-03-07 20:00:00', 'app'),
  ('TXN-019', 'ST003', 'C004', 'P004', 1, 9.00,  '2024-03-08 18:30:00', 'in-store'),
  ('TXN-020', 'ST005', 'C003', 'P001', 2, 5.60,  '2024-03-08 09:45:00', 'app'),
  ('TXN-021', 'ST001', 'C005', 'P005', 1, 16.00, '2024-03-09 11:10:00', 'in-store'),
  ('TXN-022', 'ST007', 'C008', 'P011', 1, 5.95,  '2024-03-09 18:45:00', 'in-store'),
  ('TXN-023', 'ST009', 'C010', 'P013', 1, 12.00, '2024-03-10 09:20:00', 'in-store'),
  ('TXN-024', 'ST004', 'C009', 'P008', 3, 9.30,  '2024-03-10 15:30:00', 'app');

-- Retail: Customer Feedback (rich text for Cortex Search)
INSERT INTO RETAIL.CUSTOMER_FEEDBACK VALUES
  ('FB001', 'C001', 'ST001', 'The sourdough bread was stale and had mould on it when I opened the packet at home. Very disappointed — I had to throw it out and the expiry date showed 3 days remaining. Staff were unhelpful when I returned it.', 1, '2024-03-02'),
  ('FB002', 'C002', 'ST002', 'Absolutely love the Melbourne Central store. The fresh salmon was beautifully presented and the self-checkout lanes were fast. The staff member in the deli section was very knowledgeable. Will definitely return!', 5, '2024-03-02'),
  ('FB003', 'C003', 'ST005', 'My online order arrived with damaged goods — the milk container was cracked and leaked all over the other groceries. The eggs were broken too. I expect better from Coles. Please review your packing process.', 2, '2024-03-03'),
  ('FB004', 'C004', 'ST003', 'The chips I purchased tasted stale and out of date even though the packet showed a valid date. I noticed several other products on the shelf looked old and dusty. Stock rotation needs improvement urgently.', 2, '2024-03-03'),
  ('FB005', 'C005', 'ST001', 'Exceptional experience as always at Westfield Sydney. The chicken breast was fresh and well-priced. The store is always clean and well-organised. The loyalty rewards on the app are a great benefit — earned extra points this visit.', 5, '2024-03-04'),
  ('FB006', 'C006', 'ST002', 'I waited over 20 minutes in the checkout queue with only 2 registers open despite the store being very busy. This is a recurring issue at this location. More staff should be rostered during peak hours. Otherwise the store is fine.', 3, '2024-03-05'),
  ('FB007', 'C007', 'ST006', 'Domino''s George St is amazing — the Margherita pizza was perfectly cooked, delivered in under 30 minutes and still hot. The app ordering experience is seamless. Best pizza I''ve had in a while!', 5, '2024-03-05'),
  ('FB008', 'C008', 'ST007', 'The Pepperoni pizza was undercooked in the middle — the dough was raw and doughy. I called the store and they offered a replacement but I had to wait another 45 minutes. Disappointing for a Friday night order.', 1, '2024-03-06'),
  ('FB009', 'C009', 'ST004', 'Good store overall but the product quality of the eggs was poor this week — several cracked eggs in the dozen pack. Also the free range labelling seemed misleading compared to what I''ve read about the farm conditions. Hoping for improvement.', 2, '2024-03-06'),
  ('FB010', 'C010', 'ST009', 'The Adelaide store has improved significantly with the recent renovation. The produce section is now much better laid out and the broccoli and vegetables look very fresh. Staff were friendly and helpful. Much better than 6 months ago.', 4, '2024-03-07'),
  ('FB011', 'C001', 'ST001', 'Great service from the pharmacy team today. They helped me find an alternative product when my usual brand was out of stock and even checked if another store had it available for pickup. That''s outstanding customer care.', 5, '2024-03-08'),
  ('FB012', 'C002', 'ST002', 'The online delivery substitution policy is very frustrating. I ordered Greek yoghurt and received a plain yoghurt substitute at a higher price without any notification. I was charged more for something I didn''t want.', 2, '2024-03-09'),
  ('FB013', 'C004', 'ST003', 'Store was very messy today — trolleys blocking aisles, spills near the deli not cleaned up for a long time. Safety hazard. I nearly slipped near the seafood display. Please ensure better housekeeping standards are maintained.', 1, '2024-03-10'),
  ('FB014', 'C005', 'ST001', 'Love the new Coles app updates — being able to scan and go makes the shopping experience so much faster. The AI-powered shopping list suggestions are surprisingly accurate based on my purchase history. Very innovative!', 5, '2024-03-10'),
  ('FB015', 'C007', 'ST006', 'The garlic bread side order was cold and hard when it arrived with my pizza delivery. Clearly it was sitting for a while before dispatch. For the price charged, the quality should be much better. Won''t order sides again.', 2, '2024-03-11');
