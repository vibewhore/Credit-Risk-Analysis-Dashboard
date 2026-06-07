# Credit Risk Analysis Dashboard

## Project Overview
This project involves building a complete data pipeline and visualization dashboard to analyze loan default risk. The goal is to identify patterns in borrower demographics and loan characteristics to help financial institutions minimize exposure to high-risk lending.

## Tools & Technologies
* **PostgreSQL:** Data ingestion, cleaning, and metric aggregation.
* **Excel:** PivotCharts, KPI tracking, and dashboard design.

## The Process
1. **Data Engineering:** Imported a raw dataset of 32,000+ loan records into a local PostgreSQL database.
2. **Data Modeling:** Wrote SQL scripts to clean anomalies (e.g., impossible ages) and categorize borrowers into distinct income brackets. Created an aggregated view calculating historical default rates by income and loan intent.
3. **Data Visualization:** Exported the modeled data into Excel to build an interactive summary dashboard highlighting high-risk lending areas.

## Key Insights Discovered
* **Income Correlation:** The lowest income bracket represents the highest default risk (approaching 50%), highlighting the need for stricter underwriting rules in this segment.
* **Intent Risk:** (Add your own observation here based on which bar is highest in your fixed Loan Intent chart, e.g., "Debt Consolidation loans carry significantly higher risk compared to Educational loans.")

## Files in this Repository
* `credit_risk_model.sql`: The SQL queries used to build the analytical tables.
* `data.xlsx`: The final interactive dashboard.
* `Dashboard.png`: A quick visual of the final product.
