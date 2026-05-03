# Zomato Restaurant Analytics Pipeline

An end-to-end ELT data pipeline built on Snowflake and dbt, analyzing 51,719 Zomato Bangalore restaurant records to uncover insights on ratings, cuisines, locations, and ordering patterns.

## Architecture

Raw CSV → Snowflake (RAW schema) → dbt Staging Model → dbt Mart Model → Tableau Dashboard

## Tools & Technologies

- **Snowflake** — Cloud data warehouse for storing and querying data
- **dbt Core** — Transformation layer (staging + mart models, tests, lineage)
- **Python** — Data pipeline scripting
- **SQL** — Data transformation and analysis
- **Tableau** — Interactive dashboard and visualization

## Project Structure

models/
staging/
stg_zomato.sql       # Cleans raw data, parses rating column
sources.yml          # Points dbt to raw Snowflake table
schema.yml           # Data quality tests and documentation
marts/
mart_zomato.sql      # Final analysis-ready table with business logic
dbt_project.yml          # dbt project configuration

## Pipeline Details

### Snowflake Setup
- Created `ZOMATO_DB` database with `RAW` and `STAGING` schemas
- Loaded 51,719 restaurant records via Snowflake stage and COPY INTO command

### dbt Transformation
- **Staging model** — Cleans raw data, parses messy rate column from string (4.1/5) to decimal, filters null records
- **Mart model** — Adds business logic: rating categories (Excellent/Good/Average/Poor), boolean columns for online order and table booking
- **Tests** — 6 automated data quality tests including not_null and accepted_values
- **Lineage** — Auto-generated dependency graph showing full raw to mart data flow

## Key Insights
- 41,665 restaurants with valid ratings analyzed
- Identified top locations by restaurant density across Bangalore
- Analyzed cuisine distribution and rating patterns across areas
- Compared online ordering vs table booking acceptance rates

## Data Quality
- Discovered and resolved 21 null location records in source data
- Handled messy rate column format (string to numeric conversion)
- Implemented automated dbt tests to catch data quality issues

## How to Run

1. Set up Snowflake free trial and load the Zomato CSV into RAW schema
2. Install dbt: `pip install dbt-snowflake`
3. Configure `profiles.yml` with your Snowflake credentials
4. Run `dbt run` to build models
5. Run `dbt test` to validate data quality

## Dashboard
Tableau Public — Coming Soon

## Author
Yashraj Chotalia
