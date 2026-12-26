# OzMart | Retail Data Warehouse & SQL Analytics

**Jiayi Chen · The University of Queensland · BISM7233 A1 · 2026**

Individual academic case study | SQL Server · SSIS · SSMS · Dimensional Modelling

## Project overview

This project designs and implements a dimensional warehouse for retail analytics, integrating transaction and reference data for analysis across customers, products, suppliers, dates and Australian states.

| Fact tables | Dimensions | Data flows | Analytical queries |
|:---:|:---:|:---:|:---:|
| **1** | **5** | **6** | **3** |

## My contribution

- Designed the star schema at sales transaction-line grain.
- Built SSIS ETL flows using SQL Server and CSV inputs, lookups and derived columns.
- Addressed data-type and lookup-mapping issues.
- Wrote SQL queries with joins, aggregation and window functions for customer, product and supplier analysis.

## Dimensional model

![Original submitted star schema](assets/submitted-star-schema.png)

## ETL implementation

The original SSIS package contains Customer, Date, Product, Sale, Seller and State data flows.

- [Original package component and path inventory](evidence/ozmart_ssis_graph.json) — extracted from the SSIS XML.
- [Derived-column expressions](source/derived_column_expressions.json) — extracted from the original package.
- [Lookup queries](source/ozmart_lookup_queries.sql) — SQL commands extracted from the original package.

## Analytical SQL

| Business question | Original query |
|---|---|
| Customer segmentation | Highest-revenue age group per state |
| Product performance | Top five product categories by sales quantity per state |
| Supplier performance | Top five NSW suppliers per year |

[Three original analytical SQL queries](source/ozmart_queries.sql) recovered from the submitted Word report.

### Original query results — regional product rankings

![Original SQL result rows 1–32](assets/product-rankings-part-1.png)

![Original SQL result rows 33–40](assets/product-rankings-part-2.png)

## Evidence

[Original evidence and source index](docs/EVIDENCE.md). The full SSIS package, SQL Server backup and raw reference data remain private because they include environment metadata or row-level records. The SQL and SSIS extracts are from the original coursework; they have not been rerun against the original warehouse for this portfolio.
