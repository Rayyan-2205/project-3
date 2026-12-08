# SQL Analysis Report
## Financial Friction Observatory

### 1. Introduction

After cleaning the dataset and loading it into MySQL, SQL was used to investigate complaint patterns and answer business questions.

The analysis focused on annual and monthly complaint trends, common issues, company response performance, processing delays, and changes in complaint categories over time.

The main purpose was to understand the data from a business perspective and identify patterns that could be useful for further analysis.

### 2. Database Overview

The cleaned dataset was imported into the `financial_friction_observatory` database.

The main table used for the analysis was `complaints`.

| Description | Details |
|---|---|
| Database | financial_friction_observatory |
| Table | complaints |
| Total records | 186,889 |
| Total columns | 15 |
| Unique complaint IDs | 186,889 |
| Date range | January 2023 – December 2025 |

The database was validated after importing. The total number of records matched the cleaned dataset, and all complaint IDs were unique.

### 3. Annual Complaint Trends

The first analysis focused on the number of complaints received each year.

| Year | Complaints |
|---|---:|
| 2023 | 49,873 |
| 2024 | 52,821 |
| 2025 | 84,195 |
| **Total** | **186,889** |

The number of complaints increased in both years.

- 2024 recorded a 5.91% increase compared with 2023.
- 2025 recorded a much larger increase of 59.40% compared with 2024.

The increase in 2025 was particularly noticeable and became an important point for further investigation.

### 4. Most Common Complaint Issues

The next analysis identified the five most frequently reported issues.

| Issue | Complaints |
|---|---:|
| Managing an account | 103,749 |
| Closing an account | 24,376 |
| Problem with a lender or other company charging your account | 22,082 |
| Problem caused by your funds being low | 18,776 |
| Opening an account | 16,692 |

Managing an account was the most common issue, representing approximately 55.51% of all complaints.

The top five issues accounted for approximately 99.35% of the dataset.

This shows that most complaints were concentrated around a small number of account-related problems.

### 5. Companies with the Highest Complaint Volume

The top ten companies were identified based on their total complaint counts.

| Company | Complaints |
|---|---:|
| Wells Fargo & Company | 24,903 |
| JPMorgan Chase & Co. | 22,108 |
| Bank of America, National Association | 17,807 |
| Navy Federal Credit Union | 14,741 |
| Capital One Financial Corporation | 11,825 |
| Chime Financial Inc | 10,777 |
| Citibank, N.A. | 8,769 |
| Block, Inc. | 5,332 |
| U.S. Bancorp | 4,919 |
| Truist Financial Corporation | 4,851 |

Wells Fargo recorded the highest number of complaints, followed by JPMorgan Chase and Bank of America.

However, complaint counts alone do not indicate the quality of a company's service. Companies with larger customer bases may naturally receive more complaints. Customer-base information would be needed to calculate meaningful complaint rates.

### 6. Monthly Complaint Trends

Monthly complaint counts were calculated to understand how complaint volume changed over time.

One major observation was the unusually high complaint volume in January 2025.

| Month | Complaints |
|---|---:|
| January 2023 | 6,395 |
| January 2024 | 4,032 |
| January 2025 | 18,367 |

January 2025 recorded a much higher number of complaints than the same month in the previous two years.

This unusual increase was already investigated further during the Python analysis.

The monthly results were also validated against the annual totals. The monthly counts added up exactly to the annual complaint counts for all three years.

### 7. Company Response Performance

This analysis focused on companies with at least 100 complaints and calculated the percentage of complaints marked as receiving an untimely response.

The calculation used conditional aggregation with `CASE WHEN`.

Some of the highest percentages were:

| Company | Total complaints | Untimely complaints | Untimely % |
|---|---:|---:|---:|
| Novo Platform Inc. | 105 | 79 | 75.24% |
| Relay Financial (US), Corp. | 156 | 48 | 30.77% |
| Valley National Bancorp | 113 | 12 | 10.62% |
| Robinhood Markets Inc. | 1,163 | 122 | 10.49% |
| TransferWise Ltd | 291 | 25 | 8.59% |

Novo Platform Inc. had the highest untimely response percentage among the companies meeting the minimum complaint threshold.

However, some companies had relatively small complaint volumes. These percentages should be treated as investigation leads rather than proof of poor service.

### 8. Timely Response vs. Company Response Category

A cross-tabulation was performed using `timely_response` and `company_response_to_consumer`.

The analysis showed that these two columns represent different aspects of complaint handling.

Among complaints marked as receiving an untimely response:

| Company response category | Complaints |
|---|---:|
| Closed with explanation | 1,026 |
| Closed with monetary relief | 181 |
| Closed with non-monetary relief | 49 |
| Untimely response | 117 |
| **Total** | **1,373** |

This finding shows that a complaint can receive an untimely response indicator while still having a response category describing how the company eventually closed the complaint.

Therefore, these two columns should not be treated as interchangeable.

### 9. Processing Delay by Submission Channel

The average time between receiving a complaint and sending it to the company was calculated for each submission channel.

The calculation used `TIMESTAMPDIFF()` with seconds to preserve fractional hours before calculating the average.

| Submission channel | Complaints | Average processing time |
|---|---:|---:|
| Referral | 11,894 | 69.04 hours |
| Phone | 11,749 | 62.08 hours |
| Postal mail | 1,480 | 40.90 hours |
| Web | 161,766 | 18.90 hours |

Referral complaints had the highest average processing time, while web complaints had the lowest.

Web submissions also represented approximately 86.56% of all complaints.

This analysis measures the time taken to send a complaint to the company. It does not measure the time taken to resolve the complaint.

### 10. Top Complaint Issues by Year

Window functions were used to identify the three most common complaint issues for each year.

The `RANK()` function was used to rank issues based on their complaint counts within each year.

| Year | Issue | Complaints | Rank |
|---|---|---:|---:|
| 2023 | Managing an account | 28,593 | 1 |
| 2023 | Closing an account | 6,732 | 2 |
| 2023 | Company charging an account | 6,066 | 3 |
| 2024 | Managing an account | 30,197 | 1 |
| 2024 | Closing an account | 7,466 | 2 |
| 2024 | Company charging an account | 6,407 | 3 |
| 2025 | Managing an account | 44,959 | 1 |
| 2025 | Funds being low | 11,939 | 2 |
| 2025 | Closing an account | 10,178 | 3 |

Managing an account remained the most common complaint issue throughout all three years.

However, complaints caused by funds being low became much more prominent in 2025. This issue moved from fifth place in 2023 and 2024 to second place in 2025.

### 11. Year-over-Year Growth Analysis

The `LAG()` window function was used to compare each year's complaint volume with the previous year.

| Year | Complaints | Previous year | Difference | Growth |
|---|---:|---:|---:|---:|
| 2023 | 49,873 | — | — | — |
| 2024 | 52,821 | 49,873 | 2,948 | 5.91% |
| 2025 | 84,195 | 52,821 | 31,374 | 59.40% |

The analysis confirmed that complaint volume increased by 31,374 in 2025 compared with 2024.

The growth percentage also shows that the increase in 2025 was much larger than the increase in 2024.

### 12. Complaint Share by Issue

A windowed `SUM()` function was used to calculate the percentage of yearly complaints represented by each issue.

This made it possible to compare the importance of an issue relative to the total complaint volume in each year.

| Issue | 2023 | 2024 | 2025 |
|---|---:|---:|---:|
| Managing an account | 57.33% | 57.17% | 53.40% |
| Funds being low | 6.63% | 6.68% | 14.18% |
| Closing an account | 13.50% | 14.13% | 12.09% |

The most noticeable change was in complaints related to funds being low.

Their share increased from 6.63% in 2023 to 14.18% in 2025.

This suggests that the issue became a much larger part of the overall complaint landscape in 2025.

### 13. Relief Percentage by Complaint Issue

The final investigation calculated the percentage of complaints that received either monetary or non-monetary relief.

Only issue categories with at least 1,000 complaints were included.

| Issue | Total complaints | Relief complaints | Relief % |
|---|---:|---:|---:|
| Closing an account | 24,376 | 4,870 | 19.98% |
| Company charging an account | 22,082 | 4,228 | 19.15% |
| Opening an account | 16,692 | 3,189 | 19.10% |
| Managing an account | 103,749 | 19,646 | 18.94% |
| Funds being low | 18,776 | 2,700 | 14.38% |

Closing an account had the highest relief percentage among these five major issues.

However, managing an account had the highest number of relief complaints because it also had the largest complaint volume.

These categories describe the company's reported response. They do not necessarily indicate that the consumer was satisfied or that the underlying problem was fully resolved.

### 14. SQL Concepts Used

The following SQL concepts and functions were used during the analysis:

- `SELECT`, `WHERE` and `ORDER BY`
- `GROUP BY` and `HAVING`
- Aggregate functions such as `COUNT()`, `SUM()` and `AVG()`
- Conditional aggregation using `CASE WHEN`
- `COALESCE()` and `ROUND()`
- Date functions such as `YEAR()`, `DATE_FORMAT()` and `TIMESTAMPDIFF()`
- Common Table Expressions (CTEs)
- Window functions such as `RANK()`, `LAG()` and `SUM() OVER()`
- `PARTITION BY` and `OVER()`

These concepts helped answer business questions and examine complaint patterns directly from the database.

### 15. Conclusion

The SQL analysis provided a clearer understanding of complaint patterns across checking and savings account products.

The main findings were:

1. Complaint volume increased significantly in 2025.
2. Managing an account was consistently the most common complaint issue.
3. Complaints related to funds being low became much more prominent in 2025.
4. Web was the most frequently used submission channel and had the lowest average processing time.
5. Some companies had considerably higher untimely response percentages than others.
6. The percentage of complaints receiving monetary or non-monetary relief varied across issue categories.

The analysis also helped identify patterns that deserve further investigation, especially the increase in 2025 complaints and the growing share of complaints related to insufficient funds.

SQL completed the database-level investigation. The findings from this stage will be used alongside Python analysis and the upcoming Excel and Power BI work to develop a broader understanding of consumer complaints.