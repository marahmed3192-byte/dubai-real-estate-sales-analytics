# dubai-real-estate-sales-analytics
End-to-end Dubai Real Estate Sales Analytics using SQL Server, Excel and Power BI, featuring data quality validation, advanced DAX, star schema modeling and interactive reporting.

# Dubai Real Estate Sales Analytics

## Project Overview

An end-to-end data analytics project designed to evaluate Dubai's real estate transaction performance, identify market trends, assess property demand and generate actionable business insights.

The project integrates SQL Server, Microsoft Excel and Power BI to transform over 1.37 million source transaction records into interactive analytical dashboards.

## Business Objectives

- Monitor real estate sales performance across Dubai.
- Analyse monthly and yearly transaction trends.
- Evaluate year-over-year and month-over-month sales growth.
- Identify high-performing locations and property types.
- Analyse average transaction values and revenue contribution.
- Enable interactive, area-level performance analysis.
- Establish data quality checks to improve reporting reliability.

## Tools and Technologies

| Technology | Purpose |
|---|---|
| SQL Server | Data storage, validation and transformation |
| T-SQL | Business analysis and reporting views |
| Microsoft Excel | Pivot-based reporting and dashboards |
| Power Query | Data cleaning and transformation |
| Power BI | Interactive business intelligence reporting |
| DAX | KPI calculations and time intelligence |
| GitHub | Project documentation and version management |

## Dataset Overview

- Domain: Dubai Real Estate
- Source file: dld_sales_transactions.csv
- Original records: 1,372,277
- Analytical records: 839,481
- Reporting period: January 2020 – October 2026
- Dataset snapshot: 5 October 2026
- Currency: AED

The dataset includes transaction dates, property categories, geographical areas, transaction values, property sizes, parking availability and registration information.

The underlying data is attributed to Dubai Land Department. The exact original download URL and redistribution terms require confirmation.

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

Business analysis included:

- Monthly sales performance
- Monthly transaction volumes
- Month-over-month growth
- Top-performing geographical areas
- Property type revenue contribution
- Average transaction values
- Parking availability analysis

### Reporting Views

- vw_sales_details
- vw_MonthlySalesSummary
- vw_PropertyTypeSummary
- vw_PropertyTypeSummary_Recent

These views provide a reusable reporting layer for Excel and Power BI.

## 3. Excel Dashboard

An interactive Excel dashboard was developed using SQL Server as the data source.

### Excel Features

- SQL Server connectivity
- Power Query
- Pivot Tables
- Pivot Charts
- GETPIVOTDATA
- Interactive year slicer
- Dynamic KPI cards
- Monthly sales trend analysis
- Property type performance
- Business insights

![Excel Dashboard](Screenshots/Excel_Dashboard.png)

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
- Calendar hierarchy
- Month sorting
- Power Query transformations
- Query folding
- Disconnected parameter tables

![Star Schema](Screenshots/Star_Schema.png)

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

![Power BI Main Dashboard](Screenshots/PowerBI_Main_Dashboard.png)

### Area-Level Drill-Through

Enables users to investigate individual geographical areas and understand their transaction performance.

Features include:

- Area-specific KPIs
- Dynamic page titles
- Monthly performance trends
- Property type breakdown
- Back navigation

![Area Drillthrough](Screenshots/Area_Drillthrough.png)

### Custom Report Tooltip

A dedicated tooltip page was designed to provide additional contextual information without overcrowding the main dashboard.

![Property Tooltip](Screenshots/Property_Tooltip.png)

### Sales Deep Dive

An exploratory report page designed to investigate
