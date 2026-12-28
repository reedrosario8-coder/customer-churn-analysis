# Customer Churn Analysis (SQL)

## Project overview
A beginner-level SQL portfolio project using Google BigQuery and the Telco Customer Churn dataset. It explores overall churn and compares churn rates by contract type, payment method, customer tenure and internet service.

- **Dataset size:** 7,043 customer records
- **Tool:** Google BigQuery (SQL)
- **Business question:** Which customer groups have the highest observed churn rates, and where could a business investigate retention improvements?

## Key findings

| Segment | Customers | Churned | Churn rate |
|---|---:|---:|---:|
| Overall | 7,043 | 1,869 | 26.54% |
| Month-to-month contract | 3,875 | 1,655 | 42.71% |
| One-year contract | 1,473 | 166 | 11.27% |
| Two-year contract | 1,695 | 48 | 2.83% |
| Bank transfer (automatic) | 1,544 | 258 | 16.71% |
| Mailed check | 1,612 | 308 | 19.11% |
| Electronic check | 2,365 | 1,071 | 45.29% |
| Credit card (automatic) | 1,522 | 232 | 15.24% |
| New tenure (0–12 months) | 2,186 | 1,037 | 47.44% |
| Relatively new (13–24 months) | 1,024 | 294 | 28.71% |
| Established (25–48 months) | 1,594 | 325 | 20.39% |
| Long-term (49–72 months) | 2,239 | 213 | 9.51% |
| Fiber optic | 3,096 | 1,297 | 41.89% |
| DSL | 2,421 | 459 | 18.96% |
| No internet service | 1,526 | 113 | 7.40% |

## Recommendations to investigate
1. **Improve early retention:** New customers (0–12 months) have the highest observed tenure-group churn rate. Review onboarding, early support and the first-year experience.
2. **Explore contract differences:** Month-to-month customers have a higher observed churn rate than customers on longer contracts. Investigate pricing, flexibility and customer mix.
3. **Review electronic-check experience:** This group has the highest observed payment-method churn rate. Investigate payment friction and customer experience before changing payment options.
4. **Investigate fiber-optic feedback:** Fiber-optic customers have a higher observed churn rate than DSL customers. Explore service quality, pricing, outages and expectations.

## SQL concepts demonstrated
`SELECT`, `FROM`, `GROUP BY`, `ORDER BY`, `COUNT(*)`, `COUNTIF()`, `SAFE_DIVIDE()`, `ROUND()`, `CASE WHEN` and a common table expression (`WITH`).

## How to run
1. Open the table in Google BigQuery.
2. Open `sql/churn_analysis.sql`.
3. If needed, replace the fully qualified table name with your own project, dataset and table.
4. Run each numbered query separately.

## Limitations
These are descriptive comparisons. They do not prove that contract type, payment method, tenure or internet service causes churn. The recommendations are hypotheses for further investigation, not confirmed explanations.

The analysis uses the commonly known **Telco Customer Churn** dataset. The BigQuery table name in the SQL is its current table location; this is not a Netflix customer dataset.

The raw dataset is not included in this repository. Use a properly licensed copy and follow its original terms.

## Repository structure
```text
customer-churn-analysis/
├── README.md
├── .gitignore
└── sql/
    └── churn_analysis.sql
```
