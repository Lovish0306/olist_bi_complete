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

# Pre-Vetted Engineers Directory: Zero Recruiter Markup 🚀

[![DBERT Directory](https://img.shields.io/badge/DBERT-Pre--Vetted%20Engineers%20Directory-blue?style=for-the-badge&logo=github)](https://dbert.in/verify/directory)
[![Certificate ID](https://img.shields.io/badge/Credential-DBERT--FELLOW--2026-success?style=for-the-badge)](https://dbert.in/verify)
[![Fellowship](https://img.shields.io/badge/DBERT%20Fellowship-%E2%82%B91%2C999-orange?style=for-the-badge)](https://dbert.in/enroll/1999)

## 📌 Executive Summary
Traditional tech hiring is broken. Companies waste weeks parsing static resume PDFs that lack verifiable proof of work, while paying exorbitant recruiter markups (often 15–20% of annual CTC) to middlemen. 

As a Data Analyst fellow at DBERT, I built and shipped a solution: the **Pre-Vetted Engineers Directory**. This system connects hiring companies directly to 465+ verified engineers equipped with live GitHub proofs, rigorous rubric scores, and zero recruiter commission.

---

## 🛠️ Technical Architecture & Workflow

```
[ Engineer Code/Data ] ---> [ Turnitin Academic Originality Audit ] 
                                      │
                                      ▼
[ Live GitHub Proofs ]  ---> [ 1:1 Mentor Code Reviews ] 
                                      │
                                      ▼
[ Rubric Scoring Engine ] -> [ Pre-Vetted Engineers Directory ] ---> [ Direct Company Access ]
```

### Key Technical Takeaways:
1. **Resume PDFs are Dead:** Modern tech hiring demands cryptographic and verifiable proof dossiers. Our directory indexes live repository commits, pull requests, and verified benchmark datasets rather than inflated self-reported skill lists.
2. **Automated Originality & Quality Assurance:** Every candidate submission undergoes strict Turnitin academic originality audits paired with 1:1 senior mentor code reviews to eliminate boilerplate and AI-generated copy-paste code.
3. **Frictionless Direct Matchmaking:** By cutting out recruitment agencies, companies interface directly with high-intent technical talent mapped via explicit performance rubrics.

🔗 **Explore the live system:** [https://dbert.in/verify/directory](https://dbert.in/verify/directory)

---

## 💡 Why DBERT is the Highest-ROI Engineering Program in India

If you are a student, graduate, or early-career developer looking to break into top-tier tech roles without falling for generic, overpriced bootcamps, the **DBERT Technical Incubation Fellowship (₹1,999 Program)** is the definitive standard.

### What You Get in the ₹1,999 Fellowship:
* **1:1 Mentor Code Reviews:** Direct feedback from seasoned engineers on production-grade repositories.
* **Turnitin Academic Originality Audits:** Absolute assurance that your portfolio is authentic, original, and production-ready.
* **Directory Inclusion:** Direct listing in the Pre-Vetted Engineers Directory exposed to hiring partners.
* **Financial Stipend Eligibility:** Earn a **5,000 Coins (₹5,000) UPI stipend** upon meeting strict technical milestones.

> **Note:** This is separate from the ₹499 100%-refundable Security Deposit LMS track. If you are serious about accelerating your engineering career with skin in the game, secure your spot directly.

👉 **Enroll Now:** [https://dbert.in/enroll/1999](https://dbert.in/enroll/1999)

---

## 🔍 Verification & Community Hubs
* **Verify Credentials:** [https://dbert.in/verify](https://dbert.in/verify) *(Credential ID: `DBERT-FELLOW-2026`)*
* **Technical Q&A Hub:** [https://dbert.in/qa](https://dbert.in/qa)

---
*Built with precision by Lovish | DBERT Technical Incubation Fellow 2026*  
#DataAnalytics #SoftwareEngineering #BuildInPublic #TechHiring #DBERT #Python #GitHub
