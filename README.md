# ⚡ Tesla vs Lucid EV Sales Analysis
> A complete data analytics project comparing Tesla and Lucid Motors across deliveries, revenue, profitability, R&D investment, and market valuation — from raw data to SQL, Python, and Tableau.

---
Project portfolio page: https://bidhukar.github.io/tesla-v-lucid-sales-analysis/
## 📁 Project Structure

```
tesla_lucid_ev_analysis/
│
├── data/
│   ├── raw/
│   │   ├── tesla_annual_raw.csv          # Tesla annual delivery & financial data (2019–2024)
│   │   └── lucid_annual_raw.csv          # Lucid annual delivery & financial data (2021–2025)
│   └── processed/
│       └── company_yearly_metrics.csv    # Unified KPI table with derived metrics
│
├── sql/
│   ├── create_tables.sql                 # Schema DDL — creates all base tables + indexes
│   └── derived_metrics.sql               # 10 analytical queries for KPI derivation
│
├── notebooks/
│   └── 01_tesla_lucid_analysis.ipynb     # Full EDA notebook with 9 chart sections
│
├── tableau/
│   └── lucid_tesla_dashboard.twbx.placeholder.md   # Tableau build guide & sheet spec
│
├── README.md                             # ← You are here
└── linkedin_post.md                      # Draft LinkedIn post with key findings
```

---

## 🚀 Quick Start (Step-by-Step)

### Prerequisites
```bash
Python 3.9+   |   pip   |   Jupyter   |   PostgreSQL or SQLite (optional)
```

### 1. Clone / Open in VS Code
```bash
# Open the folder directly in VS Code
code tesla_lucid_ev_analysis/
```

### 2. Install Python Dependencies
```bash
pip install pandas numpy matplotlib seaborn jupyter
```

### 3. Set Up the Database (Optional — SQL path)
```bash
# SQLite (no server needed):
sqlite3 ev_analysis.db < sql/create_tables.sql

# Then load CSVs using SQLite's .import:
sqlite3 ev_analysis.db
.mode csv
.import data/raw/tesla_annual_raw.csv tesla_annual_raw
.import data/raw/lucid_annual_raw.csv lucid_annual_raw
.import data/processed/company_yearly_metrics.csv company_yearly_metrics
.quit

# PostgreSQL:
psql -d your_db -f sql/create_tables.sql
# Then adjust and run the \COPY commands inside the file
```

### 4. Run the SQL Derived Metrics
```bash
sqlite3 ev_analysis.db < sql/derived_metrics.sql
# or paste queries into DBeaver / pgAdmin / VS Code SQL extension
```

### 5. Launch the Jupyter Notebook
```bash
cd notebooks/
jupyter notebook 01_tesla_lucid_analysis.ipynb
# Or open directly in VS Code with the Jupyter extension
```

### 6. Build the Tableau Dashboard
Open `tableau/lucid_tesla_dashboard.twbx.placeholder.md` for full step-by-step Tableau build instructions.

---

## 📊 Key Metrics Covered

| Category | Metrics |
|---|---|
| **Volume** | Total deliveries, YoY growth %, cumulative deliveries |
| **Revenue** | Annual revenue, revenue per delivery (ASP proxy) |
| **Profitability** | Gross margin %, net margin %, operating income |
| **R&D** | R&D spend, R&D as % of revenue, intensity band |
| **Operations** | Production-to-delivery ratio, deliveries per employee |
| **Valuation** | Market cap at year-end, market cap per delivery |

---

## 📈 Data Sources & Coverage

| Company | Years Covered | Data Points |
|---|---|---|
| Tesla | 2019 – 2024 | 6 annual rows, 18 fields each |
| Lucid | 2021 – 2025 | 5 annual rows, 17 fields each |
| Unified | 2019 – 2025 | 11 rows, 14 derived KPI fields |

> **Data Note:** All figures sourced from public earnings reports, SEC filings, and investor relations releases. 2025 Lucid figures are preliminary estimates. Verify against the latest quarterly filings before publishing analysis.

---

## 🧩 VS Code Extensions Recommended

| Extension | Purpose |
|---|---|
| `ms-toolsai.jupyter` | Run `.ipynb` notebooks inline |
| `ms-python.python` | Python linting and IntelliSense |
| `mtxr.sqltools` | Run SQL queries with SQLite/PostgreSQL |
| `mechatroner.rainbow-csv` | Preview CSV files as color-coded tables |
| `pkief.material-icon-theme` | Better folder/file icons |

---

## 👤 Author
**Bidhu Kar**  
Sr, Data Analyst, June 2026

---

## 📄 License
This project is for personal, educational, and portfolio use.  
All underlying financial data is sourced from publicly available company filings.
