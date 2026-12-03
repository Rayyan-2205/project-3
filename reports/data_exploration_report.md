# Data Exploration Report
## Financial Friction Observatory

### 1. Introduction

Before starting the cleaning and analysis process, I performed an initial inspection of the CFPB Consumer Complaint Database.

The purpose of this stage was to understand the structure of the dataset, check its quality, identify missing values and duplicates, and find any issues that might affect later analysis.

The dataset contains complaints related to checking and savings accounts received between January 2023 and December 2025.

### 2. Dataset Overview

After combining the three yearly CSV files, the dataset contained:

| Description | Result |
|---|---:|
| Total records | 186,889 |
| Total columns | 15 |
| Unique Complaint IDs | 186,889 |
| Exact duplicate rows | 0 |

The dataset contains information about the complaint date, product, issue, sub-issue, company, state, ZIP code, submission channel and company response.

The three source files contained:

| Year | Records |
|---|---:|
| 2023 | 49,873 |
| 2024 | 52,821 |
| 2025 | 84,195 |
| **Total** | **186,889** |

### 3. Missing Value Analysis

I checked every column for missing values.

The following columns contained missing values:

| Column | Missing values |
|---|---:|
| Sub-product | 5 |
| Issue | 5 |
| Sub-issue | 122 |
| Company public response | 92,984 |
| State | 1,654 |
| Tags | 155,015 |

The remaining columns did not contain missing values.

A few observations from this check:

- Almost half of the records did not contain a company public response.
- Tags were missing in approximately 82.95% of records.
- State information was missing in 1,654 records.
- The number of missing sub-issues was relatively small.

Missing values will not be removed automatically. Each column needs to be considered separately before making a cleaning decision.

For example, a missing Tags value does not necessarily mean that the consumer does not belong to any specific group. It may simply mean that no tag was provided.

### 4. Duplicate Record Analysis

I checked for exact duplicate rows and duplicate Complaint IDs.

The results showed:

- Exact duplicate rows: 0
- Unique Complaint IDs: 186,889
- Total records: 186,889

Every complaint had a unique Complaint ID.

Based on these checks, there was no need to remove duplicate records.

### 5. Date Column Analysis

I inspected the two date columns to understand their date ranges and check for invalid values.

**Date received**

| Description | Result |
|---|---|
| Earliest date | January 1, 2023 |
| Latest date | December 31, 2025 |
| Invalid dates | 0 |

The received dates covered the complete period selected for this project.

**Date sent to company**

| Description | Result |
|---|---|
| Earliest date | January 1, 2023 |
| Latest date | August 18, 2026 |
| Invalid dates | 0 |

One thing I noticed was that some complaints were sent to companies after the December 2025 end date.

This does not necessarily indicate incorrect data because the project scope is based on the date the complaint was received, not the date it was sent to the company.

### 6. Processing Delay Analysis

I calculated the number of days between the date a complaint was received and the date it was sent to the company.

The calculation showed:

| Description | Result |
|---|---:|
| Average processing delay | 0.97 days |
| Median processing delay | 0 days |
| Maximum processing delay | 269 days |
| Negative delays | 0 |
| Delays above 7 days | 5,830 |
| Delays above 30 days | 2,067 |

Most complaints were sent to companies within the same calendar day.

However, a smaller number of complaints had much longer processing delays.

The 2,067 complaints with delays above 30 days accounted for approximately 1.11% of all records.

These cases may need further investigation during the analysis stage.

*Note: The delay calculation used whole elapsed days from the Pandas timedelta value.*

### 7. Product and Sub-product Analysis

The Product column contained only one category:

**Checking or savings account — 186,889 records.**

The Sub-product column contained the following values:

| Sub-product | Records |
|---|---:|
| Checking account | 153,074 |
| Other banking product or service | 15,187 |
| Savings account | 14,830 |
| CD (Certificate of Deposit) | 3,792 |
| Credit reporting | 1 |
| Missing | 5 |

I noticed that some sub-product categories were unexpected for a dataset focused on checking and savings accounts.

Instead of removing these records immediately, I inspected their associated issues.

Some of these complaints were related to managing, opening and closing accounts.

These records will be retained until the cleaning stage, where their treatment can be decided based on the project requirements.

### 8. Issue and Sub-issue Analysis

The Issue column contained 12 distinct non-missing categories.

The five most common issues were:

| Issue | Records |
|---|---:|
| Managing an account | 103,749 |
| Closing an account | 24,376 |
| Problem with a lender or other company charging your account | 22,082 |
| Problem caused by your funds being low | 18,776 |
| Opening an account | 16,692 |

The Sub-issue column contained 50 distinct non-missing categories and 122 missing values.

Its most common categories included deposits and withdrawals, debit or ATM card problems, unauthorized transactions and overdraft fees.

This initial inspection showed that the dataset contains both general complaint categories and more specific descriptions of the problems.

### 9. Company Column Analysis

The Company column contained 671 distinct companies and no missing values.

Some companies had significantly higher complaint counts than others.

The top companies included Wells Fargo, JPMorgan Chase, Bank of America, Navy Federal Credit Union and Capital One.

These differences will be explored further in the business analysis.

Complaint counts alone should not be treated as a direct measure of company performance because the number of customers served by each company may be different.

### 10. State Column Analysis

The State column contained 61 distinct values and 1,654 missing records.

The values included:

- US states
- District of Columbia
- US territories
- Military postal codes
- Other geographic codes

Therefore, the 61 distinct values should not be treated as 61 US states.

California had the highest complaint count, followed by Florida and Texas.

All geographic values will be retained for now. Further geographic analysis will take their differences into account.

### 11. ZIP Code Analysis

I performed a separate inspection of the ZIP code column.

The results were:

| Description | Result |
|---|---:|
| Missing ZIP codes | 0 |
| Unique ZIP representations | 14,314 |
| Records with numeric five-digit ZIP codes | 83.81% |
| Records with masked or non-numeric ZIP codes | 16.19% |

All ZIP code values contained five characters.

However, not every value represented a complete numeric ZIP code.

Examples included:

- Complete ZIP codes: 77005
- Partially masked ZIP codes: 770XX
- Fully masked ZIP codes: XXXXX

The ZIP code column will remain a string column. Masked values will not be deleted or treated as complete ZIP codes.

Exact ZIP-level geographic analysis will use only appropriate, complete values.

### 12. Data Quality Findings and Decisions

Based on the initial inspection, I identified the following points:

| Finding | Current decision |
|---|---|
| No duplicate Complaint IDs | No duplicate removal required |
| Missing values in selected columns | Review each column separately |
| Date columns initially stored as strings | Ensure correct datetime types |
| ZIP codes include masked values | Retain as strings |
| Unexpected sub-product categories | Investigate before making changes |
| Longer processing delays | Retain and investigate |
| Geographic codes outside the 50 states | Retain and categorize appropriately |

No records have been removed based solely on these observations.

### 13. Record Count Difference

There is one issue that still needs to be investigated.

At the time of the initial download, the CFPB website showed an expected count of 186,592 records, while the three downloaded CSV files contained 186,889 records.

This creates a difference of 297 records.

The downloaded files and the combined DataFrame agree with each other. The Complaint IDs are also unique.

However, the reason for the difference between the website count and the downloaded files has not yet been confirmed.

This issue will be documented and investigated before finalizing the data pipeline.

### 14. Conclusion

The initial data reconnaissance helped me understand the structure and quality of the complaint dataset before starting the cleaning process.

The dataset contains 186,889 records and 15 columns, with no duplicate records or Complaint IDs.

Some columns contain a considerable number of missing values, while others contain masked or unexpected values that need to be handled carefully.

The date analysis also revealed a small group of complaints with longer processing delays.

Overall, the dataset is suitable for continuing with the project, but some data quality questions still need to be addressed.

The next stage will focus on cleaning, standardizing and validating the data before loading it into MySQL for further analysis.