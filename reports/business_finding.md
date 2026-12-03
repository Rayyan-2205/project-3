# Financial Friction Observatory
## Business Observations, Findings and Recommendations

### 1. Project Overview

The Financial Friction Observatory is a data analysis project focused on consumer complaints related to checking and savings accounts in the United States.

The main goal of this project is to understand the problems consumers report, identify patterns in complaint volumes, study how companies respond, and find areas where financial institutions may need to improve their services.

For this analysis, I worked with the Consumer Financial Protection Bureau (CFPB) Consumer Complaint Database.

The dataset covers complaints received between January 2023 and December 2025.

After combining the three yearly files, I worked with 186,889 complaint records and 15 columns.

The analysis focuses on:
- Common problems faced by consumers.
- Changes in complaint volumes over time.
- Companies receiving the highest number of complaints.
- Company response patterns.
- Unusual increases in complaint volumes.
- Differences in consumer complaint patterns across companies.

---

### 2. General Dataset Observations

#### 2.1 Complaint volume by year

The number of complaints increased each year in the dataset.

| Year | Complaints |
|---|---:|
| 2023 | 49,873 |
| 2024 | 52,821 |
| 2025 | 84,195 |

The increase from 2023 to 2024 was approximately 5.91%.

However, complaints increased by approximately 59.40% in 2025 compared with 2024.

This was a significant increase and made me investigate the monthly complaint trends to understand what was happening.

**Business observation:**

The increase in 2025 was much larger than the increase in the previous year. This suggested that something unusual might have happened during the year, so I decided to investigate the monthly data instead of relying only on yearly totals.

#### 2.2 Most common consumer problems

The Issue column contains the main problems reported by consumers.

The top five issues were:

| Issue | Complaints |
|---|---:|
| Managing an account | 103,749 |
| Closing an account | 24,376 |
| Problem with a lender or other company charging your account | 22,082 |
| Problem caused by your funds being low | 18,776 |
| Opening an account | 16,692 |

These five categories accounted for approximately 99.35% of all complaints.

**Business observation:**

Most complaints were related to regular banking activities, such as managing accounts, closing accounts, handling charges and dealing with low account balances.

This suggests that everyday account services are an important area for banks to monitor.

#### 2.3 Common sub-issues

The Sub-issue column gives us more specific information about the problems reported.

The top five were:

| Sub-issue | Complaints |
|---|---:|
| Deposits and withdrawals | 38,484 |
| Problem using a debit or ATM card | 21,934 |
| Transaction was not authorized | 18,207 |
| Overdrafts and overdraft fees | 13,970 |
| Funds not handled or disbursed as instructed | 12,060 |

The top ten sub-issues accounted for approximately 79.46% of all complaints.

**Business observation:**

Deposits, withdrawals, card usage, unauthorized transactions and overdraft fees are some of the main areas where consumers report problems.

Banks may need to pay closer attention to these services because they are directly connected to customers' everyday banking activities.

---

### 3. Company-Level Observations

There were 671 distinct companies in the dataset.

The companies with the highest complaint counts were:

| Company | Complaints |
|---|---:|
| Wells Fargo & Company | 24,903 |
| JPMorgan Chase & Co. | 22,108 |
| Bank of America, National Association | 17,807 |
| Navy Federal Credit Union | 14,741 |
| Capital One Financial Corporation | 11,825 |

The top three companies accounted for approximately 34.69% of all complaints, while the top ten accounted for approximately 67.45%.

**Business observation:**

A large share of complaints was concentrated among a relatively small number of companies.

However, complaint counts alone cannot tell us which company provides the worst customer service.

Larger companies may have more customers and therefore receive more complaints.

To make a fair comparison, we would also need information such as the number of customers or accounts handled by each company.

**Recommendation:**

Financial institutions should monitor complaint volumes alongside their customer base. Complaint rates per customer or per account would give a more useful comparison than raw complaint counts alone.

---

### 4. Geographic and Submission Channel Observations

#### 4.1 Geographic distribution

California had the highest number of complaints, with 26,326 records, followed by Florida and Texas.

| State | Complaints |
|---|---:|
| California | 26,326 |
| Florida | 17,898 |
| Texas | 17,212 |
| New York | 14,654 |
| Georgia | 10,118 |

**Business observation:**

California, Florida and Texas accounted for a large share of the recorded complaints.

However, this does not necessarily mean consumers in these states experience worse banking services. Population, customer numbers, account ownership and complaint reporting habits could all affect these numbers.

**Recommendation:**

Companies operating across multiple states could study complaint rates by location, using customer or account numbers as a reference. This could help identify locations that need more attention.

#### 4.2 Submission channels

Approximately 86.56% of complaint records were submitted through the web.

**Business observation:**

Online submission was the most commonly used channel by a large margin.

Companies should make sure their online banking services and digital complaint-handling processes are easy to use.

---

### 5. Company Response Observations

The Company response to consumer column showed the following overall results:

| Response | Complaints |
|---|---:|
| Closed with explanation | 151,947 |
| Closed with monetary relief | 24,015 |
| Closed with non-monetary relief | 10,810 |
| Untimely response | 117 |

Most complaints were recorded as closed with an explanation.

The dataset also showed:
- 185,516 complaints received a timely response.
- 1,373 complaints did not receive a timely response.

This means approximately 99.27% of complaints received a timely response.

**Business observation:**

Most complaints in this dataset received a timely response. However, a timely response does not automatically mean the consumer was satisfied or that the underlying problem was fully resolved.

Similarly, a complaint marked as closed with an explanation does not necessarily mean the consumer received the outcome they wanted.

**Recommendation:**

Companies should monitor response times, but they should also pay attention to the type of outcome provided and whether the consumer's original problem was properly addressed.

---

### 6. Investigation of the January 2025 Complaint Spike

One of the most important findings came from the monthly complaint trend analysis.

January 2025 showed an unusually large increase in complaints compared with the surrounding months.

The monthly chart showed approximately 18,400 complaints in January, while most other months had considerably lower volumes.

I decided to investigate this increase further.

#### 6.1 Identifying the companies behind the spike

After filtering complaints received between January 15 and January 18, 2025, I found that two companies accounted for most of the complaints.

| Company | Complaints |
|---|---:|
| Navy Federal Credit Union | 4,417 |
| Capital One Financial Corporation | 4,146 |

Together, these companies accounted for 86.43% of complaints received during those four days.

**Business observation:**

The January spike was not spread evenly across all companies. It was heavily concentrated in Navy Federal Credit Union and Capital One.

This made it important to investigate these two companies separately.

#### 6.2 Different problems reported by the two companies

The complaint categories showed two different patterns.

**Navy Federal Credit Union**

| Issue | Complaints |
|---|---:|
| Problem caused by your funds being low | 4,235 |
| Managing an account | 116 |
| Problem with a lender or other company charging your account | 34 |

Its leading sub-issues were:

| Sub-issue | Complaints |
|---|---:|
| Overdrafts and overdraft fees | 4,074 |
| Non-sufficient funds and associated fees | 127 |
| Fee problem | 33 |

Approximately 92.2% of Navy Federal's complaints during this period were related to overdrafts and associated fees.

**Capital One Financial Corporation**

| Issue | Complaints |
|---|---:|
| Managing an account | 3,998 |
| Problem caused by your funds being low | 73 |
| Opening an account | 38 |

Its leading sub-issues were:

| Sub-issue | Complaints |
|---|---:|
| Deposits and withdrawals | 3,116 |
| Banking errors | 425 |
| Funds not handled or disbursed as instructed | 259 |

Approximately 75.2% of Capital One's complaints during this period were related to deposits and withdrawals.

**Business observation:**

Although both companies contributed to the same monthly spike, the problems reported by their customers were very different.

Navy Federal's complaints were mainly related to overdrafts and fees, while Capital One's complaints were mainly related to account management, deposits and withdrawals.

This shows why it is important to investigate complaint categories instead of looking only at total complaint counts.

#### 6.3 Daily complaint distribution

I also checked how the complaints were distributed across January 15–18.

| Date | Capital One | Navy Federal |
|---|---:|---:|
| January 15 | 98 | 998 |
| January 16 | 151 | 1,837 |
| January 17 | 2,853 | 917 |
| January 18 | 1,044 | 665 |

Capital One experienced its highest complaint volume on January 17, with 2,853 complaints.

Navy Federal experienced its highest volume on January 16, with 1,837 complaints.

**Business observation:**

The two companies did not experience their highest complaint volumes on the same day.

This suggests that the two complaint increases may have involved different events or circumstances. However, the dataset alone does not establish what caused either increase.

#### 6.4 Submission channel during the spike

Almost all complaints during these four days were submitted through the web.

| Company | Web complaints | Total complaints | Web share |
|---|---:|---:|---:|
| Capital One | 4,130 | 4,146 | 99.61% |
| Navy Federal | 4,409 | 4,417 | 99.82% |

I compared these results with the companies' submission patterns outside the spike period.

| Company | Web share during spike | Web share outside spike |
|---|---:|---:|
| Capital One | 99.61% | 89.33% |
| Navy Federal | 99.82% | 84.86% |

**Business observation:**

Both companies normally received most of their complaints through the web. However, the web share was even higher during the January spike.

This is an unusual pattern worth investigating, but it does not prove that the online submission channel caused the increase.

#### 6.5 Company response patterns during the spike

I compared the company response categories during January 15–18 with the remaining days of January 2025.

**Capital One**

| Response | Spike period | Other January days |
|---|---:|---:|
| Closed with explanation | 99.64% | 97.06% |
| Closed with monetary relief | 0.10% | 0.98% |
| Closed with non-monetary relief | 0.27% | 1.96% |

**Navy Federal**

| Response | Spike period | Other January days |
|---|---:|---:|
| Closed with explanation | 98.21% | 97.16% |
| Closed with monetary relief | 1.58% | 2.10% |
| Closed with non-monetary relief | 0.20% | 0.73% |

**Business observation:**

During the spike, both companies recorded a higher share of complaints as closed with an explanation.

The differences were more noticeable for Capital One than Navy Federal.

However, these percentages describe recorded response categories. They do not tell us whether customers were satisfied with the outcomes.

---

### 7. Historical Investigation of the Two Companies

To understand whether January 2025 was part of a longer-term increase, I compared monthly complaint volumes for Navy Federal and Capital One from January 2023 to December 2025.

The chart showed that both companies generally had much lower monthly complaint volumes before January 2025.

January 2025 stood out as a major increase for both companies.

After January, complaint volumes dropped sharply and moved closer to their earlier levels.

I also investigated Navy Federal's November 2024 increase.

#### Navy Federal — November 2024

| Issue | Complaints |
|---|---:|
| Problem caused by your funds being low | 681 |
| Managing an account | 162 |
| Closing an account | 73 |
| Problem with a lender or other company charging your account | 40 |
| Opening an account | 21 |

The leading sub-issues were:

| Sub-issue | Complaints |
|---|---:|
| Overdrafts and overdraft fees | 609 |
| Company closed your account | 57 |
| Non-sufficient funds and associated fees | 50 |
| Deposits and withdrawals | 41 |
| Fee problem | 40 |

**Business observation:**

Navy Federal's November 2024 increase was also strongly connected to overdrafts and fees.

This is similar to the main complaint category observed during its January 2025 spike.

However, we cannot conclude that both increases had the same cause without further investigation.

---

### 8. Business Recommendations

Based on the findings so far, I would suggest the following areas for financial institutions to review.

**1. Monitor overdraft-related complaints**

Navy Federal showed a high concentration of complaints related to overdrafts, insufficient funds and associated fees.

Financial institutions should review how overdraft fees are calculated, explained and communicated to customers.

**2. Improve deposit and withdrawal handling**

Capital One received a large number of complaints related to deposits, withdrawals, banking errors and funds not being handled as instructed during the January spike.

Reviewing transaction processing and communication around delayed or disputed transactions could help identify areas for improvement.

**3. Monitor unusual complaint increases**

Companies should track complaint volumes daily or weekly instead of relying only on monthly reports.

Sudden increases should trigger an internal review so that possible service problems can be identified earlier.

**4. Review online customer experience**

Web submissions accounted for almost all complaints during the January spike.

Companies should review their online banking services and digital support processes to make sure customers can access their accounts, understand transactions and report problems easily.

**5. Look beyond response time**

Although most complaints received timely responses, response time alone is not enough to measure customer experience.

Companies should also review the type of response provided, repeated complaint categories and whether consumers report similar problems again.

**6. Compare complaint rates fairly**

Companies with larger customer bases may naturally receive more complaints.

A better comparison would use complaint counts relative to the number of customers or accounts.

This would help avoid treating a large company as worse simply because it has more customers.

---

### 9. Important Limitations

There are some limitations to keep in mind when interpreting these findings.

- The CFPB complaint database contains complaints submitted by consumers. It is not a complete or random sample of all banking customers.
- Complaint counts do not represent the total number of customers experiencing a problem.
- Higher complaint volumes do not automatically prove that a company provides worse services.
- The dataset does not establish the cause of the January 2025 spike.
- A complaint marked as closed does not necessarily mean the consumer was satisfied.
- The analysis does not include company customer counts or account volumes, so fair company-level complaint rates cannot yet be calculated.
- The dataset's website record count and the combined downloaded record count showed a difference that still needs to be checked.

These limitations are important because they prevent us from making claims that the data cannot support.

---

### 10. Overall Conclusion

This analysis helped me understand how consumer complaints can be used to identify common banking problems and unusual changes in complaint patterns.

The most common complaints were related to managing accounts, closing accounts, deposits and withdrawals, and overdraft fees.

One of the most interesting findings was the unusual increase in complaints during January 2025. Navy Federal Credit Union and Capital One accounted for a large share of this increase, but their customers reported different types of problems.

Navy Federal's complaints were mainly related to overdrafts and fees, while Capital One's complaints were mainly related to deposits and withdrawals.

The analysis also showed that complaint volumes returned much closer to earlier levels after January 2025.

Overall, the project shows the importance of looking beyond total complaint counts. Studying the type of complaint, the company involved, the time period and the response provided gives a much clearer picture of the problems consumers report.

The next stage of the project will focus on cleaning and validating the data, building a reusable Python data pipeline, storing the data in MySQL and performing deeper business analysis using SQL, Excel and Power BI.