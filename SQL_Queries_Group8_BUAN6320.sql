SET search_path TO DBF;

/* 14 SQL Queries */
----Query 1: Select all columns and all rows from Product table
select * from Product;

----Query 2: Select five columns and all rows from Product table
SELECT Product_id, Product_Name, Price, Category, Stock_Level
FROM Product;

----Query 3: Select all columns from all rows from Product table as one view called Product_View
CREATE VIEW Product_View AS
SELECT *
FROM Product;

SELECT *
FROM Product_View;

----Query 4: Using a join on 2 tables (Product and Supplier), select all columns and all rows from the Product and Supplier tables without the use of a Cartesian product
SELECT *
FROM Product
JOIN Supplier
ON Product.Supplier_id_fk = Supplier.Supplier_id;

----Query 5: Select and order data by stock level retrieved from Product table
SELECT * 
FROM Product
ORDER BY Stock_Level DESC;

----Query 6: Using a join on 3 tables, select 5 columns from the 3 tables (Product, Supplier, Inventory). Use syntax that would limit the output to 3 rows
SELECT 
    Product.Product_Name, 
    Product.Price, 
    Supplier.Supplier_Name, 
    Warehouse.Location, 
    Inventory.Quantity
FROM Product
JOIN Supplier 
    ON Product.Supplier_id_fk = Supplier.Supplier_id
JOIN Inventory 
    ON Product.Product_id = Inventory.Product_id_fk
JOIN Warehouse
    ON Inventory.Warehouse_id_fk = Warehouse.Warehouse_id
LIMIT 3;

----Query 7: Select distinct rows using joins on 3 tables(Supplier, Product, Shipper) to know which suppliers are supplying which active products and their related shippers' names 
SELECT DISTINCT
    s.Supplier_Name,
    p.Product_Name,
    shp.Shipper_Name
FROM
    Supplier s
JOIN
    Product p ON s.Supplier_id = p.Supplier_id_fk
JOIN
    Purchase_Order_Details pod ON p.Product_id = pod.Product_id_fk
JOIN
    Shipper shp ON pod.Purchase_Order_id = shp.Purchase_Order_id_fk
WHERE
    shp.Shipper_Status = 'Active';

----Query 8: Use GROUP BY and HAVING in a select statement to calculate the total revenue of each Purchase Order and select only those with revenue greater than $1000
SELECT
    p.Product_Name,
    SUM(pod.Quantity_Ordered * pod.Unit_Cost) AS Total_Revenue 
FROM
    Product p
JOIN
    Purchase_Order_Details pod ON p.Product_id = pod.Product_id_fk
GROUP BY
    p.Product_Name
HAVING
    SUM(pod.Quantity_Ordered * pod.Unit_Cost) > 1000;


----Query 9: Use IN clause to select data from Product table in only electronics and furniture categories
    Product_id,
    Product_Name,
    Category
FROM
    Product
WHERE
    Category IN ('Electronics', 'Furniture');

----Query 10: Select length of one column from Product table (use LENGTH function)
SELECT Product_Name, 
LENGTH(Product_Name) AS Name_Length
FROM Product;

----Query 11:-Delete one record from Supplier table. Use select statements to demonstrate the table contents before and after the DELETE statement. Make sure you use ROLLBACK afterwards so that the data will not be physically removed. 
BEGIN;
SELECT * FROM Supplier;
 
-- Delete a specific record from the Supplier table
DELETE FROM Supplier
WHERE Supplier_id = 2;
 
-- Display the table contents after the delete

SELECT * FROM Supplier;  
 
-- Rollback the delete operation to ensure the data is not physically removed
ROLLBACK;
 
-- Display the table contents after rollback
SELECT * FROM Supplier;

----Query 12: Update one record from one table. Use select statements to demonstrate the table contents before and after the UPDATE statement. Make sure you use ROLLBACK afterwards so that the data will not be physically removed.

-- Display the table contents before the update
BEGIN;
SELECT * FROM Inventory;
 
-- Update the quantity and status of a specific product in the Inventory table
UPDATE Inventory
SET Quantity =20 ,Inventory_Status='Available'
WHERE Inventory_id = 4;
 
-- Display the table contents after the update
SELECT * FROM Inventory
ORDER BY Inventory_id;
 
-- Rollback the update operation to ensure the data is not physically changed
ROLLBACK;
 
-- Display the table contents after rollback
SELECT * FROM Inventory
ORDER BY Inventory_id;

----Query 13: Find the Total Quantity of Products in Stock Across Warehouses for each Supplier
SELECT 
    Supplier.Supplier_Name, 
    SUM(Inventory.Quantity) AS Total_Stock
FROM Product
JOIN Supplier 
    ON Product.Supplier_id_fk = Supplier.Supplier_id
JOIN Inventory 
    ON Product.Product_id = Inventory.Product_id_fk
GROUP BY Supplier.Supplier_Name
HAVING SUM(Inventory.Quantity) > 50
ORDER BY Total_Stock DESC;

----Query 14: List Products with Prices Above the Average Price of All Products in Their Category
SELECT 
    Product.Product_Name, 
    Product.Price, 
    Product.Category
FROM Product
WHERE Product.Price > (
    SELECT AVG(Price)
    FROM Product AS AvgProduct
    WHERE AvgProduct.Category = Product.Category
)
ORDER BY Product.Category, Product.Price DESC;
