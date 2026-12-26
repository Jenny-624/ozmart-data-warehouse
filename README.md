# OzMart | Retail Data Warehouse & SQL Analytics

**Jiayi Chen · University of Queensland · BISM7233 A1 · Individual academic project (2026)**

An end-to-end dimensional data warehouse for a retail case study, connecting transaction records and reference data to customer, product and supplier analytics using SQL Server and SQL Server Integration Services (SSIS).

| Fact table | Dimensions | SSIS data flows | Analytical SQL queries |
|:---:|:---:|:---:|:---:|
| **1** | **5** | **6** | **3** |

## 1. Business problem and contribution

Operational systems support transactions; a dimensional warehouse enables analysis across time, location, customers, products and suppliers. I designed the star schema at sales transaction-line grain, built SSIS data flows, resolved data-type and lookup-mapping issues, and wrote SQL queries using joins, aggregation and window functions.

![Original submitted dimensional model](assets/submitted-star-schema.png)

The conceptual model above is from my submitted report; the physical SQL schema uses names such as `seller` and `category_name`. See [schema and mapping](docs/SCHEMA.md).

## 2. ETL implementation

The original package includes six data flows: Customer, Date, Product, Sale, Seller and State. Its 28 pipeline components include 13 lookups, derived columns, sort, and OLE DB/flat-file inputs and destinations.

![SSIS data flow map reconstructed from the original XML](assets/etl-map.png)

The diagram is a portfolio visualization of the actual SSIS package's component paths, not a replacement for the original. Inspect the [extracted transformation expressions](source/derived_column_expressions.json) and [component graph](evidence/ozmart_ssis_graph.json). The native package remains private because it carries environment metadata.

## 3. SQL analytics

| Business question | Approach |
|---|---|
| Customer segmentation | Highest-revenue age group per state |
| Product performance | Top five product categories by sales quantity per state |
| Supplier performance | Top five NSW suppliers per year |

All three queries use `ROW_NUMBER() OVER (PARTITION BY ... ORDER BY ...)` to rank grouped results.

### Original result: regional product rankings

![Original SQL result, rows 1–32](assets/product-rankings-part-1.png)

![Original SQL result, rows 33–40](assets/product-rankings-part-2.png)

The result contains 40 ranked entries across eight states and territories. These are historical assignment outputs, not live retail KPIs. [Read recovered SQL](source/ozmart_queries.sql).

## 4. Explore the implementation

- [Derived-column expressions extracted from the original SSIS package](source/derived_column_expressions.json)
- [Original analytical SQL recovered from the report](source/ozmart_queries.sql)
- [Lookup SQL extracted from the package](source/ozmart_lookup_queries.sql)
- [ETL architecture and compatibility](docs/ETL.md)
- [Schema and mapping](docs/SCHEMA.md)
- [Synthetic test fixture](demo/fixture.sql) and [query runner](demo/run_queries.py): a small, independently executable example using the recovered SQL with fabricated rows, not real business data.

Run the example locally with Python 3 (standard library only):

```bash
python3 demo/run_queries.py
python3 verify.py
python3 -m unittest discover -s tests -v
```

## 5. Evidence and scope

[Evidence index](docs/EVIDENCE.md) · [Reproduction notes](docs/REVIEW.md)

The original SQL Server backup, raw lookup data and private connection details are deliberately not published. The native SSIS package remains private because it retains environment metadata; it needs SQL Server, compatible SSIS tooling and authorized input data to run. The original assignment's SSIS execution was not rerun for this portfolio. Synthetic checks validate the SQL logic on a small fixture, not the original warehouse's outputs. No open-source licence is asserted.
