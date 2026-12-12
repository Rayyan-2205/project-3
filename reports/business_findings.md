# Financial Friction Observatory
## Business Findings and Recommendations

## 1. Project Overview

For this project, I analysed consumer complaints related to the CFPB product category **Checking or savings account** in the United States. I used complaint records received between January 2023 and December 2025.

The main aim was to understand what problems consumers reported, how complaint numbers changed over time, which companies received the most complaints, and how companies responded.

I used Python and Pandas to explore and clean the data, SQL to write queries for the main questions, and Power BI to present the findings in a dashboard.

The combined dataset contained **186,889 records and 15 columns**. Each record had a complaint ID, and the checks in my notebook found no repeated complaint IDs or fully duplicated rows.

The main areas I looked at were:

- Common problems reported by consumers.
- Changes in complaint numbers by year and month.
- Companies and states with the highest complaint counts.
- How consumers submitted complaints.
- Company response types and response times.
- The unusual increase in complaints during January 2025.

---

## 2. Main Findings

### 2.1 Complaint numbers increased in 2025

| Year | Complaints |
|---|---:|
| 2023 | 49,873 |
| 2024 | 52,821 |
| 2025 | 84,195 |

Complaints increased by around **5.91%** from 2023 to 2024. The increase was much larger in 2025, when complaints rose by around **59.40%** compared with 2024.

When I checked the monthly numbers, I found that January 2025 had **18,367 complaints**. This was much higher than the other months in the dataset. For comparison, January 2023 had 6,395 complaints and January 2024 had 4,032.

After January 2025, the monthly total dropped to 5,452 in February and 5,070 in March. This shows that the January increase was unusual and was not repeated at the same level in the following months.

**What I found:** The large yearly increase in 2025 was strongly affected by the unusual January result. It would be misleading to treat the whole year as a steady month-by-month increase.

### 2.2 Managing an account was the most common issue

The five most common issues were:

| Issue | Complaints |
|---|---:|
| Managing an account | 103,749 |
| Closing an account | 24,376 |
| Problem with a lender or other company charging your account | 22,082 |
| Problem caused by your funds being low | 18,776 |
| Opening an account | 16,692 |

Together, these five issues made up about **99.35%** of the records.

The most common sub-issues gave a more detailed picture:

| Sub-issue | Complaints |
|---|---:|
| Deposits and withdrawals | 38,484 |
| Problem using a debit or ATM card | 21,934 |
| Transaction was not authorized | 18,207 |
| Overdrafts and overdraft fees | 13,970 |
| Funds not handled or disbursed as instructed | 12,060 |

**What I found:** Many complaints were connected to normal banking activities. Managing an account was the largest issue, while deposits and withdrawals, card problems, unauthorised transactions and overdraft fees were common specific problems.

**Why it matters:** Banks could use these complaint categories to decide which everyday services need closer checking. The numbers do not tell us exactly what went wrong in each case, but they show where consumers reported problems most often.

### 2.3 A large share of complaints came from a small group of companies

There were **671 distinct company names** in the dataset.

The five companies with the highest complaint counts were:

| Company | Complaints |
|---|---:|
| Wells Fargo & Company | 24,903 |
| JPMorgan Chase & Co. | 22,108 |
| Bank of America, National Association | 17,807 |
| Navy Federal Credit Union | 14,741 |
| Capital One Financial Corporation | 11,825 |

The top three companies accounted for about **34.69%** of all complaints. The top ten accounted for about **67.45%**.

**What I found:** Complaints were concentrated among a relatively small number of companies.

However, a higher complaint count does not automatically mean that a company provides worse service. A company with more customers or accounts may naturally receive more complaints.

**Recommendation:** A fairer comparison would look at complaints per customer or per account. I did not have customer or account totals in this dataset, so I could not calculate those rates.

### 2.4 California had the highest number of complaints

The five states with the highest complaint counts were:

| State | Complaints |
|---|---:|
| California | 26,326 |
| Florida | 17,898 |
| Texas | 17,212 |
| New York | 14,654 |
| Georgia | 10,118 |

California had the highest count, with 26,326 complaints.

**What I found:** California, Florida and Texas had the largest complaint counts in this dataset.

This does not prove that banking services were worse in those states. The number of customers, population size and the way people report complaints can all affect the totals. Some state values were also missing or represented territories and other locations, so the map should be read as a count of recorded complaints rather than a measure of service quality.

**Recommendation:** If customer or account totals by state become available, complaint rates could give a more useful comparison between locations.

### 2.5 Most complaints were submitted through the web

| Submission channel | Complaints | Share |
|---|---:|---:|
| Web | 161,766 | 86.56% |
| Referral | 11,894 | 6.36% |
| Phone | 11,749 | 6.29% |
| Postal mail | 1,480 | 0.79% |

The web was clearly the most common way consumers submitted complaints.

**What I found:** Online submission was used for more than four out of every five complaints.

**Why it matters:** Banks and complaint-handling teams should make sure their online support and complaint processes are easy to use. This finding does not mean that online banking caused the complaints; it only shows which channel people used to submit them.

---

## 3. Company Responses

### 3.1 Most complaints received a timely response

The `Timely response?` column showed:

| Timely response? | Complaints |
|---|---:|
| Yes | 185,516 |
| No | 1,373 |

Around **99.27%** of complaints were marked as receiving a timely response.

The `Company response to consumer` column showed a different breakdown:

| Company response | Complaints |
|---|---:|
| Closed with explanation | 151,947 |
| Closed with monetary relief | 24,015 |
| Closed with non-monetary relief | 10,810 |
| Untimely response | 117 |

Most complaints were recorded as closed with an explanation.

It is important not to mix these two columns. The `Timely response?` field records whether the response was on time, while `Company response to consumer` records the type of response. For that reason, the 117 records labelled `Untimely response` in the response category are not the same as the 1,373 records marked `No` in the timely-response field.

**What I found:** Most complaints were marked as receiving a timely response, and most were closed with an explanation.

However, a timely response does not automatically mean that the consumer was happy with the result. A complaint being closed also does not prove that the original problem was fully solved.

**Recommendation:** Companies should look at both response time and the type of outcome. They should also check whether the same problems keep appearing.

### 3.2 Time taken to send complaints to companies

I also checked the time between the date a complaint was received and the date it was sent to the company.

- Average delay: about **0.97 days**.
- Median delay: **0 days**.
- Complaints taking more than 7 days: **5,830**.
- Complaints taking more than 30 days: **2,067**, or about **1.11%**.
- Longest recorded delay: **269 days**.
- No negative delays were found in the notebook checks.

The median being zero means at least half of the records were sent on the same calendar day, even though some complaints took much longer.

**What I found:** Most complaints were sent to companies quickly, but a smaller group took much longer. These longer delays may be worth checking separately, especially where the delay is more than 30 days.

---

## 4. Detailed Investigation: January 2025

The January 2025 monthly total was much higher than the other months, so I decided to investigate the period more closely.

I first filtered the complaints received from **15 January to 18 January 2025**. Two companies made up most of the complaints during these four days.

| Company | Complaints |
|---|---:|
| Navy Federal Credit Union | 4,417 |
| Capital One Financial Corporation | 4,146 |

Together, they accounted for **86.43%** of all complaints in this four-day period.

This was the most important finding in my investigation because the monthly increase was not spread evenly across all companies.

### 4.1 Navy Federal Credit Union: overdrafts and fees

For Navy Federal, the most common issue during the four-day period was:

| Issue | Complaints |
|---|---:|
| Problem caused by your funds being low | 4,235 |
| Managing an account | 116 |
| Problem with a lender or other company charging your account | 34 |

The most common sub-issues were:

| Sub-issue | Complaints |
|---|---:|
| Overdrafts and overdraft fees | 4,074 |
| Non-sufficient funds and associated fees | 127 |
| Fee problem | 33 |

Around **92.2%** of Navy Federal's complaints in this period were related to overdrafts and associated fees.

**What I found:** The complaints from Navy Federal were heavily focused on overdrafts and fees. This is a clear area for further investigation, although the complaint data does not tell us the exact reason behind each report.

### 4.2 Capital One: account management and deposits

For Capital One, the most common issue was different:

| Issue | Complaints |
|---|---:|
| Managing an account | 3,998 |
| Problem caused by your funds being low | 73 |
| Opening an account | 38 |

The most common sub-issues were:

| Sub-issue | Complaints |
|---|---:|
| Deposits and withdrawals | 3,116 |
| Banking errors | 425 |
| Funds not handled or disbursed as instructed | 259 |

Around **75.2%** of Capital One's complaints in this period were related to deposits and withdrawals.

**What I found:** Capital One's complaints were mainly about account management, especially deposits and withdrawals. This was different from the overdraft-related pattern at Navy Federal.

**Why it matters:** Looking only at the total complaint count would hide this difference. Breaking the data down by issue helped me see that the two companies had different complaint patterns during the same period.

### 4.3 The daily pattern was different for each company

| Date | Capital One | Navy Federal |
|---|---:|---:|
| 15 January | 98 | 998 |
| 16 January | 151 | 1,837 |
| 17 January | 2,853 | 917 |
| 18 January | 1,044 | 665 |

Navy Federal had its highest count on 16 January, with 1,837 complaints. Capital One had its highest count on 17 January, with 2,853 complaints.

**What I found:** The two companies did not reach their highest daily complaint count on the same day. This could mean that the increases involved different events or circumstances. However, the data does not explain what caused them.

### 4.4 Almost all complaints during this period came through the web

| Company | Web complaints | Total complaints | Web share |
|---|---:|---:|---:|
| Capital One | 4,130 | 4,146 | 99.61% |
| Navy Federal | 4,409 | 4,417 | 99.82% |

I compared these figures with the companies' web submission shares outside the four-day period:

| Company | Web share during spike | Web share outside spike |
|---|---:|---:|
| Capital One | 99.61% | 89.33% |
| Navy Federal | 99.82% | 84.86% |

**What I found:** Both companies already received most complaints through the web, but the web share was even higher during these four days.

This is worth noting, but it does not prove that the web channel caused the increase. It only tells us that almost all complaints in the period were submitted online.

### 4.5 Company response categories during the four-day period

I compared the response categories during the four-day period with the other days in January 2025.

**Capital One**

| Response | 15–18 January | Other January days |
|---|---:|---:|
| Closed with explanation | 99.64% | 97.06% |
| Closed with monetary relief | 0.10% | 0.98% |
| Closed with non-monetary relief | 0.27% | 1.96% |

**Navy Federal**

| Response | 15–18 January | Other January days |
|---|---:|---:|
| Closed with explanation | 98.21% | 97.16% |
| Closed with monetary relief | 1.58% | 2.10% |
| Closed with non-monetary relief | 0.20% | 0.73% |

**What I found:** During the four-day period, both companies had a higher share of complaints recorded as closed with an explanation than on the other January days. The difference was more noticeable for Capital One.

These figures describe the response categories in the database. They do not tell us whether consumers were satisfied with the responses.

---

## 5. Looking at the Two Companies Over a Longer Period

After finding the January 2025 increase, I compared the monthly complaint counts for Navy Federal and Capital One from January 2023 to December 2025.

The monthly trend showed that January 2025 stood out for both companies. Their complaint counts dropped sharply in February and moved much closer to the levels seen in other months.

I also checked Navy Federal's increase in November 2024.

Its main issues in November 2024 were:

| Issue | Complaints |
|---|---:|
| Problem caused by your funds being low | 681 |
| Managing an account | 162 |
| Closing an account | 73 |
| Problem with a lender or other company charging your account | 40 |
| Opening an account | 21 |

Its main sub-issues were:

| Sub-issue | Complaints |
|---|---:|
| Overdrafts and overdraft fees | 609 |
| Company closed your account | 57 |
| Non-sufficient funds and associated fees | 50 |
| Deposits and withdrawals | 41 |
| Fee problem | 40 |

**What I found:** Navy Federal's November 2024 complaints were also strongly connected to overdrafts and fees. This is similar to the pattern I found during its January 2025 increase.

It is possible that these increases were connected to a repeated problem, but the complaint records alone do not prove that they had the same cause.

---

## 6. Business Recommendations

Based on the patterns in the data, these are the areas I think financial institutions should look into.

### 1. Pay attention to overdraft and fee complaints

Navy Federal had a very high number of complaints about overdrafts and related fees during the January 2025 period. Banks could review how these fees are applied and explained to customers.

### 2. Check deposit and withdrawal problems

Capital One had many complaints about deposits, withdrawals, banking errors and funds not being handled as expected. Reviewing transaction handling and communication with customers could help identify possible problem areas.

### 3. Watch for sudden increases in complaints

The January 2025 increase shows why it is useful to check complaint numbers regularly. Companies could monitor daily or weekly totals and investigate sudden changes instead of waiting for a monthly report.

### 4. Make online support easier to use

Most complaints were submitted through the web, and the web share was especially high during the January period. Companies should make sure customers can find help, understand transactions and submit complaints without difficulty.

### 5. Look beyond whether a response was on time

Most complaints were marked as receiving a timely response, but this does not tell us whether the customer got a useful result. Companies should also review the response type and the problems being reported repeatedly.

### 6. Compare companies using customer numbers

A company with more customers may receive more complaints simply because it serves more people. Complaint counts per customer or account would make company comparisons fairer. This would require data that was not available in my dataset.

---

## 7. Data Quality Checks and Limitations

Before using the data, I checked missing values, duplicate records, dates, categories and location fields.

Some of the main checks and results were:

- The combined dataset had **186,889 rows and 15 columns**.
- There were no repeated complaint IDs and no fully duplicated rows.
- The `sub_product` and `issue` columns each had 5 missing values.
- The `sub_issue` column had 122 missing values.
- The `state` column had 1,654 missing values before my ZIP-code check.
- I used ZIP codes that matched other records to fill 76 missing state values. There were still 1,578 missing state values afterwards.
- The `company_public_response` column had 92,984 missing values, or about 49.75%.
- The `tags` column had 155,015 missing values, or about 82.94%.
- No negative delays were found between the received date and the date sent to the company.
- The longest recorded forwarding delay was 269 days.

I also found that the `Product` column was labelled `Checking or savings account` for all records, but the `Sub-product` column included other categories such as `Other banking product or service` and `CD (Certificate of Deposit)`. There was also one record labelled `Credit reporting`. I kept the original values rather than changing them without evidence. This means the project uses the CFPB product category as its main scope, but the sub-product values are not limited only to checking and savings accounts.

The ZIP-code field also needs care. Although there were no missing ZIP-code values, some were masked or did not contain five numeric digits. The notebook found that 83.81% were complete five-digit numeric ZIP codes and 16.19% were masked or in another format.

There are a few important limits to this analysis:

- The CFPB database contains complaints that people chose to submit. It does not represent every banking customer or every problem.
- A high complaint count does not automatically mean a company provides poor service.
- I did not have the number of customers or accounts for each company, so I could not calculate complaint rates per customer.
- The data shows when complaint numbers increased, but it does not explain the exact cause of the January 2025 increase.
- A complaint marked as closed does not necessarily mean the customer was satisfied.
- Missing values in fields such as tags, public company responses and state information limit some comparisons.
- The `Date sent to company` field includes dates later than the complaint-received period. The analysis of yearly and monthly complaint trends is based on `Date received`, not the date sent.

These points are important because they help keep the findings realistic. I have tried not to make claims that the available data cannot prove.

---

## 8. Final Conclusion

This project helped me understand how data analysis can be used to find patterns in consumer complaints and look more closely at problems faced by customers.

The most common issue was managing an account. Deposits and withdrawals, debit or ATM card problems, unauthorised transactions and overdraft fees were also common. Most complaints were submitted through the web, and most were marked as receiving a timely response.

The most interesting part of my analysis was the January 2025 increase. I found that Navy Federal Credit Union and Capital One accounted for 86.43% of complaints during the four-day period I investigated. However, the complaints were not about the same things. Navy Federal's complaints were mainly related to overdrafts and fees, while Capital One's were mainly related to deposits and withdrawals.

The data also showed that complaint numbers dropped sharply after January. I could identify when the increase happened and which companies and issues were connected to it, but I could not confirm the exact reason behind it.

Overall, I learned that looking only at total complaint numbers does not tell the full story. Breaking the data down by time, company, issue, location and response gave me a better understanding of the patterns in the dataset.

For the next stage, I can improve the project by checking the data against the source more carefully, adding customer or account totals if they become available, and using the SQL analysis and Power BI dashboard to explore the findings in more detail.
