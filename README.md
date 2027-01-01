# Credit Card Fraud Analysis (Simulated 2026 Data)

**Tools:** SQL · Excel · Tableau Public
**Live dashboard:** [View on Tableau Public
(https://public.tableau.com/views/GauravJadejaCreditCardFraudAnalysis/Recommendations?:language=en-US&:sid=&:redirect=auth&:display_count=n&:origin=viz_share_link)

![Overview dashboard](Images/overview.png)

## Summary

I analyzed 100,000 simulated credit card transactions from 2026 to find where fraud concentrates and whether a few simple rules could catch it. Fraud affected 2,055 transactions (2.06%) and caused about $279,842 in recorded losses. Three screening rules flag about 11% of transactions and catch about 62% of losses in a held-out test period (Oct–Dec).

## Key Findings

- **Channel:** Online fraud runs at about 3.18%, against about 0.80% in-store.
- **Category:** Online Retail has the highest fraud rate (3.32%), roughly 2.5× Education (1.32%).
- **Country:** Romania, Russia, Nigeria and China run at 9.9% to 12.9%, against 0.35% for the USA.
- **Time of day:** Fraud is about 8.5% between 1 and 4 a.m., against about 2% in the rest of the day. Day of week matters much less.

![Where and When dashboard](images/02_where_and_when.png)

## Screening Rules

Rules were tested on Jan–Sep (train) and Oct–Dec (test):

1. Transaction in a high-risk country
2. Online or app transaction between midnight and 5 a.m.
3. International online transaction above 2× the customer's average amount

| Metric | Train (Jan–Sep) | Test (Oct–Dec) |
|---|---|---|
| Transactions flagged | 11.5% | 11.3% |
| Precision | 7.7% | 7.9% |
| Transaction recall | 43.8% | 41.3% |
| Losses caught | 64.4% | 62.4% |

## Recommendations

1. **Verify, don't decline.** About 92% of flagged transactions are legitimate, so use step-up verification (such as a one-time code) instead of automatic declines.
2. **Target the risk.** Prioritize online activity between 1 and 4 a.m. and transactions tied to high-risk countries.
3. **Re-test quarterly.** Confirm the rules still hold on new data.

![Recommendations dashboard](images/03_recommendations.png)

## Method

- **SQL:** Aggregations, rule logic, and the train/test split.
- **Excel:** Cross-checks of the SQL results.
- **Tableau Public:** Three dashboards (Overview, Where and When, Recommendations).

## Limitations

- The data is simulated, so the figures are illustrative and not real-world estimates.
- I chose the rules after reviewing the full year of data, so the Oct–Dec test is not fully independent.
- Precision is low (about 8%), which is why I recommend step-up checks and not blocking.
- Some heatmap cells, especially overnight, rest on few transactions and are noisy.

## Repository Contents

- `sql/` – queries
- `data/` – exported CSVs used in Tableau
- `excel/` – cross-check workbook
- `images/` – dashboard screenshots
