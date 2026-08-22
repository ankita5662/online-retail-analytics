# Online Retail Analytics — End-to-End Data Pipeline

An end-to-end analytics project on real UK e-commerce transaction data, covering data cleaning and business querying in **SQL (PostgreSQL)**, exploratory analysis and customer segmentation in **Python (pandas)**, and an executive dashboard in **Excel**.

## Dataset

- **Source:** [UCI Machine Learning Repository — Online Retail Dataset](https://archive.ics.uci.edu/dataset/352/online+retail)
- **Creator:** Daqing Chen, School of Engineering, London South Bank University
- **Description:** All transactions between 01/12/2010 and 09/12/2011 for a UK-based, non-store online retailer selling mostly unique all-occasion gifts.
- **Size:** 541,909 raw transactions, 8 columns

## Project Pipeline

```
Raw Data (Excel) → Python (cleaning) → PostgreSQL (querying) → Python (EDA + RFM segmentation) → Excel (dashboard)
```

## 1. Data Cleaning

Performed in Python (pandas) before loading into PostgreSQL. Removed:

| Issue | Rows Removed |
|---|---|
| Cancelled orders (InvoiceNo starting with 'C') | 9,288 |
| Negative/zero quantity | 10,624 |
| Negative/zero unit price | 2,517 |
| Duplicate rows | 5,268 |
| **Total removed** | **17,031 (~3.1%)** |

Final cleaned dataset: **524,878 rows**. A `TotalPrice` column (Quantity × UnitPrice) was engineered for revenue calculations. Rows with missing `CustomerID` (~135K) were retained for revenue totals but excluded from customer-level analysis (RFM segmentation).

## 2. SQL Analysis (PostgreSQL)

All queries in [`sql/queries.sql`](sql/queries.sql). Covers aggregations, GROUP BY, CTEs, and window functions (`NTILE`).

### Key Findings

- **Total Revenue:** £10,642,110.80 across 19,960 orders and 4,338 unique customers
- **Seasonality:** Clear revenue growth toward Q4 2011, consistent with holiday shopping patterns
- **Geographic concentration:** United Kingdom drives ~85% of total revenue (£9.0M); Netherlands and Germany are the largest international markets
- **Customer concentration:** Top 10 customers contribute a disproportionate share of revenue — one customer generated £168K+ from just 2 orders, flagged as a wholesale/bulk-buyer outlier worth further investigation
- **RFM Segmentation:** Built customer segments (Champions, Loyal Customers, At Risk, Lost Customers) using `NTILE(4)` window functions across Recency, Frequency, and Monetary dimensions

## Tech Stack

- **Database:** PostgreSQL
- **Languages:** SQL, Python (pandas, sqlalchemy, psycopg2)
- **Tools:** pgAdmin 4, Jupyter Notebook, Excel

## Project Structure

```
online-retail-analytics/
├── data/               # Raw and cleaned datasets
├── sql/
│   └── queries.sql     # All SQL business queries
├── python/
│   └── *.ipynb          # Data cleaning, EDA, RFM segmentation notebooks
├── excel/
│   └── dashboard.xlsx   # Executive KPI dashboard
└── README.md
```

## Author

Ankita Singh
