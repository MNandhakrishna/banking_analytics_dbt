# Business Problem

## Overview

Banks generate millions of transactions every month along with customer, card, and merchant information. Raw transactional data is difficult to analyze directly because it is spread across multiple datasets and lacks business-friendly structures.

The goal of this project is to build an analytics-ready data warehouse that enables business users to analyze customer spending, merchant performance, transaction trends, and failed transactions efficiently.

---

## Business Objectives

The warehouse answers business questions such as:

- Which customers spend the most?
- Which age group generates the highest spending?
- Which merchant categories generate the highest revenue?
- What are the monthly transaction trends?
- Which transaction methods have the highest failure rates?
- How can historical customer changes be tracked over time?

---

## Solution

To solve these problems, I built a production-style Banking Analytics Data Warehouse using dbt Core and Databricks.

The solution includes:

- Layered data architecture
- Star Schema
- Incremental fact loading
- SCD Type 2 snapshots
- Data quality testing
- Reporting models
- Delta Lake optimization

The final warehouse provides clean, reusable, and analytics-ready datasets for reporting and dashboarding.