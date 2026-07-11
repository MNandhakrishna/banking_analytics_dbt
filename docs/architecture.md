# Architecture

## Technology Stack

- Databricks
- Unity Catalog
- dbt Core
- SQL
- Delta Lake
- Git
- GitHub

---

## Project Architecture

```
                Raw Layer
                     │
                     ▼
              Staging Layer
                     │
                     ▼
             Dimension Models
                     │
                     ▼
         Incremental Fact Table
                     │
                     ▼
              Reporting Models
```

---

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

Responsibilities

- Rename columns
- Standardize formats
- Convert data types
- Remove "$"
- Mask card numbers

---

## Dimension Layer

Created

- dim_customer
- dim_card
- dim_merchant
- dim_date

Contains business attributes such as:

- Age Group
- Income Band
- Credit Rating
- Merchant Group

---

## Fact Layer

fact_transactions

Implemented using

- Incremental Model
- Merge Strategy
- Buffer Window
- Partitioning

---

## Reporting Layer

Created

- customer_spending
- merchant_analysis
- monthly_transaction_summary
- fraud_analysis
- executive_dashboard

---

## Data Quality

Implemented dbt generic tests:

- unique
- not_null

---

## Historical Tracking

Implemented SCD Type 2 using dbt Snapshots.

---

## Performance Optimization

Implemented:

- Partitioning
- OPTIMIZE
- ZORDER
- ANALYZE TABLE