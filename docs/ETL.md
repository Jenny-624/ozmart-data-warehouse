# ETL architecture
| Pipeline | Original operations |
|---|---|
| Customer | OLE DB source, education and age group lookups |
| Date | Date derived fields and sort |
| Product | Category and subcategory lookups |
| Supplier | Seller location lookup |
| State | CSV input, destination |
| Sales | Transaction source, derived fields and dimensional keys |

Six data flows are shown in the extracted SSIS graph. The original SSIS XML is kept private due to environment metadata. Public extracts contain component names, links, lookup SQL and derived expressions only. Conceptual Supplier and Date labels differ from physical SQL tables seller and date; compare to restored schema rather than silently changing query names. Recovered analytical queries are original report extracts, not newly fabricated queries; no native tool was run here.
