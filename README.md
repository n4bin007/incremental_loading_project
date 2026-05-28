# Payroll Data Engineering & Analytics Project

## Project Overview

This project demonstrates the design and implementation of a complete Data Engineering and Analytics pipeline using Python, PostgreSQL, Docker, and SQL.

The project processes a large payroll dataset containing over 2 million records and transforms raw payroll data into a structured Star Schema suitable for analytical reporting and business intelligence.

The pipeline includes:

- Data profiling and quality analysis
- ETL (Extract, Transform, Load) pipeline
- PostgreSQL Data Warehouse
- Star Schema modeling
- Analytical SQL queries
- Dockerized PostgreSQL environment

---

## Incremental Loading Strategy

This project implements incremental loading using NOT EXISTS logic to insert only new dimension and fact records while preventing duplicate data during pipeline reruns.

## Technologies Used

- Python
- Pandas
- PostgreSQL
- Docker
- SQL
- VS Code

---

## Project Structure

```bash
data_engineering_project/
│
├── main.py
│
├── config/
│   └── settings.py
│
├── data/
│   ├── raw/
│   │   └── Citywide_Payroll_Data__Fiscal_Year_.csv
│   └── processed/
│
├── database/
│   ├── postgresql.py
│   └── run_sql.py
│
├── etl/
│   ├── raw/
│   │   └── load_raw.py
│   │
│   ├── stg/
│   │   └── transform.py
│   │
│   └── final/
│       └── load_final.py
│
├── sql/
│   ├── ddl/
│   │   ├── schema.sql
│   │   ├── staging.sql
│   │   ├── dimensions.sql
│   │   └── fact.sql
│   │
│   └── dml/
│       ├── clean_staging.sql
│       ├── load_dimensions.sql
│       ├── load_fact.sql
│       └── truncate_tables.sql
│
├── docker-compose.yml
└── README.md
```

---

## Architecture Overview

The project follows a layered ETL architecture:

1. **Raw Layer**
   - Stores original dataset
   - Loads raw CSV data into PostgreSQL staging table

2. **Staging Layer**
   - Cleans and standardizes data
   - Handles missing values and duplicates
   - Converts salary and payment columns into numeric format

3. **Data Warehouse Layer**
   - Implements a Star Schema
   - Contains fact and dimension tables
   - Optimized for analytical queries

---

# Data Warehouse Design

## Schema Type

This project uses a **Star Schema** design for the data warehouse.

The Star Schema was selected because it is:
- Simple and easy to understand
- Optimized for analytical queries
- Efficient for aggregation and reporting
- Commonly used in Business Intelligence systems

The schema consists of:
- One central fact table
- Multiple surrounding dimension tables

---

## Fact Table

### fact_payroll

The fact table stores payroll-related measurable metrics for each employee payroll record.

### Grain of the Fact Table

One row represents:

> One employee payroll record for a specific fiscal year, agency, title, and work location.

### Measures

The fact table contains the following measurable metrics:

- Base Salary
- Regular Hours
- Regular Gross Paid
- OT Hours
- Total OT Paid
- Total Other Pay

---

## Dimension Tables

### dim_employee
Stores employee-related information.

Attributes:
- employee_id
- first_name
- last_name
- middle_initial
- agency_start_date
- leave_status

---

### dim_agency
Stores agency information.

Attributes:
- agency_id
- agency_name

---

### dim_location
Stores employee work location information.

Attributes:
- location_id
- borough

---

### dim_title
Stores employee job title information.

Attributes:
- title_id
- title_description

---

### dim_date
Stores fiscal year information.

Attributes:
- date_id
- fiscal_year

---

### dim_pay_basis
Stores pay basis category information.

Attributes:
- pay_basis_id
- pay_basis

Examples:
- per Annum
- per Hour
- per Day

---

## Surrogate Keys

Each dimension table uses surrogate keys generated using PostgreSQL SERIAL primary keys.

Surrogate keys improve:
- join performance
- consistency
- warehouse scalability

---

## Relationships

The fact table references all dimension tables using foreign keys.

Example relationships:
- employee_id → dim_employee
- agency_id → dim_agency
- location_id → dim_location
- title_id → dim_title
- date_id → dim_date
- pay_basis_id → dim_pay_basis

---

## Why Star Schema Was Chosen

The Star Schema design simplifies complex analytical queries by:
- reducing join complexity
- improving query readability
- enabling efficient aggregation
- supporting dimensional analysis

This structure is ideal for:
- salary analysis
- overtime analysis
- payroll trends
- agency comparisons
- borough-based reporting

---

# ETL Pipeline

## Overview

The project implements a complete ETL (Extract, Transform, Load) pipeline using Python, PostgreSQL, and SQL scripts.

The pipeline processes raw payroll data and loads it into a structured analytical warehouse.

---

# 1. Extract Phase

## Data Source

The source dataset is a CSV payroll dataset:

```text
Citywide_Payroll_Data__Fiscal_Year_.csv
```

The dataset contains over 2 million payroll records.

---

## Extraction Process

The extraction layer:
- Reads the CSV file using Pandas
- Loads raw data into a PostgreSQL staging table
- Preserves the original source data before transformation

Python script used:
- `etl/raw/load_raw.py`

---

# 2. Transform Phase

The transformation layer cleans and standardizes the staging data.

Transformation tasks include:

- Handling missing values
- Removing duplicate records
- Standardizing borough names
- Cleaning salary/payment columns
- Converting numeric fields into proper formats
- Preparing data for dimensional modeling

SQL script used:
- `sql/dml/clean_staging.sql`

Python orchestration:
- `etl/stg/transform.py`

---

# 3. Load Phase

The load layer inserts cleaned data into:
- Dimension tables
- Fact table

The process ensures:
- Referential integrity
- Proper foreign key relationships
- Structured warehouse loading

Dimension loading:
- `sql/dml/load_dimensions.sql`

Fact loading:
- `sql/dml/load_fact.sql`

Python orchestration:
- `etl/final/load_final.py`

---

# Pipeline Execution Flow

The ETL workflow is orchestrated through:

```bash
python main.py
```

Execution order:

1. Extract raw data into staging
2. Clean and transform staging data
3. Truncate warehouse tables
4. Load dimension tables
5. Load fact table

---

# Loading Strategy

The project currently uses:
- Full load strategy

Future enhancement possibilities:
- Incremental loading
- Slowly Changing Dimensions (SCD)
- Automated orchestration using Apache Airflow

---

# Setup and Execution Guide

## Prerequisites

Before running the project, ensure the following tools are installed:

- Python 3.12+
- PostgreSQL
- Docker Desktop
- VS Code

Required Python libraries:
- pandas
- sqlalchemy
- psycopg2-binary

Install dependencies using:

```bash
pip install pandas sqlalchemy psycopg2-binary
```

---

# Docker Setup

The PostgreSQL database is containerized using Docker.

Start the PostgreSQL container:

```bash
docker compose up -d
```

Verify container status:

```bash
docker ps
```

---

# Database Configuration

Database credentials used:

| Parameter | Value |
|---|---|
| Database | final_assignment |
| Username | postgres |
| Port | 5432 |

---

# PostgreSQL Schema Setup

Run SQL scripts inside pgAdmin or PostgreSQL query tool in the following order:

## 1. Create Schema

```sql
sql/ddl/create_schema.sql
```

## 2. Create Staging Table

```sql
sql/ddl/create_staging.sql
```

## 3. Create Dimension Tables

```sql
sql/ddl/create_dimensions.sql
```

## 4. Create Fact Table

```sql
sql/ddl/create_fact.sql
```

---

# Running the ETL Pipeline

Run the pipeline using:

```bash
python main.py
```

The pipeline performs:
1. Data extraction
2. Data transformation
3. Dimension loading
4. Fact table loading

---

# Pipeline Type

The current pipeline execution is:
- Manual execution using Python orchestration

Potential future enhancement:
- Automated scheduling using Apache Airflow

---

# Analytical Queries and Results

The Star Schema enables efficient analytical querying across payroll data.

The following analyses were performed on the warehouse.

---

# 1. Average Salary by Borough

```sql
SELECT
    l.borough,
    AVG(f.base_salary) AS avg_salary
FROM payroll_schema.fact_payroll f
JOIN payroll_schema.dim_location l
    ON f.location_id = l.location_id
GROUP BY l.borough
ORDER BY avg_salary DESC;
```

## Purpose
Analyzes salary distribution across work locations.

## Insight
Certain boroughs showed significantly higher average salaries, indicating concentration of higher-paying roles.

---

# 2. Total Overtime Paid by Agency

```sql
SELECT
    a.agency_name,
    SUM(f.total_ot_paid) AS total_overtime
FROM payroll_schema.fact_payroll f
JOIN payroll_schema.dim_agency a
    ON f.agency_id = a.agency_id
GROUP BY a.agency_name
ORDER BY total_overtime DESC;
```

## Purpose
Identifies agencies with highest overtime expenses.

## Insight
Some agencies rely heavily on overtime compensation, potentially indicating operational workload differences.

---

# 3. Payroll Trend by Fiscal Year

```sql
SELECT
    d.fiscal_year,
    SUM(f.regular_gross_paid) AS total_payroll
FROM payroll_schema.fact_payroll f
JOIN payroll_schema.dim_date d
    ON f.date_id = d.date_id
GROUP BY d.fiscal_year
ORDER BY d.fiscal_year;
```

## Purpose
Analyzes payroll spending trends over time.

## Insight
Payroll expenditures varied across fiscal years, enabling trend-based analysis.

---

# 4. Highest Paying Job Titles

```sql
SELECT
    t.title_description,
    AVG(f.base_salary) AS avg_salary
FROM payroll_schema.fact_payroll f
JOIN payroll_schema.dim_title t
    ON f.title_id = t.title_id
GROUP BY t.title_description
ORDER BY avg_salary DESC
LIMIT 10;
```

## Purpose
Identifies top-paying job positions.

## Insight
Management and technical positions generally showed higher salary averages.

---

# 5. Total Payroll by Pay Basis

```sql
SELECT
    p.pay_basis,
    SUM(f.regular_gross_paid) AS total_payroll
FROM payroll_schema.fact_payroll f
JOIN payroll_schema.dim_pay_basis p
    ON f.pay_basis_id = p.pay_basis_id
GROUP BY p.pay_basis;
```

## Purpose
Analyzes payroll distribution by payment structure.

## Insight
Most payroll expenditure originated from annual salary-based employees.

---

# Challenges Faced

## 1. Large Dataset Processing

The dataset contained over 2 million rows, which introduced challenges related to:
- memory usage
- processing time
- database loading performance

### Solution
The ETL pipeline was modularized into separate stages:
- extraction
- transformation
- warehouse loading

This improved maintainability and debugging.

---

## 2. Data Quality Issues

Several data quality issues were identified:
- missing values
- duplicate records
- inconsistent borough formatting
- salary fields stored as text with special characters

### Solution
Transformation scripts were implemented to:
- clean numeric fields
- standardize borough values
- remove duplicates
- handle null values appropriately

---

## 3. PostgreSQL Connection Issues

Initial setup involved:
- authentication problems
- Docker configuration issues
- Python package compatibility problems

### Solution
Dockerized PostgreSQL was configured for consistent local database deployment, and Python dependencies were standardized using a virtual environment.

---

# Solutions and Learnings

Through this project, the following concepts were learned and applied:

- ETL pipeline architecture
- Star Schema dimensional modeling
- PostgreSQL warehouse design
- Docker-based database deployment
- SQL-based transformations
- Data cleaning using Pandas
- Fact and dimension table design
- Analytical SQL querying

The project also improved understanding of:
- modular project organization
- separation of concerns
- scalable data engineering practices

---

# Future Enhancements

Potential future improvements include:

- Apache Airflow integration for orchestration
- Incremental data loading strategy
- Slowly Changing Dimensions (SCD)
- Query performance optimization using indexes
- Automated data validation checks
- Cloud deployment using AWS or Azure

---

# Conclusion

This project successfully implemented a complete Data Engineering and Analytics workflow using Python, PostgreSQL, SQL, and Docker.

The solution transformed raw payroll data into a structured analytical warehouse using a Star Schema design and enabled meaningful business analysis through SQL queries.

The project demonstrated:
- Data profiling and cleaning
- ETL pipeline implementation
- Dimensional modeling
- Warehouse loading strategies
- Analytical querying
- Modular project organization

The architecture was designed with scalability and maintainability in mind, allowing future enhancements such as workflow orchestration and incremental processing.
