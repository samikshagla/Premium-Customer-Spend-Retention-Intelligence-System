# create database churn;
# USE churn;
#------------ create tables-------------------------------------------------------------------------------------------
/*CREATE TABLE customers (
    customer_id VARCHAR(10) PRIMARY KEY,
    card_tier VARCHAR(15),     -- Gold / Platinum / Centurion
    join_date DATE,
    region VARCHAR(30)
);*/
/*CREATE TABLE transactions (
    transaction_id VARCHAR(12) PRIMARY KEY,
    customer_id VARCHAR(10),
    transaction_date DATE,
    amount DECIMAL(10,2),
    merchant_category VARCHAR(30),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);*/
/*
CREATE TABLE rewards_redemption (
    redemption_id VARCHAR(12) PRIMARY KEY,
    customer_id VARCHAR(10),
    redemption_date DATE,
    points_used INT,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);*/
/*
CREATE TABLE offers (
    offer_id VARCHAR(10) PRIMARY KEY,
    customer_id VARCHAR(10),
    offer_type VARCHAR(30),
    redeemed_flag BOOLEAN,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);*/
/*
CREATE TABLE customer_service_interactions (
    interaction_id VARCHAR(12) PRIMARY KEY,
    customer_id VARCHAR(10),
    interaction_date DATE,
    issue_type VARCHAR(50),
    resolution_time INT,   -- minutes
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);*/

#-----------INSERT DATA INTO TABLES-----------------------------------------------------------------------------------
/*
INSERT INTO customers VALUES
('C001','Gold','2022-03-15','North America'),
('C002','Platinum','2021-07-10','Europe'),
('C003','Centurion','2020-01-05','North America'),
('C004','Gold','2023-02-20','Asia'),
('C005','Platinum','2022-11-12','Europe');*/
/*
INSERT INTO transactions VALUES
('T001','C001','2024-01-05',250.00,'Dining'),
('T002','C001','2024-02-10',180.00,'Travel'),
('T003','C002','2024-01-12',1200.00,'Luxury Retail'),
('T004','C002','2024-03-01',950.00,'Travel'),
('T005','C003','2024-01-20',5000.00,'Luxury Travel'),
('T006','C003','2024-03-15',4200.00,'Fine Dining'),
('T007','C004','2024-02-05',300.00,'Online Shopping'),
('T008','C005','2024-01-18',1500.00,'Travel');*/
/*
INSERT INTO rewards_redemption VALUES
('R001','C001','2024-02-28',1200),
('R002','C002','2024-03-05',8000),
('R003','C003','2024-01-30',20000),
('R004','C005','2024-02-12',6000);*/
/*
INSERT INTO offers VALUES
('O001','C001','Dining Cashback',TRUE),
('O002','C002','Travel Upgrade',TRUE),
('O003','C003','Luxury Concierge',FALSE),
('O004','C004','Online Shopping',FALSE),
('O005','C005','Travel Cashback',TRUE);*/
/*
INSERT INTO customer_service_interactions VALUES
('S001','C001','2024-02-15','Billing Query',15),
('S002','C002','2024-03-10','Travel Insurance',20),
('S003','C003','2024-01-25','Card Replacement',45),
('S004','C004','2024-02-20','Reward Points Issue',35);*/
#---------------------Monthly Spend Trend per Customer---------------------------------------------------------------
/*
CREATE OR REPLACE VIEW monthly_customer_spend AS
SELECT
    customer_id,
    DATE_FORMAT(transaction_date, '%Y-%m-01') AS month,
    SUM(amount) AS monthly_spend
FROM transactions
GROUP BY customer_id, month;*/
/*
SELECT * FROM monthly_customer_spend
ORDER BY customer_id, month;*/
#-------------------------Identify Customers with Spend Drop----------------------------------------------------------
/* SELECT
    customer_id,
    MAX(monthly_spend) - MIN(monthly_spend) AS spend_drop
FROM monthly_customer_spend
GROUP BY customer_id
HAVING spend_drop > 200
ORDER BY spend_drop DESC;*/
#-----------------------------------Spend Decline by Card Tier--------------------------------------------------------
/*
SELECT
    c.card_tier,
    COUNT(DISTINCT m.customer_id) AS customers_with_spend_drop,
    AVG(m.monthly_spend) AS avg_monthly_spend
FROM customers c
JOIN monthly_customer_spend m
ON c.customer_id = m.customer_id
GROUP BY c.card_tier
ORDER BY avg_monthly_spend DESC;*/
#----------------------------------Rewards Usage & Spend by Tier-----------------------------------------------------

/*SELECT
    c.card_tier,
    COUNT(DISTINCT r.redemption_id) AS total_redemptions,
    SUM(m.monthly_spend) AS total_spend
FROM customers c
LEFT JOIN rewards_redemption r
    ON c.customer_id = r.customer_id
LEFT JOIN monthly_customer_spend m
    ON c.customer_id = m.customer_id
GROUP BY c.card_tier
ORDER BY total_spend DESC;*/

#--------------------------------Service Interactions by Customer-----------------------------------------------------

/*SELECT
    c.customer_id,
    c.card_tier,
    COUNT(s.interaction_id) AS total_interactions,
    AVG(s.resolution_time) AS avg_resolution_time
FROM customers c
LEFT JOIN customer_service_interactions s
    ON c.customer_id = s.customer_id
GROUP BY c.customer_id, c.card_tier
ORDER BY avg_resolution_time DESC;*/
#---------------------------------customer_retention_features--------------------------------------------------------
/*CREATE OR REPLACE VIEW customer_retention_features AS
SELECT
    c.customer_id,
    c.card_tier,

    -- Spend behavior
    MAX(m.monthly_spend) - MIN(m.monthly_spend) AS spend_drop,

    -- Loyalty behavior
    COUNT(DISTINCT r.redemption_id) AS rewards_redemptions,

    -- Customer experience
    COUNT(DISTINCT s.interaction_id) AS service_interactions,
    AVG(s.resolution_time) AS avg_resolution_time

FROM customers c
LEFT JOIN monthly_customer_spend m
    ON c.customer_id = m.customer_id
LEFT JOIN rewards_redemption r
    ON c.customer_id = r.customer_id
LEFT JOIN customer_service_interactions s
    ON c.customer_id = s.customer_id

GROUP BY c.customer_id, c.card_tier;*/
SELECT * FROM customer_retention_features;




















