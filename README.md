\# Electricity Demand \& Renewable Energy Intelligence



An end-to-end data warehousing and analytics project exploring Germany's electricity demand, wind and solar generation, and the relationship between electricity demand and weather conditions in Berlin during 2019.



\## Dashboard Preview



!\[Power BI Dashboard](Assets/Dashboard/dashboard\_overview.png)



\## Project Overview



This project builds a data pipeline and analytical dashboard using SQL Server, SSIS, and Power BI. It transforms raw electricity and weather datasets into a structured data warehouse and presents key insights through interactive visualizations.



\## Dashboard Highlights



\- \*\*Average Electricity Demand:\*\* Daily average electricity demand across Germany.

\- \*\*Peak Demand:\*\* Highest daily peak electricity demand.

\- \*\*Wind + Solar Share:\*\* Contribution of wind and solar generation to electricity demand.

\- \*\*Wind Generation:\*\* Average daily wind generation.

\- \*\*Demand Trends:\*\* Daily electricity demand throughout 2019.

\- \*\*Renewable Generation:\*\* Monthly comparison of average wind and solar generation.

\- \*\*Weather Analysis:\*\* Relationship between Berlin's daily mean temperature and Germany's average electricity demand.



\## Data Sources



\- \*\*Electricity Data:\*\* Open Power System Data (OPSD), Germany, 2019.

\- \*\*Weather Data:\*\* Open-Meteo historical weather data for Berlin, 2019.



The electricity dataset contains hourly observations, while the weather dataset contains daily observations.



\## Data Warehouse



The project follows a three-layer data warehouse structure:



\- \*\*Bronze:\*\* Raw electricity and weather data.

\- \*\*Silver:\*\* Cleaned and transformed datasets.

\- \*\*Gold:\*\* Daily aggregated electricity and weather data, prepared for analytics.



\## Technologies Used



\- Microsoft SQL Server

\- SQL

\- SQL Server Integration Services (SSIS)

\- Power BI

\- Power Query

\- DAX



\## ETL Process



1\. Extract hourly electricity data and daily weather data from CSV files.

2\. Load the source data into the Bronze layer using SSIS.

3\. Clean, transform, and standardize the data into the Silver layer.

4\. Aggregate electricity measurements by Germany-local calendar date.

5\. Combine daily electricity metrics with Berlin weather data in the Gold layer.

6\. Connect Power BI to the Gold layer to build the interactive dashboard.



\## Repository Structure



```text

├── Assets/

│   └── Dashboard/

│       └── dashboard\_overview.png

├── Data/

│   ├── Raw/

│   └── README.md

├── SQL/

├── SSIS/

├── PowerBI/

└── README.md

```



\## Key Notes



\- The analysis covers the year 2019.

\- Electricity demand and generation are measured in MW.

\- Renewable share represents wind and solar generation only.

\- Weather observations represent Berlin and should not be interpreted as nationwide German weather.

\- The temperature and electricity demand analysis explores association, not causation.



\## Author



\*\*Sama Nabil Fetouh\*\*

