-- =============================================================
-- Tesla vs Lucid EV Sales Analysis
-- Script: derived_metrics.sql
-- Description: Analytical queries that derive KPIs, rankings,
--              and comparative metrics from the base tables.
--              Run AFTER create_tables.sql and data load.
-- =============================================================

-- ----------------------------------------------------------------
-- SECTION 1 — YEAR-OVER-YEAR DELIVERY GROWTH
-- ----------------------------------------------------------------
-- Computes YoY % change in total deliveries for each company.

WITH yoy AS (
    SELECT
        year,
        company,
        total_deliveries,
        LAG(total_deliveries) OVER (PARTITION BY company ORDER BY year) AS prev_deliveries
    FROM company_yearly_metrics
)
SELECT
    year,
    company,
    total_deliveries,
    prev_deliveries,
    ROUND(
        100.0 * (total_deliveries - prev_deliveries) / NULLIF(prev_deliveries, 0), 2
    ) AS yoy_delivery_growth_pct
FROM yoy
ORDER BY company, year;


-- ----------------------------------------------------------------
-- SECTION 2 — REVENUE PER DELIVERY (AVERAGE SELLING PRICE PROXY)
-- ----------------------------------------------------------------
SELECT
    year,
    company,
    total_deliveries,
    revenue_usd_millions,
    ROUND(
        (revenue_usd_millions * 1000000.0) / NULLIF(total_deliveries, 0), 2
    ) AS revenue_per_delivery_usd
FROM company_yearly_metrics
ORDER BY company, year;


-- ----------------------------------------------------------------
-- SECTION 3 — GROSS MARGIN & NET MARGIN COMPARISON
-- ----------------------------------------------------------------
SELECT
    m.year,
    m.company,
    m.revenue_usd_millions,
    t.gross_profit_usd_millions,
    l.gross_profit_usd_millions AS lucid_gross_profit,
    ROUND(100.0 * t.gross_profit_usd_millions / NULLIF(t.revenue_usd_millions, 0), 2)
        AS tesla_gross_margin_pct,
    ROUND(100.0 * l.gross_profit_usd_millions / NULLIF(l.revenue_usd_millions, 0), 2)
        AS lucid_gross_margin_pct
FROM company_yearly_metrics m
LEFT JOIN tesla_annual_raw t ON t.year = m.year AND m.company = 'Tesla'
LEFT JOIN lucid_annual_raw l ON l.year = m.year AND m.company = 'Lucid'
ORDER BY m.year, m.company;


-- ----------------------------------------------------------------
-- SECTION 4 — R&D INTENSITY (R&D AS % OF REVENUE)
-- ----------------------------------------------------------------
SELECT
    year,
    company,
    revenue_usd_millions,
    r_and_d_as_pct_revenue,
    CASE
        WHEN r_and_d_as_pct_revenue > 50  THEN 'Very High (>50%)'
        WHEN r_and_d_as_pct_revenue > 20  THEN 'High (20–50%)'
        WHEN r_and_d_as_pct_revenue > 10  THEN 'Moderate (10–20%)'
        ELSE                                   'Low (<10%)'
    END AS r_and_d_intensity_band
FROM company_yearly_metrics
ORDER BY company, year;


-- ----------------------------------------------------------------
-- SECTION 5 — PRODUCTION EFFICIENCY (DELIVERY-TO-PRODUCTION RATIO)
-- ----------------------------------------------------------------
SELECT
    year,
    'Tesla' AS company,
    total_production,
    total_deliveries,
    ROUND(100.0 * total_deliveries / NULLIF(total_production, 0), 2) AS delivery_rate_pct
FROM tesla_annual_raw

UNION ALL

SELECT
    year,
    'Lucid' AS company,
    total_production,
    total_deliveries,
    ROUND(100.0 * total_deliveries / NULLIF(total_production, 0), 2) AS delivery_rate_pct
FROM lucid_annual_raw
ORDER BY company, year;


-- ----------------------------------------------------------------
-- SECTION 6 — DELIVERIES PER EMPLOYEE (WORKFORCE PRODUCTIVITY)
-- ----------------------------------------------------------------
SELECT
    year,
    company,
    total_deliveries,
    employees,
    ROUND(1.0 * total_deliveries / NULLIF(employees, 0), 2) AS deliveries_per_employee
FROM company_yearly_metrics
ORDER BY company, year;


-- ----------------------------------------------------------------
-- SECTION 7 — MARKET CAP PER DELIVERY (VALUATION EFFICIENCY)
-- ----------------------------------------------------------------
SELECT
    year,
    company,
    market_cap_usd_billions_eoy,
    total_deliveries,
    ROUND(
        (market_cap_usd_billions_eoy * 1e9) / NULLIF(total_deliveries, 0), 2
    ) AS market_cap_per_delivery_usd
FROM company_yearly_metrics
WHERE market_cap_usd_billions_eoy IS NOT NULL
ORDER BY company, year;


-- ----------------------------------------------------------------
-- SECTION 8 — CUMULATIVE DELIVERIES OVER TIME
-- ----------------------------------------------------------------
SELECT
    year,
    company,
    total_deliveries,
    SUM(total_deliveries) OVER (
        PARTITION BY company ORDER BY year ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS cumulative_deliveries
FROM company_yearly_metrics
ORDER BY company, year;


-- ----------------------------------------------------------------
-- SECTION 9 — SIDE-BY-SIDE ANNUAL SNAPSHOT (PIVOT-STYLE)
-- ----------------------------------------------------------------
SELECT
    t.year,
    t.total_deliveries                          AS tesla_deliveries,
    l.total_deliveries                          AS lucid_deliveries,
    t.revenue_usd_millions                      AS tesla_revenue_m,
    l.revenue_usd_millions                      AS lucid_revenue_m,
    t.gross_margin_pct                          AS tesla_gross_margin_pct,
    l.gross_margin_pct                          AS lucid_gross_margin_pct,
    t.r_and_d_as_pct_revenue                    AS tesla_rd_pct_revenue,
    l.r_and_d_as_pct_revenue                    AS lucid_rd_pct_revenue,
    t.market_cap_usd_billions_eoy               AS tesla_mktcap_b,
    l.market_cap_usd_billions_eoy               AS lucid_mktcap_b
FROM company_yearly_metrics t
JOIN company_yearly_metrics l
  ON t.year = l.year AND l.company = 'Lucid'
WHERE t.company = 'Tesla'
ORDER BY t.year;


-- ----------------------------------------------------------------
-- SECTION 10 — RUNNING AVERAGE GROSS MARGIN (3-YEAR ROLLING)
-- ----------------------------------------------------------------
SELECT
    year,
    company,
    gross_margin_pct,
    ROUND(
        AVG(gross_margin_pct) OVER (
            PARTITION BY company
            ORDER BY year
            ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
        ), 2
    ) AS rolling_3yr_avg_gross_margin_pct
FROM company_yearly_metrics
ORDER BY company, year;
