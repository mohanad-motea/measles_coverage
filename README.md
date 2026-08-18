# measles_coverage
# Global Measles Vaccination Coverage & Dropout Analysis (2000–2021)

## Overview
This repository contains an end-to-end epidemiological data pipeline and interactive Power BI dashboard analyzing global measles immunization trends. It evaluates first-dose (MCV1) and second-dose (MCV2) coverage rates to measure the **Dropout Gap** across countries and over time.

<img width="595" height="335" alt="measles_coverage" src="https://github.com/user-attachments/assets/5fafc956-cad9-4059-bd6f-21bf6e88e6db" />

## Key Findings
* **MCV1 Baseline:** Global average MCV1 coverage stands at **85.61%**.
* **MCV2 Expansion:** MCV2 coverage grew significantly from ~25% in 2000 to over 70% by 2019, reflecting global WHO strategy adoption.
* **Dropout Gap:** The overall average dropout rate between dose 1 and dose 2 is **5.11%**, highlighting target areas for health system strengthening.

## Data Processing Workflow
1. **Data Cleaning & Wrangling (R):**
   * Transformed wide datasets into tidy long format using `pivot_longer()`.
   * Standardized variables (`Year`, `Country`, coverage metrics).
   * Calculated `drop_out_gap` metric via `mutate()`.
   * Exported clean analytical dataset (`measles_coverage_clean.csv`).

2. **Dashboard & Analytics (Power BI):**
   * Modeled dynamic DAX metrics (`Avg_MCV1`, `Avg_MCV2`, `Avg_Dropout_Gap`).
   * Built interactive time-series visualizations and country-level filtering tools.

## Repository Structure
* `measles_analysis.R` - R script for data cleaning, pivoting, and feature engineering.
* `measles_coverage_clean.csv` - Processed global dataset.
* `measles_dashboard.pbix` - Power BI Desktop file.
* `dashboard.png` - Dashboard overview screenshot.

## Tools & Libraries
* **R Environment:** `dplyr`, `tidyr`
* **Visualization:** Power BI Desktop (DAX Modeling)
