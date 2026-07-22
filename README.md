# Banking Analytics Data Warehouse using dbt Core & Databricks
![dbt Core](https://img.shields.io/badge/dbt-Core-FF694B?logo=dbt&logoColor=white)
![Databricks](https://img.shields.io/badge/Databricks-EF3E42?logo=databricks&logoColor=white)
![Delta Lake](https://img.shields.io/badge/Delta-Lake-00ADD8?logo=delta&logoColor=white)
![Python](https://img.shields.io/badge/Python-3776AB?logo=python&logoColor=white)
![SQL](https://img.shields.io/badge/SQL-025E8C?logo=postgresql&logoColor=white)
![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)

## Project Overview

This project demonstrates how to build a production-style Banking Analytics Data Warehouse using dbt Core and Databricks (Unity Catalog) following modern Analytics Engineering best practices.

Raw banking transaction data is transformed into an analytics-ready Star Schema that supports business reporting, historical analysis, and downstream Business Intelligence tools.

The project emphasizes building a scalable, modular, and maintainable ELT pipeline by combining dbt's transformation capabilities with Delta Lake's storage optimizations.

---

## Key Features
- Layered architecture
- Incremental models
- SCD Type 2 Snapshots
- Data Quality Testing
- Delta Lake Optimization
- Reporting Models

---

# Business Problem

Banks process millions of transactions every day across multiple payment channels. Raw operational data is typically stored in separate source systems and is not optimized for analytical workloads.

Business users need fast and reliable answers to questions such as:

Which customers generate the highest transaction volume?
Which merchant categories contribute the most revenue?
What are the monthly transaction trends?
Which customer segments are the most valuable?
How do spending patterns vary by card type?
How has customer credit information changed over time?

Querying raw datasets directly is inefficient because:

Data formats are inconsistent
Business logic is duplicated across reports
Historical changes are not preserved
Large tables result in slow analytical queries
Data quality cannot be guaranteed

To address these challenges, this project builds an analytics-ready data warehouse using dbt and Databricks that provides standardized, tested, and optimized data models for reporting.

---

## Solution Architecture

![alt text](mermaid-diagram.png)

---
# Data Flow

1.Raw banking datasets are ingested into Databricks Unity Catalog.
2.dbt staging models clean and standardize the source data.
3.Dimension tables transform business entities into reusable lookup tables.
4.Incremental fact tables store transactional data efficiently.
5.Reporting models aggregate data for dashboards and business analysis.
6.Power BI (or any BI tool) consumes analytics-ready datasets.

# Technology Stack

| Technology | Purpose |
|------------|----------|
| Databricks | Data Platform |
| Unity Catalog | Data Governance & Catalog |
| dbt Core | Data Transformation |
| SQL | Transformations |
| Delta Lake | Storage Format |
| Python | Environment & Automation |
| Git | Version Control |
| GitHub | Repository |


---

# Project Structure

```

banking_analytics_dbt/ 
│ 
├── models/ 
│ ├── staging/ 
│ │ ├── stg_transactions.sql 
│ │ ├── stg_customers.sql 
│ │ ├── stg_cards.sql 
│ │ ├── stg_merchants.sql 
│ │ └── source.yml 
│ │ 
│ ├── marts/ 
│ │ ├── dimensions/ 
│ │ │ ├── dim_customer.sql 
│ │ │ ├── dim_cards.sql 
│ │ │ ├── dim_merchant.sql 
│ │ │ ├── dim_date.sql 
│ │ │ └── dimension.yml 
│ │ │ 
│ │ └── facts/ 
│ │   ├── fact_transactions.sql 
│ │   └── fact_transactions.yml 
├── snapshots/ 
│ └── customer_snapshot.sql 
│ 
├── tests/ 
│ ├── no_null_transaction_timestamp.sql 
│ └── ... 
│ 
├── macros/ 
│ 
├── dbt_project.yml 
├── packages.yml 
├── README.md 
└── .gitignore

```

# DBT Lineage Graph

![alt text](image.png)

---

# Star Schema

The project follows a dimensional modeling approach where descriptive business entities are stored in dimension tables and transactional events are stored in a centralized fact table

![alt text](<mermaid-diagram (1).png>)


## Dimension Tables 
| Dimension | Description |
|------------|----------|
|dim_customer | Customer demographic and financial information |
|dim_cards | Customer card details and card attributes |
|dim_merchant | Merchant category information |
|dim_date | Calendar dimension used for time-based analysis |

## Fact Table
| Fact | Description |
|------------|----------|
|Fact Table | Description |

fact_transactions	Stores banking transactions linked to all dimensions

This star schema minimizes joins between transactional tables while providing fast analytical queries for reporting tools.
---

# Data Warehouse Layers

## Raw Layer

The Raw Layer stores source datasets exactly as received from upstream systems.

No transformations are applied at this stage.

Tables

- transactions
- users_data
- cards_data
- mcc_codes
- train_fraud_labels

Responsibilities

- Preserve raw data
- Support data lineage
- Enable source freshness monitoring
- Provide reproducible transformations

---

## Staging Layer

The Staging Layer standardizes raw data into a consistent format suitable for downstream transformations.

# Transformations

- Column renaming
- Data type conversions
- Currency formatting cleanup
- Boolean normalization
- Null handling
- Business-friendly column names
- PII masking (where applicable)

# Models

- stg_transactions
- stg_customers
- stg_cards
- stg_merchants

The staging layer ensures downstream models consume clean and standardized datasets.
---

## Dimension Layer

Dimension models represent descriptive business entities used for reporting.

# Dimension Models

# dim_customer

Contains customer attributes including:

- Age Group
- Income Band
- Credit Rating

# dim_cards

Contains card-related information including:

- Card Brand
- Card Type
- Credit Limit Band
- Chip Indicator
- Dark Web Indicator
- dim_merchant

Contains merchant classification information.

# dim_date

Provides a fully populated calendar dimension supporting:

- Year
- Quarter
- Month
- Week
- Day
- Day of Week

---

## Fact Layer

The central fact table stores banking transactions.

# Model

# fact_transactions

Characteristics
- Incremental Materialization
- Delta Lake MERGE Strategy
- Unique Key: transaction_id
- Optimized for analytical workloads
- Supports late-arriving transactions

Each transaction references all dimensions through foreign keys, forming the central component of the star schema.

---
## Reporting Layer

Reporting models provide business-ready datasets optimized for BI tools.

Example reporting models include:

- Customer Spending Analysis
- Merchant Revenue Analysis
- Monthly Transaction Summary
- Fraud Analysis
- Executive Dashboard Metrics

These models aggregate transactional data into meaningful business metrics, reducing the complexity of analytical queries and improving dashboard performance.

# Incremental Loading

The fact_transactions model is materialized using dbt Incremental Materialization with Delta Lake's MERGE strategy.

Instead of rebuilding the entire fact table during every execution, only new and updated records are processed. This significantly reduces execution time, compute costs, and storage overhead while ensuring data consistency.

# Why Incremental Models?

Large transactional datasets continue to grow over time. Rebuilding millions of rows every day is inefficient.

Incremental models solve this problem by processing only the data that has changed since the previous run.

- Benefits
- Faster execution
- Lower compute cost
- Reduced storage I/O
- Suitable for large-scale datasets
- Production-ready pipeline design

## MERGE Strategy

This project uses the Delta Lake MERGE strategy for incremental loading.

The unique business key is:

- transaction_id

During execution, dbt generates a Delta Lake MERGE statement.

## What happens during each run?

# New Transactions

If a transaction does not exist in the target table:

A new row is inserted.

# Updated Transactions

If the transaction already exists:

Existing values are updated.
Duplicate rows are avoided.
Latest business information is preserved.

## Handling Late Arriving Data

# Configurable Buffer Window

Instead of filtering only today's data, the incremental model reprocesses a configurable number of recent days.

Conceptually:
```
WHERE transaction_timestamp >=
current_date - buffer_window
```

This allows dbt to:

- Re-read recent partitions
- Detect delayed transactions
- Merge new records
- Update changed records
- Prevent duplicate data
# Benefits
- Captures late-arriving transactions
- Improves data completeness
- Eliminates unnecessary full refreshes
- Maintains efficient incremental execution

---

## Slowly Changing Dimensions (SCD Type 2)

Customer attributes such as income or credit score can change over time.

Simply updating these values would overwrite historical information.

To preserve history, this project implements Slowly Changing Dimension (SCD Type 2) using dbt Snapshots.


## Benefits
- Historical reporting
- Customer lifecycle analysis
- Auditability
- Regulatory compliance
- Time-travel analysis

---

## Data Quality Strategy

Data quality is enforced throughout the project using dbt's built-in testing framework together with custom SQL-based validations.

All tests are executed automatically after transformations to ensure the warehouse remains reliable and analytics-ready.

# unique

Validates that a column contains only unique values.

Used primarily for primary keys including:

- transaction_id
- customer_id
- card_id
- date_key
# Purpose
- Prevent duplicate business entities
- Maintain primary key integrity
- Improve join reliability

# not_null

Ensures mandatory business columns are populated.

Examples include:

- Customer IDs
- Transaction Amounts
- Merchant Codes
- Credit Ratings

# Purpose

- Prevent incomplete records
- Improve reporting accuracy
- Maintain data consistency

# relationships

Ensures referential integrity between fact and dimension tables.

Examples:

| Fact Column | Dimension Column |
|------------|----------|
|customer_id | dim_customer.customer_id |
|card_id | dim_cards.card_id |
|merchant_category_code | dim_merchant.merchant_category_code |
|date_key | dim_date.date_key |

# Purpose
- Prevent orphan records
- Validate foreign key relationships
- Maintain star schema consistency

# accepted_values

Restricts columns to predefined business values.

Examples:
- Boolean fields (true, false)
- Card attributes
- Customer categories

# Purpose

- Enforce business rules
- Prevent invalid categorical values
- Improve analytical consistency

# Custom Singular Tests

Some validations are unique to this project and cannot be expressed using generic dbt tests.

Examples include:

- Transactions with missing timestamps
- Invalid business logic
- Custom integrity checks

# Benefits

- Extends dbt testing capabilities
- Validates business-specific rules
- Detects domain-specific data issues

# Delta Lake Optimization

Several optimization techniques are implemented to improve query performance and reduce execution time on Delta Lake.

# Incremental Merge Strategy

Only new and modified records are processed instead of rebuilding the complete fact table.

# Benefits

- Reduced execution time
- Lower compute cost
- Faster deployments

# Year / Month Partitioning

Fact tables are partitioned by transaction year and month.

# Benefits

- Partition pruning
- Reduced data scanned
- Faster analytical queries

# OPTIMIZE

Delta Lake's OPTIMIZE command compacts multiple small files into larger files.

# Benefits

- Reduced file fragmentation
- Improved read performance
- Better storage efficiency

# ZORDER

ZORDER physically clusters related data based on commonly filtered columns such as:

- customer_id
- merchant_category_code

# Benefits

- Better file pruning
- Reduced disk I/O
- Faster query execution

# Implemented

- Partitioning
- OPTIMIZE
- ZORDER
- ANALYZE TABLE

to improve query and merge performance.

## ANALYZE TABLE

Statistics are collected using ANALYZE TABLE.

These statistics help the Databricks query optimizer generate efficient execution plans.

# Benefits

- Better join strategies
- Improved query optimization
- Faster analytical workloads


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
# Setup


## Prerequisites

Before running this project, ensure the following are installed:

- Python 3.10+
- dbt core 1.11 +
- Git
- Databricks SQL Warehouse access


---

## 1. Clone the Repository

```bash
git clone https://github.com/<your-username>/banking_analytics_dbt.git

cd banking_analytics_dbt
```

---

## 2. Create a Virtual Environment

Windows

```bash
python -m venv venv
venv\Scripts\activate
```

Linux / macOS

```bash
python3 -m venv venv
source venv/bin/activate
```

---

## 3. Install Project Dependencies

```bash
pip install -r requirements.txt
```

---

## 4. Configure dbt Profile

Create the following directory if it doesn't exist:

### Windows

```
C:\Users\<your-username>\.dbt\
```

### Linux / macOS

```
~/.dbt/
```

Inside that directory, create a file named:

```
profiles.yml
```

Update your profiles.yml with your Databricks connection details.

banking_analytics:

  target: dev

  outputs:

    dev:

      type: databricks

      host: <workspace-url>

      http_path: <sql-warehouse-http-path>

      token: <personal-access-token>

      catalog: banking_analytics

      schema: analytics

      threads: 4

---

## 5. Verify the Connection

```bash
dbt debug
```

---

## 6. Run the Project

Build all models:

```bash
dbt build
```

Or run specific models:

```bash
dbt run --select staging
```

## dbt Documentation

dbt automatically generates project documentation and a complete model lineage graph.

Generate documentation:

dbt docs generate

Serve documentation locally:

dbt docs serve

Open:

http://localhost:8080

The generated documentation includes:

- Model descriptions
- Column descriptions
- Data lineage (DAG)
- Source metadata
- Test coverage
- Model dependencies
- Documentation search

---

# Author

Nanda Krishna Myaka

Azure Data Engineer | Analytics Engineering

myakanandhakrishna@gmail.com
