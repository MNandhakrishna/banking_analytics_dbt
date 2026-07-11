# Project Workflow

## Step 1

Upload source CSV files into Unity Catalog Raw Schema.

```
CSV Files

↓

Raw Tables
```

---

## Step 2

Run dbt Staging Models.

Tasks:

- Rename columns
- Remove "$"
- Convert data types
- Mask card numbers
- Standardize data

```
Raw

↓

Staging
```

---

## Step 3

Build Dimension Models.

Created:

- dim_customer
- dim_card
- dim_merchant
- dim_date

Business logic:

- Age Groups
- Income Bands
- Credit Rating
- Merchant Groups

---

## Step 4

Build Fact Table.

Implemented:

- Incremental Loading
- Merge Strategy
- Partitioning
- Buffer Window

```
Dimensions

↓

Fact Transactions
```

---

## Step 5

Run Snapshots.

Implements:

- SCD Type 2

Tracks customer history over time.

---

## Step 6

Build Reporting Models.

Created:

- customer_spending
- merchant_analysis
- monthly_transaction_summary
- fraud_analysis
- executive_dashboard

---

## Step 7

Run Data Quality Tests.

Implemented:

- unique
- not_null

Validate model integrity before reporting.

---

## Step 8

Generate Documentation.

Commands:

```bash
dbt docs generate
dbt docs serve
```

Provides:

- Model Lineage
- Documentation
- Dependencies

---

## Final Architecture

```
Raw

↓

Staging

↓

Dimensions

↓

Fact

↓

Snapshots

↓

Reporting

↓

Power BI
```