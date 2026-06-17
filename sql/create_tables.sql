-- =============================================================
-- Tesla vs Lucid EV Sales Analysis
-- Schema: create_tables.sql
-- Description: Creates all base tables for the analysis database.
--              Compatible with PostgreSQL 14+ and SQLite 3.35+.
-- =============================================================

-- ----------------------------------------------------------------
-- 1. RAW TESLA ANNUAL DATA
-- ----------------------------------------------------------------
DROP TABLE IF EXISTS tesla_annual_raw;

CREATE TABLE tesla_annual_raw (
    year                            INTEGER       NOT NULL,
    company                         VARCHAR(20)   NOT NULL DEFAULT 'Tesla',
    total_deliveries                INTEGER,
    total_production                INTEGER,
    revenue_usd_millions            NUMERIC(12,1),
    gross_profit_usd_millions       NUMERIC(12,1),
    net_income_usd_millions         NUMERIC(12,1),
    operating_income_usd_millions   NUMERIC(12,1),
    r_and_d_expense_usd_millions    NUMERIC(12,1),
    capex_usd_millions              NUMERIC(12,1),
    employees                       INTEGER,
    market_cap_usd_billions_eoy     NUMERIC(10,1),
    model_s_deliveries              INTEGER,
    model_3_deliveries              INTEGER,
    model_x_deliveries              INTEGER,
    model_y_deliveries              INTEGER,
    cybertruck_deliveries           INTEGER,
    other_deliveries                INTEGER,
    PRIMARY KEY (year)
);

-- ----------------------------------------------------------------
-- 2. RAW LUCID ANNUAL DATA
-- ----------------------------------------------------------------
DROP TABLE IF EXISTS lucid_annual_raw;

CREATE TABLE lucid_annual_raw (
    year                            INTEGER       NOT NULL,
    company                         VARCHAR(20)   NOT NULL DEFAULT 'Lucid',
    total_deliveries                INTEGER,
    total_production                INTEGER,
    revenue_usd_millions            NUMERIC(12,1),
    gross_profit_usd_millions       NUMERIC(12,1),
    net_income_usd_millions         NUMERIC(12,1),
    operating_income_usd_millions   NUMERIC(12,1),
    r_and_d_expense_usd_millions    NUMERIC(12,1),
    capex_usd_millions              NUMERIC(12,1),
    employees                       INTEGER,
    market_cap_usd_billions_eoy     NUMERIC(10,1),
    air_pure_deliveries             INTEGER,
    air_grand_touring_deliveries    INTEGER,
    air_touring_deliveries          INTEGER,
    air_sapphire_deliveries         INTEGER,
    gravity_deliveries              INTEGER,
    PRIMARY KEY (year)
);

-- ----------------------------------------------------------------
-- 3. UNIFIED COMPANY YEARLY METRICS (Processed / Derived)
-- ----------------------------------------------------------------
DROP TABLE IF EXISTS company_yearly_metrics;

CREATE TABLE company_yearly_metrics (
    year                            INTEGER       NOT NULL,
    company                         VARCHAR(20)   NOT NULL,
    total_deliveries                INTEGER,
    revenue_usd_millions            NUMERIC(12,1),
    gross_margin_pct                NUMERIC(8,2),
    net_margin_pct                  NUMERIC(8,2),
    revenue_per_delivery_usd        NUMERIC(12,2),
    yoy_delivery_growth_pct         NUMERIC(8,2),
    yoy_revenue_growth_pct          NUMERIC(8,2),
    r_and_d_as_pct_revenue          NUMERIC(8,2),
    capex_usd_millions              NUMERIC(12,1),
    employees                       INTEGER,
    market_cap_usd_billions_eoy     NUMERIC(10,1),
    deliveries_per_employee         NUMERIC(10,2),
    PRIMARY KEY (year, company)
);

-- ----------------------------------------------------------------
-- 4. LOAD DATA FROM CSV FILES (PostgreSQL COPY syntax)
-- ----------------------------------------------------------------
-- Adjust the file paths to match your local project directory.
-- For SQLite, use the .import command instead.

/*
-- PostgreSQL:
\COPY tesla_annual_raw FROM 'data/raw/tesla_annual_raw.csv' WITH (FORMAT csv, HEADER true);
\COPY lucid_annual_raw FROM 'data/raw/lucid_annual_raw.csv' WITH (FORMAT csv, HEADER true);
\COPY company_yearly_metrics FROM 'data/processed/company_yearly_metrics.csv' WITH (FORMAT csv, HEADER true);

-- SQLite (run in terminal):
-- sqlite3 ev_analysis.db
-- .mode csv
-- .import data/raw/tesla_annual_raw.csv tesla_annual_raw
-- .import data/raw/lucid_annual_raw.csv lucid_annual_raw
-- .import data/processed/company_yearly_metrics.csv company_yearly_metrics
*/

-- ----------------------------------------------------------------
-- 5. INDEXES FOR QUERY PERFORMANCE
-- ----------------------------------------------------------------
CREATE INDEX IF NOT EXISTS idx_tesla_year   ON tesla_annual_raw (year);
CREATE INDEX IF NOT EXISTS idx_lucid_year   ON lucid_annual_raw (year);
CREATE INDEX IF NOT EXISTS idx_metrics_co   ON company_yearly_metrics (company);
CREATE INDEX IF NOT EXISTS idx_metrics_year ON company_yearly_metrics (year);
