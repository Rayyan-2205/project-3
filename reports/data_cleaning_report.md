# 03. Data Cleaning Report

## 1. Introduction

After completing the data reconnaissance, I started cleaning the combined CFPB Consumer Complaint dataset.

The dataset contains **186,889 complaints and 15 columns**, covering complaints received between January 2023 and December 2025.

The main goal of this stage was to make the data consistent and ready for further analysis without removing useful information or changing values without a valid reason.

I created a working copy of the original dataset so that the raw data would remain untouched.

## 2. Column Name Standardisation

I standardised the column names to make them easier to work with in Python and SQL.

The changes included:
- Converting column names to lowercase.
- Removing unnecessary spaces.
- Replacing spaces and hyphens with underscores.
- Removing unnecessary special characters.

The final column names follow a consistent format, such as `date_received`, `company`, `sub_issue` and `complaint_id`.

## 3. Date Conversion

The columns `date_received` and `date_sent_to_company` were originally stored as text.

I converted both columns into datetime format and used UTC as the timezone.

I also checked for invalid date values after conversion. No invalid dates were found.

Both columns were successfully converted.

## 4. Missing Value Analysis

I reviewed the missing values column by column. Instead of filling every missing value, I checked what each column represented and decided whether the missing information could be recovered safely.

### Sub-product and Issue

Both columns had 5 missing values. These were the same 5 complaints.

I kept these records unchanged because there was no reliable information available to fill the missing values.

### Sub-issue

The `sub_issue` column had 122 missing values.

After checking their corresponding issues, I found:
- 117 complaints belonged to `Problem with fraud alerts or security freezes`.
- The remaining 5 complaints also had a missing main issue.

I kept these missing values rather than guessing what the sub-issues should be.

### Company Public Response

This column had 92,984 missing values, representing approximately 49.75% of the dataset.

This column contains the company's public response, which is different from its direct response to the consumer.

I decided to retain the missing values because an absent public response does not necessarily mean the company did not respond to the complaint.

### State

Initially, 1,654 complaints had missing state values.

I investigated whether some of these values could be recovered using ZIP codes. I compared the ZIP codes in complaints with missing states against ZIP codes that already had known state values in the dataset.

Using these matching ZIP-to-state relationships, I was able to suggest and fill 76 state values.

The missing state count decreased from 1,654 to 1,578.

These 76 values were inferred from relationships within the dataset. They were not independently verified using an official postal database.

### Tags

The `tags` column had 155,015 missing values, representing approximately 82.94% of the dataset.

The available categories were Servicemember, Older American, and complaints carrying both tags.

I retained the missing values because the absence of a tag does not confirm that a consumer does not belong to either group.

## 5. Issue and Sub-issue Investigation

I reviewed the relationship between `issue` and `sub_issue` to check whether the categories were being used consistently.

Most sub-issues were associated with one main issue.

During this investigation, I also found two similar issue labels:

- `Problem with a credit reporting company's investigation into an existing problem`
- `Problem with a company's investigation into an existing problem`

The older label appeared in 20 complaints, and all 20 were received before August 24, 2023. The newer label appeared in 312 complaints.

After comparing the CFPB complaint category documents and checking the complaint dates, I concluded that the older label represented a historical category name.

I also investigated seven credit-reporting-related issue categories, which together contained 1,209 complaints. Most of these complaints were associated with checking accounts and other banking products.

One unusual record had the product `Checking or savings account`, the sub-product `Credit reporting`, and the issue `Improper use of your report`. I retained this record without changing its original categories.

For the `sub_issue` column, I found that some sub-issues appeared under both the older and newer investigation-related issue labels. These differences matched the historical category naming described above.

No issue or sub-issue labels were renamed, merged, or deleted.

## 6. Company Name Standardisation

I checked company names for unnecessary spaces and differences in capitalisation.

There were no leading or trailing spaces in the company names.

However, I found two companies with inconsistent capitalisation:

- First Technology Federal Credit Union
- Global Credit Union

I standardised these two names while keeping their original title-case format.

Before standardisation, there were 671 unique company names. After standardisation, the count decreased to 669.

No complaint records were removed during this process.

## 7. ZIP Code Investigation

I checked the ZIP code column to understand its different formats.

All 186,889 entries had exactly five characters.

The formats were:

| ZIP code format | Complaints |
|---|---:|
| Five-digit numeric | 156,632 |
| Partially masked | 26,796 |
| Fully masked | 3,461 |
| **Total** | **186,889** |

Some ZIP codes were partially masked, such as `770XX`, while others were fully masked as `XXXXX`.

I kept the ZIP code column as text rather than converting it into a numeric data type. This preserves leading zeros and masked values.

No ZIP code values were modified or removed.

## 8. Text and Category Checks

I checked several text columns for accidental leading or trailing spaces, including:

- Company
- Sub-product
- Issue
- Sub-issue
- Product
- Submitted via
- Company public response
- Company response to consumer
- Timely response

The checks returned zero extra spaces for the columns inspected.

I also checked for empty strings in the `sub_issue` column. No empty strings were found.

The categorical columns were reviewed to make sure their values were consistent with the dataset.

For example, the `product` column contained only `Checking or savings account`.

The response and submission columns also contained the expected categories, so no category changes were required.

## 9. Data Type Validation

I reviewed the data types after cleaning.

The final data types were:

| Column type | Data type |
|---|---|
| Date received | Datetime with UTC |
| Date sent to company | Datetime with UTC |
| Text columns | String |
| Complaint ID | Integer |

I kept `zip_code` as text because it contains masked values and may contain leading zeros.

No additional data type conversions were required.

## 10. Final Validation

Before saving the cleaned dataset, I performed a final validation to make sure that no complaint records had been accidentally removed or duplicated.

The results were:

| Validation | Result |
|---|---:|
| Original rows | 186,889 |
| Cleaned rows | 186,889 |
| Original columns | 15 |
| Cleaned columns | 15 |
| Duplicate complaint IDs | 0 |
| Duplicate complete rows | 0 |
| Records removed | 0 |

I also checked whether any complaint had a company-sent date earlier than its received date. No such records were found.

All complaint records were preserved.

## 11. Saving the Cleaned Dataset

After completing the cleaning and validation steps, I saved the cleaned dataset as:

`complaints_cleaned.csv`

The file was saved inside the `data/processed/` folder.

This dataset will be used in the upcoming SQL and Python analysis.

## 12. Conclusion

The data cleaning process is complete.

The original dataset contained 186,889 complaints across 15 columns. During cleaning, I standardised column names, converted date columns, recovered 76 missing state values using ZIP-to-state relationships within the dataset, and corrected two company-name capitalisation differences.

I also investigated missing values, issue categories, sub-issues, ZIP code formats, text consistency and data types.

I did not remove any complaint records or fill missing values without a reliable basis.

The final cleaned dataset contains all 186,889 original complaints and is ready for the next stage of the project: **MySQL database design and data loading**.