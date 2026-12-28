# Customer Churn Analysis

## Project Overview

This project analyses customer churn using the Telco Customer Churn dataset, containing 7,043 customer records and 21 columns.

The project follows a two-stage workflow:
1. **Microsoft Excel:** Initial data inspection, cleaning and exploration.
2. **Google BigQuery:** SQL analysis to identify customer churn patterns.

**Business question:** Which customer groups have the highest churn rates, and where could a business investigate improvements to customer retention?

## Stage 1: Data Cleaning and Exploration — Excel

Before conducting the SQL analysis, I used Excel to inspect and prepare the dataset.

Tasks completed:
- Inspected the dataset structure, containing 7,043 customer records and 21 columns.
- Checked for duplicate customer IDs; no duplicates were found.
- Used `COUNTBLANK` to identify missing values.
- Used `UNIQUE` to explore distinct values in categorical columns.
- Used `ISNUMBER` to check data types.
- Identified 11 missing values in the `TotalCharges` column.
- Replaced the 11 missing values with 0, retaining these customer records because they had not yet accumulated billed charges.

The cleaned dataset was then exported as a CSV file for analysis in BigQuery.

## Stage 2: SQL Analysis — Google BigQuery

Using SQL, I investigated customer churn across four dimensions:

- Contract type
- Payment method
- Customer tenure
- Internet service

### Key Findings

| Segment | Customers | Churned | Churn rate |
|---|---:|---:|---:|
| Overall | 7,043 | 1,869 | 26.54% |
| Month-to-month contract | 3,875 | 1,655 | 42.71% |
| One-year contract | 1,473 | 166 | 11.27% |
| Two-year contract | 1,695 | 48 | 2.83% |
| Electronic check | 2,365 | 1,071 | 45.29% |
| Credit card (automatic) | 1,522 | 232 | 15.24% |
| New customers (0–12 months) | 2,186 | 1,037 | 47.44% |
| Long-term customers (49–72 months) | 2,239 | 213 | 9.51% |
| Fiber optic | 3,096 | 1,297 | 41.89% |
| DSL | 2,421 | 459 | 18.96% |

### Recommendations

1. **Improve early customer retention:** New customers had the highest observed tenure-group churn rate. Review onboarding and first-year customer support.
2. **Investigate contract differences:** Month-to-month customers had substantially higher observed churn than customers on longer contracts.
3. **Review electronic-check payments:** Investigate whether payment experience or other customer characteristics are associated with the higher churn rate.
4. **Investigate fiber-optic service feedback:** Explore pricing, service quality and customer expectations.

## SQL Skills Demonstrated

- `SELECT` and `FROM`
- `GROUP BY` and `ORDER BY`
- `COUNT(*)` and `COUNTIF()`
- `SAFE_DIVIDE()` and `ROUND()`
- `CASE WHEN`
- Common table expressions (`WITH`)

## Excel Skills Demonstrated

- Data inspection and cleaning
- Duplicate checks
- Missing-value identification using `COUNTBLANK`
- Category exploration using `UNIQUE`
- Data-type checks using `ISNUMBER`
- Handling missing values

## Limitations

These findings describe associations in the dataset. They do not establish that any particular contract, payment method or service type causes customer churn.

The recommendations are areas for further investigation rather than proven solutions.

## Repository Structure

```text
customer-churn-analysis/
├── README.md
└── sql/
    └── churn_analysis.sql
```
