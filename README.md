# Banking Analytics Data Warehouse using dbt Core & Databricks

## Project Overview

This project demonstrates how to build a production-style Banking Analytics Data Warehouse using **dbt Core** and **Databricks (Unity Catalog)**.

The project transforms raw banking transaction data into an analytics-ready Star Schema using modern Analytics Engineering practices such as:

- Layered architecture
- Incremental models
- SCD Type 2 Snapshots
- Data Quality Testing
- Delta Lake Optimization
- Reporting Models

---

# Business Problem

Banks generate millions of transactions every month along with customer, card, and merchant information.

Business users need to answer questions such as:

- Which customers spend the most?
- Which merchant categories generate the highest revenue?
- Which age group performs the highest number of transactions?
- Monthly revenue trends
- Failed transaction analysis

Instead of querying raw files directly, this project builds an analytics-ready warehouse.

---

# Technology Stack

| Technology | Purpose |
|------------|----------|
| Databricks | Data Platform |
| Unity Catalog | Data Governance |
| dbt Core | Data Transformation |
| SQL | Transformations |
| Git | Version Control |
| GitHub | Repository |

---

# Architecture

```

CSV Files

↓

Databricks Raw Layer

↓

dbt Staging Layer

↓

Dimension Models

↓

Incremental Fact Table

↓

Reporting Models

↓

Power BI

```

---

# Project Structure

```

banking_dbt/

models/
├── staging/
├── intermediate/
├── marts/
│ ├── dimensions/
│ └── facts/
├── reporting/

snapshots/

tests/

macros/

```

# DBT Lineage Graph

![alt text](image.png)

---

# Star Schema

```

               dim_customer

                     ▲

                     │

dim_date ◄── fact_transactions ──► dim_card

                     │

                     ▼

              dim_merchant

```

---

# Data Warehouse Layers

## Raw Layer

Stores source data exactly as received.

Tables

- transactions
- users_data
- cards_data
- mcc_codes
- train_fraud_labels

---

## Staging Layer

Performs

- Rename columns
- Data type conversions
- Remove "$"
- Boolean conversions
- Card masking

---

## Dimension Layer

Created

- dim_customer
- dim_card
- dim_merchant
- dim_date

Business logic includes

- Age Groups
- Income Bands
- Credit Rating
- Merchant Groups
- Credit Limit Bands

---

## Fact Layer

Fact Table

fact_transactions

Features

- Incremental Model
- Merge Strategy
- Buffer Window
- Partitioning
- Date Dimension Key

---

# Incremental Loading

Implemented using

```sql
materialized='incremental'
incremental_strategy='merge'
unique_key='transaction_id'
```

A configurable 7-day buffer window handles late-arriving data.

---

# Delta Lake Optimization

Implemented

- Partitioning
- OPTIMIZE
- ZORDER
- ANALYZE TABLE

to improve query and merge performance.

---

# Data Quality

Implemented dbt Generic Tests

- unique
- not_null

for critical business columns.

---

# Slowly Changing Dimension

Implemented **SCD Type 2** using dbt Snapshots.

Tracks historical changes for

- Yearly Income
- Credit Score
- Total Debt
- Per Capita Income

---

# Reporting Models

Created

- customer_spending
- merchant_analysis
- monthly_transaction_summary
- fraud_analysis
- executive_dashboard

---

# Project Workflow

Raw

↓

Staging

↓

Dimensions

↓

Fact

↓

Reporting

↓

Dashboard

---

# Future Improvements

- CI/CD using GitHub Actions
- Power BI Dashboard
- Data Freshness Monitoring
- Unit Tests
- dbt Packages

---

# Author

Nanda Krishna Myaka

Azure Data Engineer | Analytics Engineering
