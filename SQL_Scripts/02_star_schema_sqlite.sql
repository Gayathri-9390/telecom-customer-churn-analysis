
-- ============================================================
-- 1. CLEANUP (Allows safe re-execution)
-- ============================================================

DROP TABLE IF EXISTS fact_churn;
DROP TABLE IF EXISTS dim_payment;
DROP TABLE IF EXISTS dim_service;
DROP TABLE IF EXISTS dim_contract;
DROP TABLE IF EXISTS dim_customer;


-- ============================================================
-- 2. CUSTOMER DIMENSION
-- ============================================================

CREATE TABLE dim_customer (

    customer_key INTEGER PRIMARY KEY AUTOINCREMENT,
    customer_id VARCHAR(20) NOT NULL,

    gender VARCHAR(10),
    senior_citizen INTEGER,
    partner VARCHAR(10),
    dependents VARCHAR(10),

    tenure_months INTEGER,
    tenure_group VARCHAR(20),

    UNIQUE (customer_id)
);


INSERT INTO dim_customer (
    customer_id,
    gender,
    senior_citizen,
    partner,
    dependents,
    tenure_months,
    tenure_group
)
SELECT
    customer_id,
    gender,
    senior_citizen,
    partner,
    dependents,
    tenure_months,
    tenure_group
FROM staging_churn;


-- ============================================================
-- 3. CONTRACT DIMENSION
-- ============================================================

CREATE TABLE dim_contract (

    contract_key INTEGER PRIMARY KEY AUTOINCREMENT,
    contract_type VARCHAR(30),
    paperless_billing VARCHAR(10),

    UNIQUE (contract_type, paperless_billing)
);


INSERT INTO dim_contract (
    contract_type,
    paperless_billing
)
SELECT DISTINCT
    contract_type,
    paperless_billing
FROM staging_churn;


-- ============================================================
-- 4. SERVICE DIMENSION
-- ============================================================

CREATE TABLE dim_service (

    service_key INTEGER PRIMARY KEY AUTOINCREMENT,

    phone_service VARCHAR(10),
    multiple_lines VARCHAR(30),
    internet_service VARCHAR(20),
    online_security VARCHAR(30),
    online_backup VARCHAR(30),
    device_protection VARCHAR(30),
    tech_support VARCHAR(30),
    streaming_tv VARCHAR(30),
    streaming_movies VARCHAR(30),

    UNIQUE (
        phone_service,
        multiple_lines,
        internet_service,
        online_security,
        online_backup,
        device_protection,
        tech_support,
        streaming_tv,
        streaming_movies
    )
);


INSERT INTO dim_service (
    phone_service,
    multiple_lines,
    internet_service,
    online_security,
    online_backup,
    device_protection,
    tech_support,
    streaming_tv,
    streaming_movies
)
SELECT DISTINCT
    phone_service,
    multiple_lines,
    internet_service,
    online_security,
    online_backup,
    device_protection,
    tech_support,
    streaming_tv,
    streaming_movies
FROM staging_churn;


-- ============================================================
-- 5. PAYMENT DIMENSION
-- ============================================================

CREATE TABLE dim_payment (

    payment_key INTEGER PRIMARY KEY AUTOINCREMENT,
    payment_method VARCHAR(50),

    UNIQUE (payment_method)
);


INSERT INTO dim_payment (
    payment_method
)
SELECT DISTINCT
    payment_method
FROM staging_churn;


-- ============================================================
-- 6. CUSTOMER CHURN FACT TABLE
-- ============================================================

CREATE TABLE fact_churn (

    customer_key INTEGER NOT NULL,
    contract_key INTEGER NOT NULL,
    service_key INTEGER NOT NULL,
    payment_key INTEGER NOT NULL,

    monthly_charges DECIMAL(10,2),
    total_charges DECIMAL(10,2),

    churn VARCHAR(10),

    PRIMARY KEY (customer_key),

    FOREIGN KEY (customer_key)
        REFERENCES dim_customer(customer_key),

    FOREIGN KEY (contract_key)
        REFERENCES dim_contract(contract_key),

    FOREIGN KEY (service_key)
        REFERENCES dim_service(service_key),

    FOREIGN KEY (payment_key)
        REFERENCES dim_payment(payment_key)
);


-- ============================================================
-- 7. INSERT DATA INTO FACT TABLE
-- ============================================================

INSERT INTO fact_churn (
    customer_key,
    contract_key,
    service_key,
    payment_key,
    monthly_charges,
    total_charges,
    churn
)

SELECT
    dc.customer_key,
    dct.contract_key,
    ds.service_key,
    dp.payment_key,
    s.monthly_charges,
    s.total_charges,
    s.churn

FROM staging_churn AS s

JOIN dim_customer AS dc
    ON s.customer_id = dc.customer_id

JOIN dim_contract AS dct
    ON s.contract_type = dct.contract_type
    AND s.paperless_billing = dct.paperless_billing

JOIN dim_service AS ds
    ON s.phone_service = ds.phone_service
    AND s.multiple_lines = ds.multiple_lines
    AND s.internet_service = ds.internet_service
    AND s.online_security = ds.online_security
    AND s.online_backup = ds.online_backup
    AND s.device_protection = ds.device_protection
    AND s.tech_support = ds.tech_support
    AND s.streaming_tv = ds.streaming_tv
    AND s.streaming_movies = ds.streaming_movies

JOIN dim_payment AS dp
    ON s.payment_method = dp.payment_method;


-- ============================================================
-- 8. VALIDATION
-- ============================================================

SELECT COUNT(*) AS total_customers
FROM dim_customer;

SELECT COUNT(*) AS total_contract_combinations
FROM dim_contract;

SELECT COUNT(*) AS total_service_combinations
FROM dim_service;

SELECT COUNT(*) AS total_payment_methods
FROM dim_payment;

SELECT COUNT(*) AS total_fact_records
FROM fact_churn;

SELECT *
FROM fact_churn
LIMIT 5;
