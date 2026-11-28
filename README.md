# Dubai Real Estate Sales Analytics

An end-to-end Business Intelligence project using SQL Server, Microsoft Excel and Power BI, demonstrating data quality validation, business analysis, dimensional modelling, DAX calculations, interactive reporting and business insights.

## Project Overview

This project analyses Dubai's real estate transactions to evaluate sales performance, identify market trends and understand geographical and property-level contributions.

Over 1.37 million source records were processed to develop interactive analytical dashboards supporting data-driven business decisions.

## Business Objectives

- Monitor real estate sales performance across Dubai.
- Analyse monthly and yearly transaction trends.
- Evaluate year-over-year and month-over-month growth.
- Identify high-performing geographical areas and property categories.
- Analyse average transaction values and sales contribution.
- Enable interactive area-level performance analysis.
- Improve reporting reliability through data quality validation.

## Tools and Technologies

| Technology | Purpose |
|---|---|
| SQL Server | Data storage and validation |
| T-SQL | Business analysis and reporting views |
| Microsoft Excel | Interactive dashboards and Pivot Tables |
| Power Query | Data cleaning and transformation |
| Power BI | Business intelligence and visualisation |
| DAX | KPI calculations and time intelligence |
| GitHub | Project documentation and version management |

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

### Data Source and License

The following dataset has been identified as the likely matching source based on the filename, record count and snapshot date.

- **Dataset:** Dubai Real Estate Sales Transactions (DLD, 2004–2026)
- **Publisher:** [Dubai Real Estate Data](https://www.dubairealestatedata.com)
- **Original source:** [Dubai Land Department Open Data](https://dubailand.gov.ae/en/open-data/real-estate-data/) via Dubai Pulse
- **Dataset platform:** [Hugging Face](https://huggingface.co/datasets/dubairealestatedata/dubai-real-estate-sales-transactions)
- **Dataset version:** 5 October 2026
- **Reported license:** [Creative Commons Attribution 4.0 International (CC BY 4.0)](https://creativecommons.org/licenses/by/4.0/)

The exact source version and applicable redistribution license have not been independently verified.

### Data Attribution

Dubai Real Estate Data (dubairealestatedata.com), based on Dubai Land Department open data.

The original dataset was imported into SQL Server, validated, filtered, transformed and aggregated for analytical reporting using SQL, Excel and Power BI.

This project was independently developed for educational and portfolio purposes and is not affiliated with or endorsed by Dubai Land Department.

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

### Data Quality Checks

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

The raw data was preserved to maintain source integrity and traceability. Data quality issues were identified before downstream reporting and analysis.

[View SQL Data Quality Checks](SQL/01_Data_Quality_Checks.sql)

## 2. SQL Business Analysis

SQL queries were developed to analyse business performance and identify meaningful transaction patterns.

### SQL Concepts Implemented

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
- Month-over-month sales growth
- Month-over-month transaction growth
- Top-performing geographical areas
- Property type sales contribution
- Average transaction values
- Parking availability analysis

[View SQL Business Analysis](SQL/02_Business_Analysis.sql)

### Reporting Views

| View Name | Purpose |
|---|---|
| vw_sales_details | Transaction-level reporting |
| vw_MonthlySalesSummary | Monthly sales and transaction analysis |
| vw_PropertyTypeSummary | Property type performance analysis |
| vw_PropertyTypeSummary_Recent | Property type analysis from 2020 onwards |

These views provide a reusable reporting layer for Excel and Power BI, reducing the need to recreate reporting queries across different analytical tools.

[View SQL Reporting Views](SQL/03_Reporting_Views.sql)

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
- Year-over-year growth analysis
- Business insights

### Dashboard KPIs

- Total Sales Value
- Total Transactions
- Average Transaction Value
- Distinct Property Types

![Excel Dashboard](Screenshot/Excel_Dashboard.png)

## 4. Power BI Data Modelling

A star schema was developed to support analytical reporting and structured filter propagation.

### Fact Table

- vw_sales_details

### Dimension Tables

- Date_table
- Dim_Area
- Dim_Property_Type

### Data Modelling Features

- Star schema architecture
- One-to-many relationships
- Single-direction filtering
- Dedicated date dimension
- Calendar attributes
- Month sorting
- Power Query transformations
- Query folding
- Disconnected parameter tables

The dimensional model separates transaction-level data from descriptive attributes, supporting reusable calculations and structured filtering.

![Star Schema](Screenshot/Star_Schema.png)

## 5. DAX Calculations

DAX measures were developed to support dynamic business reporting and time-based performance analysis.

### Key Measures

| Measure | Business Purpose |
|---|---|
| Total Sales Value | Measure overall transaction value |
| Total Transactions | Measure transaction volume |
| Average Transaction Value | Evaluate average transaction size |
| Previous Year Sales | Compare historical performance |
| Previous Month Sales | Compare monthly performance |
| Year-over-Year Sales Growth | Evaluate annual sales growth |
| Month-over-Month Sales Growth | Evaluate monthly sales growth |
| Sales Contribution Percentage | Analyse relative sales contribution |
| Dynamic Area Ranking | Identify high-performing areas |
| Dynamic Visual Titles | Display context-aware report titles |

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
- Dynamic measures
- Field parameters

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
- Interactive visual filtering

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

The tooltip includes sales value, transaction volume and average transaction value.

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
| Property Categories | 4 |

### 2024 vs 2025 Performance

| KPI | 2024 | 2025 |
|---|---:|---:|
| Total Sales | AED 519.92B | AED 682.33B |
| Transactions | 179,416 | 214,803 |
| Average Transaction Value | AED 2.90M | AED 3.18M |

### Business Findings

**Sales Growth**

Total sales value increased by approximately 31.24% in 2025 compared with 2024.

**Transaction Growth**

Transaction volume increased by approximately 19.72%, indicating increased transaction activity within the analysed dataset.

**Average Transaction Value**

Average transaction value increased by approximately 9.62%.

**Sales Value vs Transaction Volume**

Sales value grew faster than transaction volume, indicating an increase in average transaction value.

**Property Type Contribution**

The Unit property category contributed approximately 50.8% of total sales value in 2025.

**Geographical Performance**

Business Bay emerged as a leading area by sales value in 2025.

These findings are derived from the project dataset and are not independently verified official market statistics.

## 8. Performance and Security

### Performance Considerations

- SQL-based reporting views
- Query folding
- Star schema modelling
- Reusable DAX measures
- Power BI Performance Analyzer
- Structured data transformations
- Separation of fact and dimension tables

Power BI Performance Analyzer was used to examine visual execution and DAX query performance.

### Row-Level Security

A dynamic Row-Level Security configuration was created using a sample user-access mapping table to demonstrate area-based access control.

The configuration was designed to restrict data visibility based on geographical area assignments.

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
4. Execute the data quality validation scripts.
5. Execute the business analysis scripts.
6. Create the SQL reporting views.
7. Connect Excel and Power BI to the SQL Server database.
8. Update the data source connection if required.
9. Refresh the reports and validate the results.

The original raw CSV dataset and initial table creation scripts are not included in this repository.

## 11. Project Limitations

- The 2026 dataset contains partial-year information.
- October 2026 contains incomplete monthly data.
- Dynamic Row-Level Security requires further validation.
- Power BI Service deployment and scheduled refresh have not been implemented.
- Refreshing the reports requires access to the underlying SQL Server database.
- The original dataset version and applicable redistribution license require independent verification.

## 12. Future Enhancements

- Automated data ingestion
- Incremental data refresh
- Power BI Service deployment
- Scheduled reporting
- Automated data quality monitoring
- Sales forecasting
- Anomaly detection

## 13. Skills Demonstrated

- End-to-end data analytics
- Data profiling and data quality validation
- SQL query development
- Business intelligence reporting
- Data transformation
- Dimensional data modelling
- Advanced Excel reporting
- DAX calculations
- Time intelligence
- Interactive dashboard development
- Business KPI analysis
- Performance analysis
- Data storytelling
- Technical documentation

## Conclusion

This project demonstrates an end-to-end business intelligence workflow covering data validation, SQL analysis, data transformation, dimensional modelling, DAX calculations, interactive visualisation and business insight generation.

It highlights the ability to work with large transactional datasets, establish reusable reporting layers and translate complex data into meaningful analytical reports that support data-driven business decisions.

## Author

**Maryam Ahmed**

Data Analyst | Power BI | SQL | Advanced Excel

[GitHub Profile](https://github.com/marahmed3192-byte)
