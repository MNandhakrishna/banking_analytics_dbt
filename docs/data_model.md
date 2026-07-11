# Data Model

## Star Schema

```
               dim_customer

                     ▲

                     │

dim_date ◄── fact_transactions ───► dim_card

                     │

                     ▼

              dim_merchant
```

---

## Fact Table

### fact_transactions

Grain:

One record represents one banking transaction.

Primary Key

- transaction_id

Foreign Keys

- customer_id
- card_id
- merchant_category_code
- date_key

Measures

- transaction_amount

Attributes

- transaction_method
- transaction_timestamp
- merchant_id
- transaction_error

---

## Dimension Tables

### dim_customer

Contains:

- Customer Details
- Age Group
- Income Band
- Credit Rating

---

### dim_card

Contains:

- Card Brand
- Card Type
- Credit Limit
- Credit Limit Band
- Chip Availability

---

### dim_merchant

Contains:

- Merchant Category
- Merchant Description
- Merchant Group

---

### dim_date

Contains:

- Date
- Year
- Month
- Quarter
- Week
- Weekend Flag

---

## Snapshot

customer_snapshot

Implements Slowly Changing Dimension Type 2.

Tracks historical changes for:

- Yearly Income
- Credit Score
- Total Debt
- Per Capita Income