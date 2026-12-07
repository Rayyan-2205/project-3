CREATE DATABASE financial_friction_observatory;

SHOW DATABASES;

USE financial_friction_observatory;

CREATE TABLE complaints (
    complaint_id BIGINT PRIMARY KEY,
    date_received DATETIME(6),
    product VARCHAR(100),
    sub_product VARCHAR(150),
    issue VARCHAR(150),
    sub_issue VARCHAR(200),
    company_public_response VARCHAR(255),
    company VARCHAR(255),
    state VARCHAR(10),
    zip_code VARCHAR(5),
    tags VARCHAR(100),
    submitted_via VARCHAR(50),
    date_sent_to_company DATETIME(6),
    company_response_to_consumer VARCHAR(100),
    timely_response VARCHAR(10)
);

DESCRIBE complaints;

ALTER TABLE complaints
MODIFY COLUMN state VARCHAR(50) NULL;

DESCRIBE complaints;

SELECT COUNT(*) AS existing_rows
FROM complaints;

SELECT * 
FROM complaints;

SELECT COUNT(*) AS total_records
FROM complaints;

SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT complaint_id) AS unique_complaints,
    MIN(date_received) AS first_complaint,
    MAX(date_received) AS last_complaint
FROM complaints;

-- How many complaints were received in each year
SELECT YEAR(date_received) AS year,
COUNT(*) 
FROM complaints
GROUP BY year 
ORDER BY year ASC;

-- What are the five most frequently reported issues?
SELECT issue, 
COUNT(*) AS most_frequently_reported_issue
FROM complaints
GROUP BY issue
ORDER BY most_frequently_reported_issue DESC
LIMIT 5;

-- Which companies receive the most complaints?
SELECT company,
COUNT(*) AS complaint_count
FROM complaints
GROUP BY company
ORDER BY complaint_count DESC
LIMIT 10;

-- How many complaints were received in each month, across all three years?
SELECT DATE_FORMAT(date_received, '%Y-%m') AS period,
COUNT(*) AS complaint_count
FROM complaints
GROUP BY period
ORDER BY period;

