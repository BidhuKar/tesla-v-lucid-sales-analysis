# Tableau Workbook Placeholder
## File: `lucid_tesla_dashboard.twbx`

This placeholder represents the Tableau Packaged Workbook (`lucid_tesla_dashboard.twbx`) for the Tesla vs Lucid EV Sales Analysis project.

---

## How to Build This Dashboard in Tableau Desktop

### Step 1 — Connect to Data
1. Open **Tableau Desktop** (v2022.1+ recommended).
2. Click **Connect → Text File** and load:
   - `../data/processed/company_yearly_metrics.csv` (primary source)
3. Optionally also add:
   - `../data/raw/tesla_annual_raw.csv`
   - `../data/raw/lucid_annual_raw.csv`
4. Create a **Union** or **Relationship** between the Tesla and Lucid raw tables on the `year` field if needed.

---

### Step 2 — Recommended Dashboard Sheets

| Sheet # | Sheet Name                  | Chart Type           | Key Fields                                          |
|---------|-----------------------------|----------------------|-----------------------------------------------------|
| 1       | Delivery Volume             | Grouped Bar Chart    | Year, Company, Total Deliveries                     |
| 2       | YoY Delivery Growth         | Line Chart           | Year, Company, YoY Delivery Growth %                |
| 3       | Revenue Trend               | Dual-Axis Line       | Year, Revenue USD Millions (Tesla vs Lucid)         |
| 4       | Gross Margin Comparison     | Line Chart           | Year, Company, Gross Margin %                       |
| 5       | R&D Intensity               | Grouped Bar          | Year, Company, R&D as % Revenue                     |
| 6       | Deliveries per Employee     | Line Chart           | Year, Company, Deliveries per Employee              |
| 7       | Market Cap vs Deliveries    | Scatter Plot         | Total Deliveries (X), Market Cap $B (Y), Company    |
| 8       | Revenue per Delivery (ASP)  | Line Chart           | Year, Company, Revenue per Delivery USD             |

---

### Step 3 — Calculated Fields to Add

```
// Delivery-to-Production Ratio
[Total Deliveries] / [Total Production] * 100

// Cumulative Deliveries (requires LOD)
{ FIXED [Company] : RUNNING_SUM(SUM([Total Deliveries])) }

// Market Cap per Delivery (USD)
([Market Cap USD Billions EOY] * 1000000000) / [Total Deliveries]
```

---

### Step 4 — Dashboard Layout
- **Size:** Fixed 1400 × 900 px (landscape)
- **Color Encoding:**
  - Tesla → `#E31937` (Red)
  - Lucid → `#0A2240` (Navy)
- **Filters:** Year (slider), Company (checkbox)
- **Title:** *"Tesla vs Lucid — EV Market Analysis 2019–2025"*

---

### Step 5 — Export & Share
- Save as `.twbx` (packaged workbook) to bundle data extracts.
- Publish to **Tableau Public** for a shareable URL.
- Or publish to **Tableau Server / Tableau Cloud** for team access.

---

> **Note:** Replace this `.md` placeholder with the actual `.twbx` file once built in Tableau Desktop.
> Tableau Public is free and can be downloaded at: https://public.tableau.com/app/discover
