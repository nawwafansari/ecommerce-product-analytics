# SQL Analysis Execution & Validation Report

## 1. Purpose

This report documents the execution and validation of ten SQL analyses performed on the cleaned UCI Online Retail dataset. It summarises dataset verification, customer retention findings, revenue contribution, and the corresponding CSV result files.

## 2. Execution Note

The ten SQL analyses were executed against the cleaned dataset using an in-memory SQLite environment. The SQL logic was adapted where needed for SQLite syntax, notably date extraction and numeric casting.

**The Microsoft SQL Server T-SQL file in `SQL-Queries.sql` was not executed verbatim in Microsoft SQL Server.**

This report therefore documents the execution of the adapted analysis logic and its results. It does not claim SQL Server execution.

## 3. Dataset Verification

- Transaction-line rows: 392,692
- Identifiable customers: 4,338
- Distinct invoices: 18,532
- First transaction: 2010-12-01 08:26:00
- Last transaction: 2011-12-09 12:50:00

## 4. Customer Retention Findings

- Total customers analysed: 4,338
- Repeat customers (2+ distinct invoices): 2,845
- Repeat-customer share: 65.58%
- One-time customers: 1,493 (34.42%)
- Average distinct invoices per customer: 4.27
- Median distinct invoices per customer: 2

## 5. Revenue Contribution

- Repeat customers: £8,273,219.33 (93.09%)
- One-time customers: £613,989.56 (6.91%)

Revenue is gross positive-sales revenue from the supplied cleaned file. Cancellation reversals have not been reconciled, so these figures must not be described as net revenue.

## 6. Interpretation

1. In this dataset, 65.58% of identified customers made at least two distinct purchases during the full observation period.
2. The median customer made two purchases, while the mean was 4.27, indicating that purchase frequency is unevenly distributed and some customers purchased substantially more often.
3. Repeat customers contributed 93.09% of gross positive-sales revenue. This is a descriptive association, not proof that a retention feature caused higher revenue.
4. The repeat-customer share is not a fixed 30-, 60-, or 90-day retention rate. Customers entered the dataset at different times and had unequal opportunities to return.
5. The data covers a UK retailer from 1 December 2010 to 9 December 2011. It is historical and should not be treated as a direct representation of today's Indian e-commerce market.

## 7. Result Files

Each numbered CSV contains the output of one of the ten analyses:

- `01_dataset_verification.csv`
- `02_missing_values.csv`
- `03_customer_purchase_counts.csv`
- `04_customer_type_split.csv`
- `05_repeat_purchase_rate.csv`
- `06_average_median_invoices.csv`
- `07_revenue_by_customer_type.csv`
- `08_monthly_activity.csv`
- `09_customer_level_summary.csv`
- `10_first_purchase_cohorts.csv`

## 8. Validation Scope

The validation covers the recorded dataset checks, customer-level calculations, repeat-purchase classification, revenue calculations, and the documented analysis outputs.

The original T-SQL script has not been independently executed in Microsoft SQL Server. Validation should therefore be understood within the SQLite execution environment and the documented adaptations.

## 9. Status

Ten SQL analyses executed using SQLite. Dataset checks, customer retention calculations, revenue contribution analysis, and CSV result documentation completed.
