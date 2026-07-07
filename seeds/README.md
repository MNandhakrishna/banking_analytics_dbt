# Banking Analytics with dbt and Databricks

## Project Overview

This project demonstrates how to build a production-style banking analytics data warehouse using dbt Core and Databricks.

The project follows a layered architecture consisting of Raw, Staging, Intermediate, Marts, and Reporting layers. The source data consists of banking transactions, customer information, card details, merchant category codes, and fraud labels.

The objective is to transform raw banking data into an analytics-ready star schema that supports business reporting and KPI analysis.

---

## Architecture

```
CSV Files
      │
      ▼
Databricks Raw Layer
      │
      ▼
dbt Staging Models
      │
      ▼
Intermediate Models
      │
      ▼
Star Schema (Dimensions + Fact)
      │
      ▼
Reporting Models
```

---

## Technology Stack

- Databricks
- Unity Catalog
- dbt Core
- SQL
- Git
- GitHub

---

## Dataset

The project uses a public banking transactions dataset containing:

- Customer information
- Card information
- Transaction history
- Merchant category codes
- Fraud labels

---

## Current Progress

### Completed

- Project setup
- Databricks configuration
- Unity Catalog schemas
- Source definitions
- Staging models
- Generic dbt tests
- Git version control

### In Progress

- Dimension models
- Fact model
- Incremental loading
- Reporting layer