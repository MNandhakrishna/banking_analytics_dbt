# Star Schema

## Overview

The warehouse follows a Star Schema design where one central fact table is connected to multiple dimension tables.

```
                    dim_customer
                          │
                          │
dim_date ───── fact_transactions ───── dim_card
                          │
                          │
                    dim_merchant
```

---

## Fact Table

### fact_transactions

Grain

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

- transaction_timestamp
- transaction_method
- merchant_id
- transaction_error

---

## Dimension Tables

### dim_customer

Contains customer business information including:

- Age Group
- Income Band
- Credit Rating
- Debt-to-Income Ratio

---

### dim_card

Contains

- Card Brand
- Card Type
- Credit Limit
- Credit Limit Band
- Chip Availability

---

### dim_merchant

Contains

- Merchant Category Code
- Merchant Description
- Merchant Group

---

### dim_date

Contains

- Year
- Month
- Quarter
- Week
- Weekend Flag

---

## Snapshot

customer_snapshot

Implements Slowly Changing Dimension Type 2 to preserve historical customer information.

Tracked attributes:

- Per Capita Income
- Yearly Income
- Credit Score
- Total Debt