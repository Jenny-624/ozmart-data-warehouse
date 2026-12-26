# Reproduction and review

## Original workflow
1. Restore only an authorized copy of the SQL Server warehouse/source databases to a disposable local environment.
2. Open your authorized private DTSX using compatible Visual Studio / SSIS tooling. Reconfigure both database connections and the flat-file path for the local environment.
3. Inspect metadata, source tables and destination mappings against the restored schema; load dimensions before facts.
4. Execute the three recovered analytical queries in SSMS and independently validate results if the original data are available.

## Portable demonstration
The Python runner creates a temporary SQLite database schema named dbo and executes the recovered query text without changing the ranking expressions. The fixture is invented, tiny and uses no actual client or coursework records. Unit tests validate expected rankings on this fixture only.

Native SSIS and SQL Server were not rerun during portfolio preparation. No data redistribution or third-party material licence is asserted. Do not publish the original private backup, reference data or screenshots containing row-level identities.
