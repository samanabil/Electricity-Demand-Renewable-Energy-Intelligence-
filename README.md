# Electricity Demand & Renewable Energy Intelligence

An end-to-end data warehousing and business intelligence project analyzing Germany's electricity demand, wind and solar generation, and Berlin's weather conditions throughout 2019.

## Dashboard Preview

![Power BI Dashboard](Assets/Dashboard/dashboard_overview.png)

## Project Overview

This project implements a data warehouse using the Bronze, Silver, and Gold architecture. It integrates hourly electricity data with daily weather data, transforms the datasets using SQL Server and SSIS, and presents the results through an interactive Power BI dashboard.

## Dashboard Highlights

- Average and peak electricity demand.
- Wind and solar generation.
- Wind and solar share of electricity demand.
- Daily electricity demand trends.
- Monthly demand and renewable generation comparisons.
- Berlin temperature and electricity demand analysis.

## Data Sources

- **Electricity:** Open Power System Data (OPSD), Germany, 2019.
- **Weather:** Open-Meteo historical weather data for Berlin, 2019.

## Data Warehouse Architecture

- **Bronze:** Raw electricity and weather data.
- **Silver:** Cleaned and transformed datasets.
- **Gold:** Daily aggregated electricity and weather metrics for analytics.

## ETL Process

1. Extract raw electricity and weather CSV files.
2. Load source data into SQL Server using SSIS.
3. Clean and transform data into the Silver layer.
4. Aggregate daily metrics into the Gold layer.
5. Connect Power BI to the Gold layer for reporting.

## Technologies Used

- SQL Server
- SQL
- SQL Server Integration Services (SSIS)
- Power BI
- Power Query
- DAX

## Key Notes

- Analysis covers the year 2019.
- Electricity demand and generation values are measured in MW.
- Renewable share represents wind and solar generation relative to electricity demand; it does not represent all renewable sources.
- Weather data represents Berlin and should not be interpreted as nationwide German weather.
- The dashboard explores relationships between weather and electricity demand, not causation.

## Repository Structure

- `Data/` – Source datasets and data documentation.
- `SQL/` – Database creation, ETL, and analysis scripts.
- `SSIS/` – SSIS solution and ETL packages.
- `PowerBI/` – Power BI report and semantic model.
- `Assets/Dashboard/` – Dashboard screenshot.

