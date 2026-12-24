# Dataset Overview

## 1. Dataset Name

UCI Online Retail Dataset

## 2. Source

UCI Machine Learning Repository – Online Retail Dataset

Dataset Reference: https://archive.ics.uci.edu/dataset/352/online+retail

GitHub Sample: https://github.com/rkharwar-nv/dataset_analysis/blob/main/samples/uci-online-retail-sample.csv

## 3. Dataset Description

The UCI Online Retail Dataset contains historical transaction records from a UK-based online retail business.

The original dataset contains 541,909 transaction records covering the period from 1 December 2010 to 9 December 2011.

For this project, a cleaned version containing 392,692 transaction-line records and 4,338 identifiable customers was used for customer behaviour and retention analysis.

## 4. Key Data Fields

| Column | Description |
|---|---|
| InvoiceNo | Unique invoice or transaction number |
| StockCode | Product code |
| Description | Product description |
| Quantity | Number of items purchased |
| InvoiceDate | Transaction date and time |
| UnitPrice | Price per item |
| CustomerID | Customer identifier |
| Country | Customer's country |

## 5. Project Objectives

The dataset was used to:

- Analyse customer purchasing behaviour.
- Identify repeat customers.
- Calculate repeat purchase frequency.
- Understand purchasing patterns over time.
- Analyse customer revenue contribution.
- Explore customer retention opportunities.

## 6. Dataset Suitability

The dataset includes customer identifiers and transaction dates, making it suitable for investigating repeat purchases and customer purchasing behaviour.

The full original dataset was used as the source, while the cleaned dataset was used for detailed SQL analysis.

The smaller GitHub sample is intended only for initial inspection.

## 7. Limitations

- The data represents a UK-based retailer, not the Indian e-commerce market.
- The dataset covers a historical period from 2010 to 2011.
- Customer retention findings are limited to the available transaction history.
- Returns and cancelled transactions require appropriate treatment during analysis.
- The dataset does not directly explain customer motivations or reasons for not returning.

## 8. Status

Dataset selected and cleaned. SQL-based customer behaviour and retention analysis completed using SQLite. Results documented in the Data Insights file, SQL execution and validation report, and numbered CSV outputs.

