# Dubai Real Estate Sales Analytics

An end-to-end business intelligence project using SQL Server, Excel and Power BI, demonstrating data quality validation, dimensional modelling, DAX calculations, interactive reporting and business insights.

## Project Overview

This project analyses Dubai's real estate transactions to evaluate sales performance, identify market trends and understand geographical and property-level contributions.

Over 1.37 million source records were processed to develop interactive analytical dashboards supporting data-driven business decisions.

## Business Objectives

- Monitor real estate sales performance across Dubai.
- Analyse monthly and yearly transaction trends.
- Evaluate year-over-year and month-over-month growth.
- Identify high-performing areas and property categories.
- Analyse average transaction values and sales contribution.
- Enable interactive area-level performance analysis.
- Improve reporting reliability through data quality validation.

## Tools and Technologies

| Technology | Purpose |
|---|---|
| SQL Server | Data storage and validation |
| T-SQL | Business analysis and reporting views |
| Excel | Interactive dashboards and Pivot Tables |
| Power Query | Data cleaning and transformation |
| Power BI | Business intelligence and visualisation |
| DAX | KPI calculations and time intelligence |
| GitHub | Project documentation |

## Dataset Overview

| Attribute | Details |
|---|---|
| Domain | Dubai Real Estate |
| Source file | dld_sales_transactions.csv |
| Original records | 1,372,277 |
| Analytical records | 839,481 |
| Reporting period | January 2020 – October 2026 |
| Dataset snapshot | 5 October 2026 |
| Currency | AED |

The dataset includes transaction dates, property classifications, geographical areas, transaction values, property sizes, parking availability and registration information.

The underlying data is attributed to Dubai Land Department. The exact download source and redistribution permissions require confirmation.

## Project Architecture

```text
Dubai Real Estate CSV Dataset
              |
              v
      SQL Server Raw Table
              |
              v
     Data Quality Validation
              |
              v
 SQL Analysis & Reporting Views
              |
        +-----+-----+
        |           |
        v           v
      Excel      Power BI
    Dashboard   Data Model
                    |
                    v
              DAX Measures
                    |
                    v
           Interactive Reports
                    |
                    v
            Business Insights
```

## 1. SQL Data Quality and Validation

The raw dataset was imported into SQL Server while preserving the original source records.

Data quality checks included:

- Duplicate transaction identification
- Missing transaction IDs
- Missing transaction dates
- Missing transaction values
- Invalid or non-positive transaction values
- Invalid property sizes
- Future transaction dates
- Historical date validation
- Missing geographical information
- Missing project and building information
- Missing property classifications
- Missing room information
- Parking and registration flag validation

The raw data was preserved to maintain source integrity and traceability.

[View SQL Data Quality Checks](SQL/01_Data_Quality_Checks.sql)

## 2. SQL Business Analysis

SQL queries were developed to analyse business performance using:

- Common Table Expressions (CTEs)
- Aggregate functions
- GROUP BY and HAVING
- RANK()
- LAG()
- Window functions
- Conditional aggregation
- CROSS JOIN
- NULLIF()
- SQL views

### Business Analysis

- Monthly sales performance
- Monthly transaction volumes
- Month-over-month growth
- Top-performing geographical areas
- Property type sales contribution
- Average transaction values
- Parking availability analysis

[View SQL Business Analysis](SQL/02_Business_Analysis.sql)

### Reporting Views

- vw_sales_details
- vw_MonthlySalesSummary
- vw_PropertyTypeSummary
- vw_PropertyTypeSummary_Recent

These views provide a reusable reporting layer for Excel and Power BI.

[View SQL Reporting Views](SQL/03_Reporting_Views.sql)

## 3. Excel Dashboard

An interactive Excel dashboard was developed using SQL Server as the data source.

### Features

- SQL Server connectivity
- Power Query
- Pivot Tables and Pivot Charts
- GETPIVOTDATA
- Interactive year slicer
- Dynamic KPI cards
- Monthly sales trend analysis
- Property type performance
- Year-over-year growth analysis
- Business insights

![Excel Dashboard](Screenshot/Excel_Dashboard.png)

## 4. Power BI Data Modelling

A star schema was developed to support analytical reporting and structured filter propagation.

### Fact Table

- vw_sales_details

### Dimension Tables

- Date_table
- Dim_Area
- Dim_Property_Type

### Modelling Features

- One-to-many relationships
- Single-direction filtering
- Dedicated date dimension
- Calendar attributes
- Month sorting
- Power Query transformations
- Query folding
- Disconnected parameter tables

![Star Schema](Screenshot/Star_Schema.png)

## 5. DAX Calculations

DAX measures were developed to support dynamic business reporting.

### Key Measures

- Total Sales Value
- Total Transactions
- Average Transaction Value
- Previous Year Sales
- Previous Month Sales
- Year-over-Year Sales Growth
- Month-over-Month Sales Growth
- Sales Contribution Percentage
- Dynamic Area Ranking
- Dynamic Visual Titles

### DAX Functions and Concepts

- SUM
- COUNTROWS
- DIVIDE
- CALCULATE
- SAMEPERIODLASTYEAR
- DATEADD
- RANKX
- ALLSELECTED
- Filter context
- Time intelligence

## 6. Power BI Dashboard

### Executive Sales Overview

The executive dashboard provides a consolidated view of Dubai's real estate sales performance.

Features include:

- Dynamic KPI cards
- Year-based filtering
- Monthly sales trends
- Property type analysis
- Dynamic Top N area analysis
- Field parameter-based metric selection
- Sales growth indicators

![Power BI Main Dashboard](Screenshot/PowerBI_Main_Dashboard.png)

### Area-Level Drill-Through

Enables users to investigate individual geographical areas and understand their transaction performance.

Features include:

- Area-specific KPIs
- Dynamic page titles
- Monthly performance trends
- Property type breakdown
- Back navigation

![Area Drillthrough](Screenshot/Area_Drillthrough.png)

### Custom Report Tooltip

A dedicated tooltip page was designed to provide additional contextual information without overcrowding the main dashboard.

![Property Tooltip](Screenshot/Property_Tooltip.png)

### Sales Deep Dive

An exploratory report page designed to investigate sales performance across multiple dimensions.

Features include:

- Decomposition tree
- Property type analysis
- Year-level analysis
- Geographical breakdown
- Monthly sales movement using a waterfall chart

![Sales Deep Dive](Screenshot/Sales_Deep_Dive.png)

## 7. Key Business Insights

### Overall Analytical Period

| KPI | Value |
|---|---:|
| Total Sales Value | AED 2.48 Trillion |
| Total Transactions | 839,481 |
| Average Transaction Value | AED 2.95 Million |

### 2024 vs 2025 Performance

| KPI | 2024 | 2025 |
|---|---:|---:|
| Total Sales | AED 519.92B | AED 682.33B |
| Transactions | 179,416 | 214,803 |
| Average Transaction Value | AED 2.90M | AED 3.18M |

### Business Findings

- Total sales value increased by approximately 31.24% in 2025 compared with 2024.
- Transaction volume increased by approximately 19.72%.
- Average transaction value increased by approximately 9.62%.
- Sales value grew faster than transaction volume, indicating an increase in average transaction value.
- The Unit property category contributed approximately 50.8% of total sales value in 2025.
- Business Bay emerged as a leading area by sales value in 2025.

These findings are derived from the project dataset and are not independently verified official market statistics.

## 8. Performance and Security

### Performance Considerations

- SQL-based reporting views
- Query folding
- Star schema modelling
- Reusable DAX measures
- Power BI Performance Analyzer
- Structured data transformations

### Row-Level Security

A dynamic Row-Level Security configuration was created using a sample user-access mapping table to demonstrate area-based access control.

Dummy email addresses were used for demonstration purposes. The security configuration requires further validation.

## 9. Repository Structure

```text
dubai-real-estate-sales-analytics/
|
|-- SQL/
|   |-- 01_Data_Quality_Checks.sql
|   |-- 02_Business_Analysis.sql
|   |-- 03_Reporting_Views.sql
|
|-- excel/
|   |-- Dubai_Real_Estate_Sales_Dashboard.xlsx
|
|-- PowerBI/
|   |-- Dubai_Real_Estate_Sales_Analytics.pbix
|
|-- Screenshot/
|   |-- Excel_Dashboard.png
|   |-- PowerBI_Main_Dashboard.png
|   |-- Area_Drillthrough.png
|   |-- Property_Tooltip.png
|   |-- Sales_Deep_Dive.png
|   |-- Star_Schema.png
|
|-- README.md
```

## 10. How to Reproduce the Project

1. Obtain the original Dubai real estate transaction dataset.
2. Create a SQL Server database named Sales.
3. Import the source dataset into dbo.DubaiSales_Raw using appropriate data types.
4. Execute the data
