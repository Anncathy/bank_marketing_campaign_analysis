# Portuguese Bank Term-Deposit Marketing Campaign Analysis

## Project Overview
This project analyzes historical telephone marketing campaign records from a Portuguese banking institution to help the Campaign Manager evaluate past campaign performance, compare subscription rates across customer and contact groups, and identify data limitations before launching future campaigns.

- **Dataset:** UCI Bank Marketing Dataset (`bank-additional-full.csv` — 41,188 records, 21 columns)
- **Tools Used:** PostgreSQL, pgAdmin 4, SQL, Markdown, CSV
- **Role:** Junior Data Analyst

---

## Key Business Questions Answered
1. **Overall Performance:** How many total campaign contact records exist, how many resulted in a term-deposit subscription (`y = 'yes'`), and what was the overall subscription rate?
2. **Segment Comparisons:** Do subscription rates differ by contact method (`cellular` vs. `telephone`), month, job category, age group, or number of campaign calls?
3. **Historical Context:** How does previous campaign history (`poutcome`, `pdays`) relate to current subscription outcomes?
4. **Data Quality & Limitations:** What anomalies, placeholder codes, or structural limits exist in the dataset that affect business decisions?

---

## Repository Structure
bank-marketing-campaign-analysis/
├── source/
│   └── bank-additional-full.csv                 # Raw, untouched source dataset (semicolon-delimited)
├── sql/
│   └── 01_complete_setup_and_quality_checks.sql # Commented SQL scripts for schema setup, loading & validation
└── work/
    ├── 01_business_understanding.md             # Business goals, KPIs, and dataset limitations
    ├── business_question_plan.csv               # Structured investigation plan across 9+ core questions
    ├── data_receipt_log.md                      # Source import verification log
    ├── data_inventory.md                        # Column inventory (categorical vs. numeric fields)
    ├── data_observations.md                     # Exploratory findings from GROUP BY queries
    ├── quality_review.md                        # Missing-value checks, regex validation, and field meanings
    └── data_quality_issue_log.csv               # Summary log of data quality findings and analyst decisions

---

## Key Initial Findings & Data Hygiene Decisions
- **Baseline Campaign Performance:** Out of **41,188** contact records, **4,640 (`11.27%`)** resulted in a subscription (`y = 'yes'`) and **36,548 (`88.73%`)** resulted in `no`.
- **No Unique Customer ID:** The dataset lacks a `customer_id` field; counts represent *contact records* rather than guaranteed unique individuals.
- **Placeholder Code (`pdays = 999`):** Appears in **39,673 (`96.3%`)** records and indicates a client was *never previously contacted*, not 999 elapsed days.
- **Preserving `'unknown'` Labels:** Zero SQL `NULL` or blank values exist in core fields, while literal `'unknown'` categories (e.g., 330 records in `job`) are preserved as valid groups rather than deleted.
- **Post-Call Leakage (`duration`):** Call length in seconds is only known after a call ends and is excluded from pre-call targeting recommendations.

---

## How to Reproduce This Work
1. Create a PostgreSQL database named `bank_marketing` and run `sql/01_complete_setup_and_quality_checks.sql` step-by-step in pgAdmin 4.
2. Import `source/bank-additional-full.csv` into `raw.bank_marketing` using UTF-8 encoding, headers enabled, and semicolon (`;`) as the delimiter.
3. Review the documented findings and quality decisions inside the `work/` directory.
