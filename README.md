#  Enterprise E-Commerce Analytics Data Warehouse
### End-to-End SQL Server + Power BI + Medallion Architecture Project

<p align="center">

![SQL Server](https://img.shields.io/badge/SQL%20Server-2022-red?style=for-the-badge&logo=microsoftsqlserver)
![Power BI](https://img.shields.io/badge/Power%20BI-Dashboard-yellow?style=for-the-badge&logo=powerbi)
![Architecture](https://img.shields.io/badge/Architecture-Medallion-blue?style=for-the-badge)
![Data Warehouse](https://img.shields.io/badge/Data%20Warehouse-Star%20Schema-success?style=for-the-badge)
![License](https://img.shields.io/badge/License-MIT-green?style=for-the-badge)

</p>

---

#  Project Overview

This project demonstrates how raw transactional **E-Commerce** data can be transformed into an **Enterprise Analytics Platform** using SQL Server and Power BI.

The entire solution follows Microsoft's recommended **Medallion Architecture (Bronze → Silver → Gold)** and implements a scalable **Star Schema Data Warehouse** for enterprise reporting.

The project simulates a real-world Business Intelligence workflow used by modern organizations to support strategic decision-making.

---

#  Business Problem

Organizations collect millions of transactional records every day.

Operational (OLTP) databases are optimized for processing transactions—not for business analytics.

As a result, business users struggle to answer questions like:

- Which products generate the highest revenue?
- Which customers are the most valuable?
- Which sellers perform best?
- Which payment methods contribute the most revenue?
- Which states generate the highest sales?
- How are customer reviews changing over time?
- How much freight cost impacts profitability?

Answering these questions directly from normalized databases requires complex SQL queries and significant processing time.

---

#  Solution

This project transforms raw operational data into a scalable analytical platform using:

- Bronze Layer
- Silver Layer
- Gold Layer
- Star Schema
- Fact Tables
- Dimension Tables
- SQL Server ETL
- Power BI Dashboards

The result is a business-ready data warehouse optimized for fast reporting and interactive analytics.

---

#  Solution Architecture

```text
                    Raw CSV Files
                          │
                          ▼
                  Bronze Layer
            (Raw Data / Landing Zone)
                          │
                          ▼
                  Silver Layer
        (Cleaning • Validation • Standardization)
                          │
                          ▼
                   Gold Layer
          (Star Schema Data Warehouse)
                          │
                          ▼
                Power BI Dashboards
```

---

#  Bronze Layer

Stores raw source data exactly as received.

### Characteristics

- Raw ingestion
- Historical storage
- No transformations
- Source of truth
- Supports reprocessing

---

# Silver Layer

Contains cleaned, validated, and standardized data.

### Transformations

- Remove duplicates
- Handle NULL values
- Trim spaces
- Standardize text
- Data type conversion
- Business rule validation
- Data quality improvement

---

#  Gold Layer

Business-ready analytical model optimized for reporting.

### Contains

- Dimension Tables
- Fact Tables
- Star Schema

### Optimized For

- Power BI
- Executive Reporting
- Business Intelligence
- Self-Service Analytics

---

#  Star Schema

```text
                         Dim_Date
                            │
                            │
Dim_Customers ─────── Fact_Sales ─────── Dim_Products
                            │
                            │
                     Dim_Sellers

                Fact_Payments

                 Fact_Reviews
```

---

#  Data Warehouse Tables

## Dimension Tables

| Table |
|--------|
| dim_customers |
| dim_products |
| dim_sellers |
| dim_date |

---

## Fact Tables

| Table | Grain |
|--------|--------------------------|
| fact_sales | One Row = One Order Item |
| fact_payments | One Row = One Payment |
| fact_reviews | One Row = One Review |

---

#  ETL Pipeline

```text
CSV Files
    │
    ▼
Bronze Layer
    │
    ▼
Data Cleaning
    │
    ▼
Silver Layer
    │
    ▼
Business Transformations
    │
    ▼
Gold Layer
    │
    ▼
Power BI
```

---

## ETL Operations

- Data Loading
- Duplicate Removal
- Data Validation
- Data Standardization
- Data Type Conversion
- Dimension Loading
- Fact Loading
- Referential Integrity

---

#  Dashboard Overview

The solution contains **8 enterprise dashboards**.

---

##  Dashboard 1 — Executive Overview

Audience

- CEO
- CXO
- Business Leaders

KPIs

- Total Revenue
- Total Orders
- Total Customers
- Total Sellers
- Average Order Value
- Average Review Score
- Total Freight Cost
- YoY Growth
- MoM Growth

---

##  Dashboard 2 — Sales Performance

Visuals

- Revenue Trend
- Monthly Sales
- Daily Sales
- Sales by State
- Sales by Category
- Top Products
- Top Sellers

---

##  Dashboard 3 — Customer Analytics

Insights

- Customer Revenue
- Repeat Customers
- Customer Segmentation
- Revenue by City
- Revenue by State

---

##  Dashboard 4 — Product Performance

Insights

- Product Revenue
- Category Performance
- Product Mix
- Average Selling Price
- Product Weight Analysis

---

##  Dashboard 5 — Seller Performance

Insights

- Seller Revenue
- Seller Ranking
- Revenue by State
- Average Revenue per Seller

---

##  Dashboard 6 — Payment Analytics

Insights

- Payment Methods
- Installments
- Payment Distribution
- Payment Value
- Revenue by Payment Type

---

##  Dashboard 7 — Customer Satisfaction

Insights

- Average Review Score
- Rating Distribution
- Positive vs Negative Reviews
- Review Trend

---

##  Dashboard 8 — Time Intelligence

Insights

- Yearly Sales
- Quarterly Sales
- Monthly Sales
- Weekly Sales
- Weekend Analysis
- Seasonality

---

#  Enterprise KPIs

## Sales KPIs

- Total Revenue
- Total Orders
- Average Order Value
- Average Unit Price
- Freight Cost

---

## Customer KPIs

- Total Customers
- Repeat Customers
- Customer Lifetime Revenue
- Average Revenue per Customer

---

## Product KPIs

- Total Products
- Average Product Price
- Category Revenue

---

## Seller KPIs

- Total Sellers
- Seller Revenue
- Average Revenue per Seller

---

## Payment KPIs

- Payment Value
- Installment Analysis
- Payment Distribution

---

## Customer Experience KPIs

- Average Review Score
- Positive Review %
- Negative Review %

---

## Time Intelligence KPIs

- YoY Growth
- MoM Growth
- Running Total
- Seasonal Trends

---

#  SQL Features

This project demonstrates enterprise SQL Server development practices.

### SQL Concepts

- Medallion Architecture
- Star Schema
- Common Table Expressions (CTEs)
- Window Functions
- ROW_NUMBER()
- Aggregate Functions
- Data Cleaning
- Data Validation
- Surrogate Keys
- Foreign Keys
- Constraints
- Clustered Indexes
- Nonclustered Indexes
- ETL Pipelines

---

#  DAX Features

Power BI measures include:

- Time Intelligence
- Running Totals
- YoY Growth
- MoM Growth
- Dynamic KPIs
- Ranking
- Customer Segmentation
- Average Review Score
- Revenue Calculations
- Percentage Measures
- TOP N Analysis
- Variance Analysis

---

#  Power BI Features

The dashboard follows enterprise dashboard design principles.

### Features

- Star Schema Modeling
- Interactive Slicers
- Drillthrough
- Cross Filtering
- KPI Cards
- Dynamic Titles
- Conditional Formatting
- Tooltips
- Executive Layout
- Responsive Design
- Performance Optimization

---

#  Project Structure

```text
Enterprise-ECommerce-Analytics/

│
├── Datasets/
│
├── SQL Scripts/
│   ├── Bronze/
│   ├── Silver/
│   ├── Gold/
│   ├── ETL/
│   └── Indexes/
│
├── Power BI/
│   ├── Enterprise Dashboard.pbix
│   ├── Theme.json
│   └── Measures/
│
├── Images/
│   ├── Dashboard1.png
│   ├── Dashboard2.png
│   ├── Architecture.png
│   └── StarSchema.png
│
├── Documentation/
│   ├── Data Dictionary.pdf
│   ├── ETL Flow.pdf
│   └── Project Report.pdf
│
└── README.md
```

#  Installation Guide

### Clone Repository

```bash
git clone https://github.com/HU8Trader/Enterprise-E-Commerce-Analytics-Data-Warehouse

### Restore SQL Database

Execute SQL scripts in order:

1. Bronze
2. Silver
3. Gold
4. ETL
5. Indexes

### Open Power BI

Open

```
EcommerceDW_HiLyst_2026.pbix
```
Connect Data Base: and Load gold.dim and gold.fact data sets;
Refresh data.

---

#  Future Enhancements

- Incremental Refresh
- Data Factory Pipelines
- Microsoft Fabric Migration
- Azure SQL Database
- Synapse Analytics
- Row-Level Security
- AI-powered Insights
- Power BI Deployment Pipelines
- Real-time Streaming
- Forecasting Models

---

#  Author

## Himansh Upadhyay

**Enterprise Data Analytics | SQL Server | Power BI | Data Engineering**

 Email: himanshuapdhyay22@gmail.com

 LinkedIn: www.linkedin.com/in/himansh-upadhyay-a1b117343
 GitHub: www.linkedin.com/in/himansh-upadhyay-a1b117343

 Portfolio: https://www.youtube.com/@himansh.upadhyay

---

#  Support

If you found this project helpful:

-  Star this repository
-  Fork this repository
-  Share it with others

---

<p align="center">

**Built with  using SQL Server, Power BI, and Enterprise Data Engineering Best Practices**

</p>
