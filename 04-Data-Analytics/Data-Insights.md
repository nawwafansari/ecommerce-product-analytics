# Data Insights: Customer Retention Analysis

## 1. Dataset and Analysis Approach

The analysis uses the cleaned UCI Online Retail dataset, containing 392,692 transaction-line records and 4,338 identifiable customers.

The observation period runs from 2010-12-01 08:26:00 to 2011-12-09 12:50:00.

A purchase is counted as a distinct invoice (`InvoiceNo`), not an individual product line. A repeat customer is defined as a customer with at least two distinct invoices during the full observation period.

## 2. Key Findings

| Metric | Result |
|---|---:|
| Customers analysed | 4,338 |
| One-time customers | 1,493 (34.42%) |
| Repeat customers | 2,845 (65.58%) |
| Average invoices per customer | 4.27 |
| Median invoices per customer | 2 |
| Repeat-customer gross positive-sales revenue | £8,273,219.33 (93.09%) |
| One-time-customer gross positive-sales revenue | £613,989.56 (6.91%) |

## 3. What the Findings Suggest

**1. A sizeable one-time customer segment exists.**

Approximately one-third of identified customers placed only one invoice during the observation period. This creates an opportunity to investigate post-purchase engagement and potential ways to encourage a second purchase.

**2. Repeat customers contribute most observed revenue.**

Repeat customers generated 93.09% of gross positive-sales revenue in this dataset. This highlights the importance of understanding repeat-purchase behaviour.

**3. Purchase frequency is uneven.**

The average number of invoices per customer (4.27) is higher than the median (2), suggesting that a smaller group of frequent purchasers raises the average.

**4. Customer motivations remain unknown.**

The analysis identifies purchasing patterns but does not explain why customers return or stop purchasing. Interviews, surveys, funnel analysis, and time-based cohort analysis would be needed to investigate potential causes.

## 4. Product Opportunities to Investigate

Based on the findings, the following opportunities could be explored:

- Relevant post-purchase recommendations.
- Timely, personalised offers for customers who have not yet made a second purchase.
- Easier access to previously purchased products.
- Simplified repeat ordering for frequently purchased items.
- Loyalty or rewards concepts, subject to customer research and impact/effort validation.

These are product hypotheses, not proven solutions.

## 5. Connection to Proposed Product – Looply

The analysis highlights an opportunity to investigate how customers can be encouraged to make repeat purchases.

Looply is a conceptual product experience designed to make repeat ordering more convenient.

Its core experience focuses on:

- Displaying previously purchased products through a Buy Again feature.
- Helping customers rediscover products.
- Providing a simplified reorder journey.
- Displaying an order summary and confirmation.

The Figma prototype demonstrates this proposed experience through four screens:

**Home → Buy Again → Order Summary → Order Confirmation**

The prototype has not been tested with customers, and its impact on repeat purchases has not been measured.

## 6. Important Limitations

- The dataset represents a UK non-store retailer and covers 1 December 2010 to 9 December 2011. It is not current Indian e-commerce data.
- Repeat-customer share is calculated across the full observation period. It is not a fixed 30-, 60-, or 90-day retention rate.
- Customers first observed near the end of the period had less time to make another purchase.
- Revenue is gross positive-sales revenue. Cancellation reversals have not been reconciled, so it must not be described as net revenue.
- The analysis is descriptive and does not establish causation or prove that any proposed feature will improve retention.

## 7. SQL Execution and Validation

Ten analysis queries covering dataset checks, customer purchase counts, one-time versus repeat customers, repeat-customer share, invoice frequency, revenue contribution, monthly activity, customer-level summaries, and first-purchase cohorts were executed using SQLite with syntax adapted from the project's SQL logic.

The project's `SQL-Queries.sql` file is written in Microsoft SQL Server T-SQL; it has not been executed verbatim in Microsoft SQL Server.

See `SQL-Execution-and-Validation-Report.md` and the numbered CSV outputs for results.

## 8. Conclusion

The dataset shows a meaningful one-time customer segment and a strong revenue contribution from repeat customers.

These findings provide an evidence-based starting point for exploring customer retention opportunities.

The proposed Looply experience translates one such opportunity into a conceptual repeat-purchase journey. Further customer research and usability testing are required to validate the underlying problem and evaluate the proposed solution.
