# Dimensional model and physical names

The conceptual grain is one sales transaction line. The physical queries use five dimensions joined via surrogate-style keys to the central Sales fact table.

| Conceptual entity | Physical table | Join key / analysis fields |
|---|---|---|
| Sale | dbo.sale | customer_key, date_key, product_key, seller_key, state_key; revenue, quantity_sold |
| Customer | dbo.customer | customer_key, age |
| Date | dbo.date | date_key, year |
| Product | dbo.product | product_key, category_name |
| Supplier / Seller | dbo.seller | seller_key, name |
| State | dbo.state | state_key, state_name |

The submitted design also includes unit price and freight as intended sales measures, with date, product and customer descriptors. The package contains derived expressions for quantity, unit price, freight, line total, state and purchase date; its physical output mappings are the authoritative implementation detail. The fixture only defines the fields required by the three analytical queries and does not pretend to be the original warehouse DDL.
