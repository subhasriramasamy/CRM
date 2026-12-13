<<<<<<< HEAD
# End-to-End CRM Sales Analytics & AI Forecasting Engine


An end-to-end Sales Analytics project combining **Python, PostgreSQL, Machine Learning, and Power BI** to analyze CRM data, predict deal outcomes, and support data-driven sales decisions.

Instead of relying solely on total open pipeline value, this project uses ML-based win probabilities to estimate realistic revenue forecasts, flag at-risk deals, and deliver actionable recommendations through an interactive executive dashboard.

---

## 1. Project Overview

This project addresses three core sales operations challenges:

* **Revenue Forecasting:** Quantifying the gap between unweighted open pipeline value and probability-weighted revenue.
* **Sales Performance:** Evaluating sales representatives across win rate, average deal size, and total revenue contribution.
* **Deal Management:** Identifying risky or stalled opportunities and automating next-best-action recommendations.

### Key Results

| Metric | Result |
| :--- | ---: |
| **Total Historical Revenue** | $10.01M |
| **Historical Win Rate** | 63.15% |
| **Unweighted Open Pipeline** | $3.89M |
| **ML Weighted Forecast** | $2.54M |
| **Model ROC-AUC** | 0.5392 |

---

## 2. Tech Stack

* **Python:** Pandas, NumPy, Scikit-learn, XGBoost
* **Database:** PostgreSQL, SQLAlchemy
* **Business Intelligence:** Power BI, DAX
* **Data Analysis:** SQL (CTEs, Window Functions), Matplotlib, Seaborn

---

## 3. Project Architecture

```text
Raw CRM Data (CSV)
       │
       ▼
Python ETL Pipeline (Pandas & SQLAlchemy)
       │
       ▼
PostgreSQL Database (Star Schema)
       │
       ▼
XGBoost ML Pipeline (Win Probability & Risk Analysis)
       │
       ▼
ML Predictions Table (PostgreSQL)
       │
       ▼
Power BI Dashboard (Analytics, Forecasting & What-If Simulator)
```

### Database Design (Star Schema)

The PostgreSQL warehouse follows a **Star Schema** design. The fact table maintains a grain of one record per unique `opportunity_id`, while dimension tables provide business context.

| Table | Role | Description |
| :--- | :--- | :--- |
| `fact_sales_pipeline` | Fact | Central sales pipeline transactions (`opportunity_id` grain) |
| `dim_accounts` | Dimension | Account firmographics, sector, and revenue details |
| `dim_products` | Dimension | Product catalog, series, and retail pricing |
| `dim_sales_teams` | Dimension | Sales representative, manager, and regional office mapping |
| `ml_deal_predictions` | Output | ML win probabilities, risk tiers, and recommended actions |

![PostgreSQL Star Schema in Power BI](images/01_star_schema.png)

---

## 4. Power BI Dashboard

The interactive Power BI report is organized into three executive views:

### Page 1 – Executive Overview
* High-level KPI cards: Total Revenue, Win Rate %, Average Won Deal Size, and Average Sales Cycle.
* Monthly revenue trend analysis.
* Product and industry sector performance breakdowns.
* Interactive Regional Office and Sector dropdown slicers.

![Executive Overview](images/02_executive_overview.png)

### Page 2 – Sales Team Coaching Matrix
* Four-quadrant performance scatter plot (Average Won Deal Size vs. Win Rate %).
* Revenue-based bubble sizing with regional color coding.
* Ranked sales representative leaderboard.
* Performance segmentation to pinpoint targeted coaching opportunities.

![Sales Team Coaching Matrix](images/03_coaching_matrix.png)

### Page 3 – AI Forecast & What-If Simulator
* Direct comparison of Unweighted Open Pipeline ($3.89M) vs. ML Weighted Forecast ($2.54M).
* Interactive **Win Rate Boost** slider (`0%` to `+15%`) powered by dynamic DAX measures.
* Live simulated incremental revenue impact.
* Deal-level risk classification and **Next-Best-Action** watchlist for at-risk opportunities.

![AI Forecast & What-If Simulator](images/04_ai_forecast_simulator.png)

---

## 5. Machine Learning & Business Insights

### Win Probability Prediction
* Experimented with **Logistic Regression** and **XGBoost** to predict deal outcomes.
* **Preventing Data Leakage:** Post-outcome fields (`close_date`, `close_value`) were intentionally excluded from training.
* **Key Takeaway (`0.5392 ROC-AUC`):** Rather than artificially inflating accuracy, this realistic baseline uncovered a critical **CRM data-capture gap**—static metadata alone cannot reliably predict deal outcomes. Capturing behavioral engagement signals (calls, emails, demos, stage velocity) is required to unlock stronger predictive performance.

### Next-Best-Action Engine
The pipeline flags open deals requiring immediate attention and assigns prescriptive business rules written directly back to PostgreSQL:
* **`CRM Hygiene: Link Missing Account`**
* **`Stalled Deal: Re-Engage or Disqualify`**
* **`Urgent: Manager Escalation (High-Value At Risk)`**

---

## 6. Key Technical Implementations

* Built a Python ETL pipeline to audit, clean, and load CRM data into PostgreSQL.
* Designed a relational Star Schema with enforced Primary and Foreign Key constraints.
* Wrote analytical SQL queries using CTEs and Window Functions for business diagnostics.
* Trained and evaluated leak-free Logistic Regression and XGBoost models.
* Engineered a closed-loop workflow writing ML predictions and prescriptive actions back to PostgreSQL.
* Built dynamic Power BI DAX measures (`CALCULATE`, `DIVIDE`, `SUMX`) and a live What-If parameter for revenue scenario modeling.

---

## 7. Repository Structure

```text
crm-sales-analytics/
│
├── dashboard/
│   └── crm_sales_analytics.pbix
│
├── images/
│   ├── 01_star_schema.png
│   ├── 02_executive_overview.png
│   ├── 03_coaching_matrix.png
│   └── 04_ai_forecast_simulator.png
│
├── notebooks/
│   ├── 01_data_audit.ipynb
│   └── 02_ml_win_probability.ipynb
│
├── sql/
│   ├── 01_schema_constraints.sql
│   └── 02_business_analysis.sql
│
├── requirements.txt
└── README.md
```

---

## 8. Running the Project Locally

**1. Clone the repository**
```bash
git clone https://github.com/<your-username>/crm-sales-analytics.git
cd crm-sales-analytics
```

**2. Install dependencies**
```bash
pip install -r requirements.txt
```

**3. Set up PostgreSQL**
* Create a local PostgreSQL database and configure credentials via environment variables.
* Run `notebooks/01_data_audit.ipynb` to clean and load the dataset.
* Execute `sql/01_schema_constraints.sql` to apply PK/FK constraints.

**4. Run the ML pipeline**
* Execute `notebooks/02_ml_win_probability.ipynb` to train the model, score open opportunities, and write `ml_deal_predictions` to PostgreSQL.

**5. Open the dashboard**
* Open `dashboard/crm_sales_analytics.pbix` in Power BI Desktop and refresh the PostgreSQL data source.

---

**Author:** Subhasri R  
Integrated MSc Data Science | Coimbatore Institute of Technology
=======
# CRM
End-to-end CRM Sales Analytics pipeline (Python, PostgreSQL, XGBoost, Power BI) turning raw data into risk-adjusted revenue forecasts ($3.89M → $2.54M), automated Next-Best-Action rules, and live What-If scenario modeling.
>>>>>>> ae220091e5437c5543bc2d23b525b2ebbeeaf111
