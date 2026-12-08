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

-- Which companies have the highest percentage of untimely responses?
SELECT company,
count(*) AS complaint_count,

SUM(CASE
	WHEN timely_response = 'No' THEN 1
    ELSE 0
END
) AS untimely_complaints,

ROUND(
100 * SUM(CASE
	WHEN timely_response = 'No' THEN 1
    ELSE 0
END
) / count(*), 2
) AS untimely_percentage

FROM complaints
GROUP BY company
HAVING COUNT(*) >= 100
ORDER BY untimely_percentage DESC
LIMIT 10;

-- cross-tabulation
SELECT
    timely_response,
    company_response_to_consumer,
    COUNT(*) AS complaint_count
FROM complaints
GROUP BY
    timely_response,
    company_response_to_consumer
ORDER BY
    timely_response,
    company_response_to_consumer;
    
-- Does the submission channel affect how long it takes for a complaint to be sent to the company?
SELECT
	submitted_via,
    COUNT(*) AS total_complaints,
	AVG(TIMESTAMPDIFF(SECOND, date_received, date_sent_to_company)
    / 3600.0) AS average_hour
FROM complaints
GROUP BY submitted_via
ORDER BY AVG(TIMESTAMPDIFF(HOUR, date_received, date_sent_to_company)) DESC;

-- What are the three most common complaint issues in each year?
WITH issue_each_year AS (
	SELECT 
		YEAR(date_received) AS complaint_year,
		issue,
		COUNT(*) AS complaint_count,
		RANK() OVER(PARTITION BY YEAR(date_received)
					ORDER BY COUNT(*) DESC) AS issue_rank	
                
	FROM complaints
	WHERE issue IS NOT NULL
	GROUP BY
		issue,
		YEAR(date_received)
	ORDER BY
		complaint_year,
		issue_rank
)

SELECT * FROM issue_each_year
WHERE issue_rank <= 3;

-- How much did the total number of complaints increase or decrease each year compared with the previous year?
WITH yearly_complaints AS (SELECT 
	YEAR(date_received) AS year,
	COUNT(*) AS complaint_count
FROM complaints
GROUP BY year)

SELECT 
	year,
    complaint_count,
    LAG(complaint_count) OVER(ORDER BY year) AS previous_year_complaint,
    complaint_count - LAG(complaint_count) OVER(ORDER BY year) AS complaint_difference,
    ROUND(((complaint_count - LAG(complaint_count) OVER(ORDER BY year))
    / LAG(complaint_count) OVER(ORDER BY year)) * 100, 2) AS growth_percentage
from yearly_complaints;

-- What percentage of a year's total complaints does each issue represent?
WITH issue_counts AS (
    SELECT
        YEAR(date_received) AS complaint_year,
        COALESCE(issue, 'Missing issue') AS issue,
        COUNT(*) AS complaint_count
    FROM complaints
    GROUP BY
        YEAR(date_received),
        COALESCE(issue, 'Missing issue')
),

issue_totals AS (
    SELECT
        complaint_year,
        issue,
        complaint_count,

        SUM(complaint_count) OVER (
            PARTITION BY complaint_year
        ) AS yearly_total

    FROM issue_counts
),
ranked_issues AS (SELECT *, 
					ROUND((complaint_count / yearly_total) * 100, 2) AS issue_share_percentage,
					RANK() OVER (
								PARTITION BY complaint_year
								ORDER BY complaint_count DESC
) AS issue_rank
FROM issue_totals)

SELECT * from ranked_issues
WHERE issue_rank <= 3;

-- Which complaint issues have the highest reported relief percentage?
SELECT
    COALESCE(issue, 'Missing issue') AS issue,

    COUNT(*) AS total_complaints,

    SUM(
        CASE
            WHEN company_response_to_consumer IN (
                'Closed with monetary relief',
                'Closed with non-monetary relief'
            )
            THEN 1
            ELSE 0
        END
    ) AS relief_complaints,

    ROUND(
        100.0 * SUM(
            CASE
                WHEN company_response_to_consumer IN (
                    'Closed with monetary relief',
                    'Closed with non-monetary relief'
                )
                THEN 1
                ELSE 0
            END
        ) / COUNT(*),
        2
    ) AS relief_percentage

FROM complaints

GROUP BY COALESCE(issue, 'Missing issue')

HAVING COUNT(*) >= 1000

ORDER BY relief_percentage DESC;
    