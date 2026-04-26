# Financial Performance Analysis (SQL & Excel)

## 📌 Project Overview

This project analyzes financial statements of **4,400+ publicly listed companies** using SQL and Excel to evaluate profitability, growth, and financial performance.

The objective was to build a structured data pipeline and generate meaningful insights by computing key financial metrics and trends across multiple companies and time periods.

---

## 📂 Dataset

The dataset consists of financial statements of public companies, including:

* Income Statements
* Balance Sheets
* Cash Flow Statements

Each record is identified using a company ticker (`stock`) and reporting date (`endDate`).

---

## ⚙️ Data Processing & SQL Pipeline

### 1. Data Ingestion

* Imported multiple CSV files into SQL tables:

  * `income_statements`
  * `balance_sheets`
  * `cash_flows`
* Ensured proper data types and handled missing values

---

### 2. Data Integration

* Joined all financial tables using:

  * `stock` (company identifier)
  * `endDate` (time dimension)
* Created a unified table:

  * `master_financials`

---

### 3. KPI Calculations

Computed **10+ financial metrics**, including:

#### Profitability

* Gross Profit Margin
* Operating Margin
* Net Profit Margin

#### Returns

* Return on Equity (ROE)
* Return on Assets (ROA)

#### Efficiency

* Asset Turnover
* Debt-to-Equity Ratio

#### Cash Flow Strength

* Operating Cash Flow to Net Income

---

### 4. Growth Analysis

* Calculated **Year-over-Year (YoY) growth** using SQL window functions:

  * Revenue growth
  * Net income growth

---

### 5. Ranking & Comparative Analysis

* Ranked companies based on:

  * Profitability (ROE, margins)
  * Growth (revenue YoY)
* Identified top-performing companies across metrics

---

### 6. Trend Analysis

* Analyzed multi-year performance:

  * Revenue trends
  * Profit trends
* Compared financial consistency across companies

---

## 📊 Key Insights

* High-growth companies often exhibit lower profit margins due to reinvestment strategies
* Companies with strong ROE typically maintain higher profitability margins
* Extreme ROE values were observed in cases of low equity, requiring outlier filtering for meaningful comparisons
* Cash flow analysis revealed differences between accounting profit and actual liquidity

---

## 🛠️ Tools & Technologies

* **SQL (PostgreSQL)**

  * Joins, aggregations, window functions
* **Excel**

  * Data structuring and reporting

---

## 🚀 Outcomes

* Automated financial analysis pipeline using SQL
* Reduced manual analysis effort through structured queries
* Generated scalable insights across thousands of companies
* Built a foundation for further financial modeling and analysis

---

## 📌 Future Improvements

* Add industry-level segmentation
* Incorporate quarterly (QoQ) analysis
* Build interactive dashboards using BI tools (Power BI / Tableau)
* Enhance anomaly detection for financial metrics

---

## 📎 Project Structure

```
financial-analysis-project/
│
├── data/
├── sql/
├── excel/
└── README.md
```

---

## 🧠 Key Learnings

* Handling large-scale financial datasets
* Applying SQL for analytical workflows
* Understanding financial ratios and their implications
* Importance of data cleaning and outlier handling in financial analysis

---


