# E-Commerce Data Warehouse | SQL Server

## 📌 Project Overview

This project demonstrates the development of an E-Commerce Data Warehouse using Microsoft SQL Server.

The project follows a Medallion Architecture (Bronze, Silver, and Gold) to integrate data from CRM and ERP source systems, perform data cleaning and transformation, and create structured, analysis-ready datasets.

The primary objective is to build a complete data warehousing solution using SQL and dimensional data modelling.

## 🏗️ Data Architecture

The project follows three architectural layers:

### 1. Bronze Layer
- Loads raw data from CRM and ERP source systems.
- Stores data in its original format.
- Acts as the initial landing layer.

### 2. Silver Layer
- Cleans and standardizes raw data.
- Handles duplicate records and NULL values.
- Performs data type conversions.
- Standardizes inconsistent values and formats.
- Integrates data from multiple source systems.

### 3. Gold Layer
- Creates business-ready SQL views.
- Implements dimensional data modelling.
- Organizes data into dimension and fact views.
- Prepares structured data for analytical reporting.

## ⭐ Data Model

The Gold Layer follows a Star Schema structure.

**Dimension Views**
- `gold.dim_customers`
- `gold.dim_products`

**Fact View**
- `gold.facts_sales`

The sales fact view connects customer and product dimensions using their respective keys.

## 🛠️ Technologies Used

- Microsoft SQL Server
- SQL Server Management Studio (SSMS)
- SQL
- Draw.io

## 💡 SQL Skills Demonstrated

**SQL Fundamentals**
- SELECT, INSERT, UPDATE, DELETE
- CREATE, ALTER, DROP
- Filtering and Sorting
- DISTINCT and CASE WHEN

**Data Cleaning & Transformation**
- NULL Handling (ISNULL, COALESCE, NULLIF)
- Data Standardization
- Duplicate Removal
- Data Type Conversion
- String Manipulation

**Advanced SQL**
- INNER JOIN and LEFT JOIN
- Subqueries
- Common Table Expressions (CTEs)
- Window Functions (ROW_NUMBER, LEAD)
- Aggregate Functions
- Views

**Data Warehousing**
- Medallion Architecture
- Bronze, Silver, and Gold Layers
- ETL / Data Transformation
- Star Schema
- Fact and Dimension Tables
- Surrogate Keys
- Data Validation

## 📂 Repository Structure

```text
E-commerce_Datawarehouse-/
│
├── DRAW.io or ARCHITECT/
│   └── Warehouse_architecture_drawio/
│       ├── architecture.drawio
│       └── .$architecture.drawio.bkp
│
└── SQL/
    ├── BRONZE/
    ├── SILVER/
    └── GOLD/
```

## 🎯 Project Outcome

Successfully designed and implemented an E-Commerce Data Warehouse using SQL Server, following a three-layer architecture.

The project demonstrates practical experience in data ingestion, data cleaning, transformation, SQL querying, dimensional modelling, and data validation.

---

**Author:** Aayan Nabilal Shaikh
