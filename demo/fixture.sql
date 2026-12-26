-- Synthetic demonstration only: no original warehouse data.
CREATE TABLE dbo.customer (customer_key INTEGER PRIMARY KEY, age INTEGER);
CREATE TABLE dbo.state (state_key INTEGER PRIMARY KEY, state_name TEXT);
CREATE TABLE dbo.product (product_key INTEGER PRIMARY KEY, category_name TEXT);
CREATE TABLE dbo.seller (seller_key INTEGER PRIMARY KEY, name TEXT);
CREATE TABLE dbo.date (date_key INTEGER PRIMARY KEY, year INTEGER);
CREATE TABLE dbo.sale (sale_key INTEGER PRIMARY KEY, customer_key INTEGER, state_key INTEGER, product_key INTEGER, seller_key INTEGER, date_key INTEGER, revenue REAL, quantity_sold INTEGER);
INSERT INTO dbo.customer VALUES (1,25),(2,45),(3,65);
INSERT INTO dbo.state VALUES (1,'New South Wales'),(2,'Queensland');
INSERT INTO dbo.product VALUES (1,'Books'),(2,'Garden'),(3,'Games');
INSERT INTO dbo.seller VALUES (1,'Demo Supplier A'),(2,'Demo Supplier B');
INSERT INTO dbo.date VALUES (1,2024),(2,2025);
INSERT INTO dbo.sale VALUES
(1,1,1,1,1,1,100,10),(2,2,1,2,2,1,250,5),
(3,2,1,2,1,1,100,4),(4,3,2,3,2,1,320,8),
(5,1,2,1,1,2,150,6),(6,1,1,3,2,2,300,12),
(7,2,1,1,1,2,100,3);
