# Olist Brazilian E-Commerce — BI & SQL Analytics Capstone

A complete data-backed portfolio project using the supplied Olist public dataset (nine CSV tables), PostgreSQL SQL and Python.

## Results snapshot
- Delivered orders: **96,478**
- Delivered item GMV: **BRL 13,221,498.11** (freight excluded)
- Average item GMV per delivered order: **BRL 137.04**
- Repeat customer rate: **3.00%**
- Average review score: **4.16/5**
- Average delivery time: **12.56 days**
- Delivered orders later than estimate: **8.11%**
- Inactivity proxy (>180 days): **59.18%**

These are calculated from the included source data. Definitions and caveats are in `docs/executive_report.pdf`.

## Repository layout
- `data/raw/`: nine original CSV tables
- `data/processed/`: delivered order-item analysis table
- `sql/`: reusable PostgreSQL analyses
- `outputs/tables/`: computed KPI and analysis CSVs
- `outputs/charts/`: generated PNG charts
- `docs/executive_report.pdf`: executive report with actual findings

## Run locally
Python 3.10+ recommended.
```bash
python -m venv .venv
# Windows: .venv\\Scripts\\activate
# macOS/Linux: source .venv/bin/activate
pip install -r requirements.txt
```
Create PostgreSQL database `olist_analytics`, load CSVs using your preferred import workflow, then execute SQL files in order. The Python analysis notebook is provided in `notebooks/olist_eda.ipynb`.

## Metric definitions
- GMV = sum of `price` on delivered order items; freight is excluded.
- Repeat customer = customer_unique_id with 2+ distinct delivered orders.
- Cohort retention = cohort customers with a delivered order in each subsequent calendar month divided by cohort size.
- Inactivity proxy = last delivered order more than 180 days before dataset's maximum delivered purchase timestamp; not contractual churn.
- Anomaly flag = daily item GMV outside mean ± 3 population standard deviations; not proof of fraud or incident.

## Dataset attribution and terms
Olist Brazilian E-Commerce Public Dataset. Original dataset page: https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce
Review and comply with the dataset's applicable CC BY-NC-SA 4.0 terms. Retain attribution. Do not use the dataset or derived artifacts commercially without confirming the license permits the intended use.

## Limitations
Historical Brazilian marketplace data; not live. Customer unique IDs are used for cross-order customer analysis. Descriptive associations do not establish causality. The dataset has no explicit churn label.
