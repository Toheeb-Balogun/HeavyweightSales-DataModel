# Heavyweight Sales Data Model

## Overview

This project presents a SQL Server-based data model designed to support the operations and analytics requirements of a direct-to-consumer supplement business.

The business operates primarily through an e-commerce platform, with additional processes managed through spreadsheets and manual tracking. The objective of this project is to consolidate these fragmented data sources into a structured, scalable database that supports both transactional operations and analytical reporting.

The solution is designed with a clear separation between operational data (OLTP) and analytical structures (OLAP), ensuring both system performance and reporting flexibility.

---

## Business Context

The organisation sells nutritional supplements in multiple formats, sizes, and flavours. Each product variant represents a distinct sellable unit with its own pricing, inventory, and lifecycle.

Key operational challenges included:

- Fragmented data across Shopify, spreadsheets, and email-based processes  
- Lack of visibility into inventory levels and stock movements  
- No structured approach to tracking supplier costs over time  
- Limited ability to analyse customer behaviour and product performance  
- Inconsistent handling of returns and refunds  

This project addresses these challenges by introducing a centralised data model that supports core business processes and enables reliable reporting.

---

## Objectives

The primary objectives of this data model are to:

- Consolidate operational data into a single source of truth  
- Support day-to-day business processes such as order management and inventory tracking  
- Enable historical tracking of pricing and supplier costs  
- Provide a foundation for analytical reporting and dashboarding  
- Ensure scalability for future enhancements such as bundles and subscriptions  

---

## Solution Architecture

The solution is structured into two distinct layers:

### 1. Transactional Layer (OLTP)

A normalised database designed to support operational processes, including:

- Customer and order management  
- Product catalogue and variant management  
- Inventory tracking through stock movements  
- Supplier and purchasing management  
- Returns and issue tracking  

### 2. Analytical Layer (OLAP)

A denormalised star schema designed to support reporting and business intelligence tools.

This layer enables efficient querying for:

- Revenue analysis  
- Product performance  
- Customer behaviour  
- Time-based trends  

---

## Data Domains

The model covers the following core domains:

- Customer and website activity  
- Product catalogue and variants  
- Order processing  
- Inventory management  
- Supplier and purchasing  
- Returns and refunds  

---

## Key Design Decisions

### Product and Variant Structure

Products are modelled at two levels:

- Product: the high-level business concept (e.g. a supplement type)  
- ProductVariant: the sellable unit defined by format, size, and flavour  

This approach ensures accurate inventory tracking and pricing at the level at which transactions occur.

---

### Order Modelling

Orders are structured using:

- OrderHeader: one record per order  
- OrderItems: one record per product variant within the order  

The defined grain is one row per product variant per order, enabling precise revenue calculations and product-level analysis.

---

### Inventory Management

Inventory is modelled as a movement-based system rather than a static stock table.

All stock changes are recorded as transactions, including:

- Sales  
- Supplier purchases  
- Returns  
- Manual adjustments  

Current stock levels are derived as the sum of all movements, ensuring consistency and traceability.

---

### Pricing and Cost History

Pricing is stored in a separate table with effective date ranges, allowing:

- Historical price tracking  
- Accurate margin analysis  
- Time-based reporting  

This design supports changes in both selling price and supplier cost over time.

---

### Returns Handling

Returns are captured using a structured approach that separates:

- Return-level information (reason, status)  
- Item-level details (quantity, outcome)  

This enables tracking of both operational and financial impact.

---

### Separation of OLTP and OLAP

Operational and analytical workloads are separated using dedicated schemas.

- OLTP schemas handle transactional processes  
- The Analytics schema supports reporting  

This ensures clarity, maintainability, and scalability.

---

## Analytical Model (Star Schema)

The analytical layer is built using a star schema.

### Fact Table

- FactSales  
  - Grain: one row per order item  

### Dimension Tables

- DimCustomer  
- DimProduct  
- DimDate  

### Structure

This structure supports efficient aggregation and simplifies reporting queries.

---

## Data Processing Approach

Data is initially loaded using SQL scripts and bulk operations.

The design supports integration with ETL tools such as SQL Server Integration Services (SSIS) for automated data pipelines.

The transformation process follows a standard pattern:

1. Extract data from transactional tables  
2. Transform and join into analytical structures  
3. Load into the star schema  

---

## Data Validation

Before building the analytical layer, validation checks were performed to ensure data integrity, including:

- Reconciliation of order totals against line items  
- Verification of referential integrity  
- Consistency checks on inventory movements  

This step ensures that analytical outputs are based on reliable data.

---

## Technology Stack

- SQL Server (T-SQL)  
- Visual Studio Code  
- Git and GitHub  
- SQL Server Integration Services (planned for ETL)  

---

## Future Enhancements

The model is designed to support future extensions, including:

- Product bundle modelling  
- Discount and promotion handling  
- Subscription-based sales  
- Multi-location inventory management  
- Automated ETL pipelines  
- Integration with Power BI for reporting  

---

## Outcome

This project demonstrates the ability to:

- Translate business requirements into a structured data model  
- Design scalable transactional systems  
- Build analytics-ready data structures  
- Apply best practices in data modelling and data engineering  

---

## Author

Toheeb Balogun  
Data Analyst | SQL | Power BI | Analytics Engineering