# Financial Friction Observatory

A data analysis project based on consumer complaints about checking and savings accounts in the United States. I used Python, SQL and Power BI to explore common banking problems, compare complaint patterns and investigate a large increase in complaints during January 2025.

## About the project

The aim of this project was to understand:

- What problems consumers report most often.
- How complaint numbers change over time.
- Which companies receive the most complaints.
- How consumers submit complaints.
- How companies respond to complaints.
- What happened during the unusual increase in complaints in January 2025.

The project uses the Consumer Financial Protection Bureau (CFPB) Consumer Complaint Database.

**Dataset period:** January 2023 to December 2025  
**Records analysed:** 186,889  
**Columns:** 15  
**Main product category:** Checking or savings account

Source: [CFPB Consumer Complaint Database](https://www.consumerfinance.gov/data-research/consumer-complaints/)

The CFPB explains that its complaint database is not a statistical sample of all consumers. Complaint counts should also be considered alongside company size, market share and population. This is important when comparing companies or states.

## Tools used

- **Python:** Pandas, NumPy, Matplotlib and Seaborn
- **Jupyter Notebook:** Data exploration and cleaning
- **MySQL:** SQL queries and further analysis
- **Power BI:** Interactive dashboard

## Project steps

### 1. Data exploration

I started by combining three yearly CSV files: `2023.csv`, `2024.csv` and `2025.csv`.

I checked the number of records and columns, data types, missing values, duplicate records, complaint dates, company responses and complaint categories. I also explored complaint trends by year, month, company, state and submission channel.

### 2. Data cleaning

I prepared a separate working copy of the data and made the column names consistent using lowercase names and underscores.

Some of the main cleaning steps were:

- Converted the received date and sent-to-company date into datetime values.
- Checked missing values and reviewed where they appeared.
- Used matching ZIP codes from other records to fill 76 missing state values. Some state values were still missing after this step.
- Checked company names and corrected two company names that appeared with different capitalisation.
- Checked the product and sub-product values. I found one record with a `Credit reporting` sub-product under the `Checking or savings account` product, so I kept its original value and noted it as an unusual record.
- Checked complaint IDs and complete rows. No duplicate complaint IDs or fully duplicated rows were found.
- Checked the dates and found no negative delays between a complaint being received and being sent to a company.

The cleaning notebook exports two files for the next steps:

- `complaints_cleaned.csv`
- `complaints_mysql_import.csv`

### 3. SQL analysis

I created a MySQL database called `financial_friction_observatory` and a table called `complaints`.

The SQL file includes queries to look at:

- Complaint counts by year and month.
- The most common complaint issues.
- Companies with the highest complaint counts.
- Companies with higher percentages of untimely responses.
- Company response types and timely responses.
- Average time taken to send complaints to companies by submission channel.
- The most common issues in each year.
- Year-over-year changes in complaint numbers.
- The share of complaints for each issue.
- Relief recorded for different complaint issues.

The queries use `GROUP BY`, common table expressions (CTEs), `CASE`, date functions and window functions such as `RANK()` and `LAG()`.

### 4. Power BI dashboard

I created a five-page Power BI report called **Financial Friction Observatory**.

| Page | What it shows |
|---|---|
| Overview | Main complaint numbers, monthly trend, submission channels and common issues |
| Geography | Complaint counts by state, shown through a map and state comparisons |
| Issues & Products | Common issues, sub-issues and product categories |
| Companies | Company complaint counts and response information |
| Trend Investigation | A closer look at the January 2025 increase, including daily complaint counts and the companies involved |

## Main findings

### Complaint numbers increased in 2025

| Year | Complaints |
|---|---:|
| 2023 | 49,873 |
| 2024 | 52,821 |
| 2025 | 84,195 |

Complaints increased by about **59.40% in 2025** compared with 2024. January 2025 had **18,367 complaints**, which was much higher than the other months.

### Managing an account was the most common issue

There were **103,749 complaints** under `Managing an account`. Other common issues included closing an account, charges made by another company, low account balances and opening an account.

### Most complaints came through the web

About **86.56%** of complaints were submitted through the web.

### Most complaints were marked as receiving a timely response

A total of **185,516 complaints** were marked as receiving a timely response. This was about **99.27%** of the dataset. A timely response does not necessarily mean the consumer was satisfied with the result.

### Two companies made up most of the complaints during the January investigation

I looked more closely at complaints received from **15 to 18 January 2025**.

| Company | Complaints |
|---|---:|
| Navy Federal Credit Union | 4,417 |
| Capital One Financial Corporation | 4,146 |

Together, these companies accounted for **86.43%** of complaints during those four days.

The types of complaints were different:

- **Navy Federal Credit Union:** Most complaints were related to overdrafts and fees.
- **Capital One:** Most complaints were related to deposits and withdrawals.

The data helped me identify when the increase happened and which complaint types were involved. It did not show the exact reason for the increase.

For more details, see `Financial_Friction_Observatory_Business_Findings_Final.md`.

## How to run the project

### 1. Get the dataset

Download the CFPB complaint data from the [official database page](https://www.consumerfinance.gov/data-research/consumer-complaints/).

Use the records for the `Checking or savings account` product and the date range from January 2023 to December 2025. Keep the yearly files named:

- `2023.csv`
- `2024.csv`
- `2025.csv`

The raw CSV files are not included with this project, so they need to be downloaded separately.

### 2. Arrange the folders

The notebooks expect a raw data folder and a processed data folder. A suggested folder layout is:

```text
Financial-Friction-Observatory/
│
├── data/
│   ├── raw/
│   │   ├── 2023.csv
│   │   ├── 2024.csv
│   │   └── 2025.csv
│   │
│   └── processed/
│
├── notebooks/
│   ├── data_exploration.ipynb
│   └── data_cleaning.ipynb
│
├── sql/
│   └── complaints_analysis.sql
│
├── powerbi/
│   └── Financial Friction Observatory.pbix
│
├── Financial_Friction_Observatory_Business_Findings_Final.md
└── README.md
```

The names and folders above are a suggested layout. The notebook files currently contain a local Windows path from my computer. Before running them, update that path so it points to your own `data/raw` folder. Also make sure the `data/processed` folder exists, or change the output paths in the cleaning notebook.

### 3. Install the Python packages

Run this command in your terminal:

```bash
pip install pandas numpy matplotlib seaborn jupyter
```

Open Jupyter Notebook and run the notebooks in this order:

1. `data_exploration.ipynb`
2. `data_cleaning.ipynb`

The cleaning notebook creates the two processed CSV files used for the next steps.

### 4. Run the SQL analysis

1. Open MySQL Workbench or another MySQL tool.
2. Run `complaints_analysis.sql` to create the database and `complaints` table.
3. Import `complaints_mysql_import.csv` into the `complaints` table.
4. Run the remaining SQL queries in the file.

The SQL uses CTEs and window functions, so use MySQL 8.0 or later.

### 5. Open the Power BI report

Open `Financial Friction Observatory.pbix` in Power BI Desktop to view the five report pages.

## Limitations

- The CFPB database contains complaints that were submitted and published. It does not include every problem experienced by every banking customer.
- A high complaint count does not automatically mean a company provides worse service.
- The project does not include customer or account totals for each company, so complaint rates per customer cannot be calculated.
- The January 2025 increase is visible in the data, but the exact cause cannot be confirmed from these records alone.
- Some columns contain missing values, including tags, company public responses and state information.
- One unusual sub-product value was found and kept unchanged rather than guessed or replaced.

## What I learned

While working on this project, I practised combining multiple CSV files, exploring and cleaning data with Pandas, checking data quality, writing SQL queries and creating a multi-page Power BI dashboard.

The main thing I learned is that total complaint numbers do not explain everything. Looking at the dates, companies, issues and response types helped me understand the data in more detail.

---

**Data source:** [Consumer Financial Protection Bureau — Consumer Complaint Database](https://www.consumerfinance.gov/data-research/consumer-complaints/)
