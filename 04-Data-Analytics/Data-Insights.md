# Data Insights: Customer Retention Analysis

## Dataset and analysis approach
The analysis uses the cleaned UCI Online Retail dataset, containing 392,692 transaction-line records and 4,338 identifiable customers. The observation period runs from 2010-12-01 08:26:00 to 2011-12-09 12:50:00.

A purchase is counted as a distinct invoice (`InvoiceNo`), not an individual product line. A repeat customer is defined as a customer with at least two distinct invoices during the full observation period.

## Key findings

| Metric | Result |
|---|---:|
| Customers analysed | 4,338 |
| One-time customers | 1,493 (34.42%) |
| Repeat customers | 2,845 (65.58%) |
| Average invoices per customer | 4.27 |
| Median invoices per customer | 2 |
| Repeat-customer gross positive-sales revenue | £8,273,219.33 (93.09%) |
| One-time-customer gross positive-sales revenue | £613,989.56 (6.91%) |

## What the findings suggest
1. **A sizeable one-time segment exists.** About one-third of identified customers placed only one invoice during the observation period. This supports investigating post-purchase engagement and second-purchase opportunities.
2. **Repeat customers account for most observed revenue.** Repeat customers generated 93.09% of gross positive-sales revenue in this dataset. This makes repeat purchasing an important area for further product investigation.
3. **Purchase frequency is uneven.** The mean (4.27 invoices) is higher than the median (2), suggesting a smaller group of frequent purchasers raises the average.
4. **Further investigation is required.** These descriptive results do not identify why customers did or did not return. Interviews, surveys, funnel analysis, and time-based cohort analysis would be needed to test potential causes.

## Product opportunities to investigate
- Relevant post-purchase recommendations.
- Timely, personalised offers for customers who have not yet made a second purchase.
- Easier repeat ordering for frequently purchased items.
- Loyalty or rewards concepts, subject to customer research and impact/effort validation.

These are product hypotheses, not proven solutions. They should be tested before being treated as requirements.

## Important limitations
- The dataset represents a UK non-store retailer and covers 1 December 2010 to 9 December 2011. It is not current Indian e-commerce data.
- Repeat-customer share is calculated across the full observation period. It is **not** a fixed 30-, 60-, or 90-day retention rate.
- Customers first observed near the end of the period had less time to make another purchase.
- Revenue is gross positive-sales revenue. Cancellation reversals have not been reconciled, so it must not be described as net revenue.
- The analysis is descriptive and does not establish causation or prove that any proposed feature will improve retention.

## SQL execution and validation
Ten analysis queries covering dataset checks, customer purchase counts, one-time versus repeat customers, repeat-customer share, invoice frequency, revenue contribution, monthly activity, customer-level summaries, and first-purchase cohorts were executed using SQLite with syntax adapted from the project's SQL logic. The project's `SQL-Queries.sql` file is written in Microsoft SQL Server T-SQL; it has not been executed verbatim in Microsoft SQL Server. See `SQL-Execution-and-Validation-Report.md` and the numbered CSV outputs for results.

## Conclusion
The dataset shows a meaningful one-time customer segment and a strong revenue contribution from repeat customers. The next product step is to investigate the customer journey and validate which friction points or incentives could encourage a second purchase. These findings provide an evidence-based starting point, not a final causal explanation.
