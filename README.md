[![SQL Server](https://img.shields.io/badge/SQL%20Server-CC2927?style=for-the-badge)](https://learn.microsoft.com/en-us/sql/sql-server/)

[![T-SQL](https://img.shields.io/badge/T--SQL-0078D4?style=for-the-badge)](https://learn.microsoft.com/en-us/sql/t-sql/language-reference)

[![ETL](https://img.shields.io/badge/ETL-Pipeline-orange?style=for-the-badge)](./scripts)

[![License](https://img.shields.io/badge/License-MIT-green?style=for-the-badge)](./LICENSE)

![Architecture](https://img.shields.io/badge/Architecture-Medallion-purple?style=for-the-badge)
![Data Model](https://img.shields.io/badge/Data%20Model-Star%20Schema-blue?style=for-the-badge)
![Data Quality](https://img.shields.io/badge/Data%20Quality-SQL-green?style=for-the-badge)


## Project Overview

This project demonstrates the development of an end-to-end 
Data Warehouse using Microsoft SQL Server, following the 
Medallion Architecture (Bronze, Silver, and Gold).

It integrates data from CRM and ERP source systems through 
ETL pipelines, performs data cleansing and transformation, 
and delivers business-ready datasets using Star Schema modeling.

The primary objective is to build a reliable and scalable 
data foundation for business analytics and reporting.

## Data Architecture

The data architecture follows the Medallion Architecture,
consisting of Bronze, Silver, and Gold layers.


![Data Architecture](docs/data_architecture.png)

### Architecture Layers

| Layer | Purpose | Implementation |
|-------|---------|----------------|
| Bronze | Raw data ingestion | CSV files, BULK INSERT, Stored Procedures |
| Silver | Data cleansing and transformation | T-SQL, Data Standardization, Data Validation |
| Gold | Business-ready data | SQL Views, Star Schema, Data Integration |



### Bronze Layer — Raw Data

- Ingests raw data from CRM and ERP source systems.
- Preserves the original source data without transformations.
- Implements batch processing using BULK INSERT.
- Uses a full-load strategy with Truncate and Insert.

### Silver Layer — Cleaned Data

- Removes duplicate and invalid records.
- Handles missing values and inconsistent data formats.
- Performs data cleansing, standardization, and normalization.
- Applies derived columns and data enrichment techniques.

### Gold Layer — Business-Ready Data

- Integrates cleaned data from the Silver Layer.
- Implements dimensional modeling using Star Schema.
- Creates fact and dimension views.
- Provides structured data for business analytics and reporting.


---

## Data Integration

The data warehouse integrates six source datasets from two
different business systems: CRM and ERP.

![Data Integration](docs/data_integration.png)

### Source Systems

| Source | Dataset | Description |
|--------|---------|-------------|
| CRM | crm_cust_info | Customer information |
| CRM | crm_prd_info | Product information |
| CRM | crm_sales_details | Sales transactions |
| ERP | erp_cust_az12 | Additional customer details |
| ERP | erp_loc_a101 | Customer location information |
| ERP | erp_px_cat_g1v2 | Product categories and subcategories |

Data from both systems is integrated using common business
keys to create a unified view of customers, products, and
sales transactions

---

## ETL Pipeline and Data Flow

The ETL pipeline transforms raw source data into reliable,
structured, and business-ready datasets through multiple
processing layers.

![Data Flow](docs/data_flow.png)

### Extraction

- Extracts data from six CRM and ERP CSV datasets.
- Performs full extraction using batch processing.
- Loads raw data into Bronze Layer tables.

### Transformation

- Removes duplicate records and unwanted spaces.
- Handles missing and invalid values.
- Standardizes categorical values and date formats.
- Applies business rules and data enrichment.
- Integrates related datasets using SQL joins.

### Loading

- Uses a full-load strategy with Truncate and Insert.
- Populates cleaned tables in the Silver Layer.
- Creates analytical views in the Gold Layer.
- Uses stored procedures for reusable data loading.

<details>
<summary>ETL Methods — Reference Diagram</summary>

![ETL Methods](docs/ETL.png)

</details>
---

## Data Modeling — Star Schema

The Gold Layer implements a Star Schema to simplify
analytical queries and support business intelligence.

The model consists of one central fact view and two
dimension views connected through surrogate keys.

![Star Schema](docs/data_model.png)

### Dimension Views

| View | Description |
|------|-------------|
| gold.dim_customers | Customer demographic and geographic information |
| gold.dim_products | Product details, categories, cost, and product attributes |

### Fact View

| View | Description |
|------|-------------|
| gold.fact_sales | Sales transactions, order dates, quantities, prices, and sales amounts |

### Key Modeling Concepts

- Surrogate Keys
- Fact and Dimension Modeling
- One-to-Many Relationships
- Business Keys
- Dimensional Modeling
- Data Integration
- Analytical SQL Views

For detailed column definitions, refer to the
[Data Catalog](docs/data_catalog.md).

---

## Data Quality and Validation

Data quality checks are used to improve the accuracy,
consistency, and reliability of warehouse data.

The validation strategy covers:

- Duplicate and NULL key detection.
- Missing and invalid value identification.
- Unwanted whitespace detection.
- Date consistency validation.
- Sales amount, quantity, and price validation.
- Data standardization checks.
- Referential integrity between fact and dimension views.
- Source-to-target record count verification.
---

## Project Documentation

| Document | Description |
|----------|-------------|
| [Data Architecture](docs/data_architecture.webp) | High-level warehouse architecture |
| [Data Flow](docs/data_flow.webp) | End-to-end data lineage |
| [Data Integration](docs/data_integration.webp) | CRM and ERP relationships |
| [Data Model](docs/data_model.webp) | Sales Star Schema |
| [Data Catalog](docs/data_catalog.md) | Gold Layer column definitions |
| [Naming Conventions](docs/naming_conventions.md) | Database naming standards |
| [Data Layers](docs/data_layers.pdf) | Detailed architecture layer documentation |


---

## Repository Structure

```text
sql-Data-wareHouse-Project/
│
├── datasets/                    # Raw CRM and ERP datasets
│
├── docs/                        # Project documentation
│   ├── data_architecture.webp
│   ├── data_flow.webp
│   ├── data_integration.webp
│   ├── data_model.webp
│   ├── ETL.webp
│   ├── data_catalog.md
│   ├── naming_conventions.md
│   └── data_layers.pdf
│
├── scripts/                     # SQL implementation
│   ├── bronze/                  # Data ingestion
│   ├── silver/                  # Data transformation
│   └── gold/                    # Dimensional modeling
│
├── tests/                       # Data quality checks
├── LICENSE                      # MIT License
└── README.md                    # Project documentation
```
---

## Getting Started

### Prerequisites

- Microsoft SQL Server
- SQL Server Management Studio (SSMS)
- Git
- CRM and ERP source datasets

### Step 1: Clone the Repository

```bash
git clone https://github.com/vuduthuri12/sql-Data-wareHouse-Project.git
```

### Step 2: Initialize the Data Warehouse

Create the database and the required schemas:

```sql
CREATE DATABASE DataWarehouse;
GO

USE DataWarehouse;
GO

CREATE SCHEMA bronze;
GO

CREATE SCHEMA silver;
GO

CREATE SCHEMA gold;
GO
```

If the database and schemas already exist, skip this step.

### Step 3: Load the Bronze Layer

- Execute the Bronze Layer table creation scripts.
- Update the CSV file paths in the data loading scripts.
- Create and execute the Bronze stored procedure.

```sql
EXEC bronze.load_bronze;
```

### Step 4: Process the Silver Layer

- Execute the Silver Layer table creation scripts.
- Run the data cleansing and transformation scripts.
- Validate the transformed datasets.

### Step 5: Build the Gold Layer

Execute the Gold Layer scripts to create the analytical views:

- gold.dim_customers
- gold.dim_products
- gold.fact_sales

### Step 6: Validate the Data

Execute the available data quality scripts in the tests
directory to verify data consistency and integrity.

---

## Future Enhancements

- Implement incremental data loading.
- Automate ETL workflows using Apache Airflow.
- Implement Slowly Changing Dimensions (SCD Type 2).
- Integrate Power BI for interactive dashboards.
- Implement automated data quality testing.
- Introduce pipeline monitoring and logging.
- Explore cloud data warehousing using Google BigQuery.
- Implement CI/CD for SQL deployment.

  ---

## Acknowledgements

This project was developed as a hands-on Data Engineering
learning project inspired by the SQL Data Warehouse course
by Data with Baraa.

Credits to Data with Baraa for the reference architecture,
datasets, diagrams, and learning materials.

## License

This project is licensed under the MIT License.
See the [LICENSE](LICENSE) file for more information.

## About the Author

**Vuduthuri Naveen Reddy**

Computer Science and Engineering (AI & ML) Student

Passionate about Data Engineering, Data Analytics,
Machine Learning, and building reliable data solutions.

[![GitHub](https://img.shields.io/badge/GitHub-Profile-black?style=for-the-badge&logo=github)](https://github.com/vuduthuri12)

---

If you find this project useful, consider giving
the repository a star!
