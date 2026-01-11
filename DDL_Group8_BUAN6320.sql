/*
Project - DDL
*/

CREATE SCHEMA DBF;

SET search_path TO DBF;

/* Create tables based on entities */
CREATE TABLE Supplier (
    Supplier_id INT PRIMARY KEY,
    Supplier_Name VARCHAR(100) NOT NULL,
    Supplier_Contact VARCHAR(50),
    Supplier_Address VARCHAR(200),
    Rating INT
);

CREATE TABLE Product (
    Product_id INT PRIMARY KEY,
    Product_Name VARCHAR(100) NOT NULL,
    Price DECIMAL(10, 2),
    Category VARCHAR(50),
    Stock_Level INT,
    Supplier_id_fk INT,
    CONSTRAINT fk_supplier FOREIGN KEY (Supplier_id_fk) REFERENCES Supplier(Supplier_id)
        ON DELETE CASCADE ON UPDATE CASCADE
);
CREATE TABLE Product1 (
    Product_id INT PRIMARY KEY,
    Product_Name VARCHAR(100) NOT NULL,
    Price DECIMAL(10, 2),
    Category VARCHAR(50),
    Stock_Level INT,
    Supplier_id_fk INT,
    CONSTRAINT fk_supplier FOREIGN KEY (Supplier_id_fk) REFERENCES Supplier(Supplier_id)
        ON DELETE CASCADE ON UPDATE CASCADE
);
Drop table Product1;
CREATE TABLE Purchase_Order_Details (
    Purchase_Order_id INT PRIMARY KEY,
    Product_id_fk INT,
    Quantity_Ordered INT,
    Unit_Cost DECIMAL(10, 2),
    Purchased_Date DATE NOT NULL,
    POD_Status VARCHAR(50),
    Supplier_id_fk INT,
    CONSTRAINT fk_product FOREIGN KEY (Product_id_fk) REFERENCES Product(Product_id)
        ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_supplier FOREIGN KEY (Supplier_id_fk) REFERENCES Supplier(Supplier_id)
        ON DELETE CASCADE ON UPDATE CASCADE
);

CREATE TABLE Shipper (
    Shipper_id INT PRIMARY KEY,
    Shipper_Name VARCHAR(100) NOT NULL,
    Shipper_Status VARCHAR(50),
    Consignment_Date DATE NOT NULL,
    Created_By VARCHAR(50) NOT NULL,
    Purchase_Order_id_fk INT,
    CONSTRAINT fk_purchase_order FOREIGN KEY (Purchase_Order_id_fk) REFERENCES Purchase_Order_Details(Purchase_Order_id)
        ON DELETE CASCADE ON UPDATE CASCADE
);

CREATE TABLE Warehouse (
    Warehouse_id INT PRIMARY KEY,
    Location VARCHAR(100),
    Capacity INT,
    Manager_Name VARCHAR(100),
    Warehouse_PhNo VARCHAR(15)
);

CREATE TABLE Inventory (
    Inventory_id INT PRIMARY KEY,
    Product_id_fk INT,
    Warehouse_id_fk INT,
    Quantity INT,
    Last_update DATE,
    Aisle_No VARCHAR(50),
    Inventory_Status VARCHAR(50),
    CONSTRAINT fk_product FOREIGN KEY (Product_id_fk) REFERENCES Product(Product_id)
        ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_warehouse FOREIGN KEY (Warehouse_id_fk) REFERENCES Warehouse(Warehouse_id)
        ON DELETE CASCADE ON UPDATE CASCADE
);

/* Create indices for primary keys */
---- Index on Supplier_id (Primary Key)
CREATE UNIQUE INDEX idx_supplier_id ON Supplier(Supplier_id);

---- Index on Product_id (Primary Key)
CREATE UNIQUE INDEX idx_product_id ON Product(Product_id);

---- Index on Inventory_id (Primary Key)
CREATE UNIQUE INDEX idx_inventory_id ON Inventory(Inventory_id);

---- Index on Warehouse_id (Primary Key)
CREATE UNIQUE INDEX idx_warehouse_id ON Warehouse(Warehouse_id);

---- Index on Purchase_Order (Primary Key)
CREATE UNIQUE INDEX idx_purchase_order_id ON Purchase_Order_Details(Purchase_Order_id);

---- Index on Shipper_id (Primary Key)
CREATE UNIQUE INDEX idx_shipper_id ON Shipper(Shipper_id);


/* Create Views */
-- Business purpose: The Supplier_Products_View view will be used primarily for rapidly fetching information about suppliers information and the products they are supplying. 
CREATE VIEW Supplier_Products_View AS
SELECT
    s.Supplier_id,
    s.Supplier_Name,
    s.Supplier_Contact,
    s.Rating,
    p.Product_id,
    p.Product_Name,
    p.Price
FROM
    Supplier s
JOIN
    Product p
ON
    s.Supplier_id = p.Supplier_id_fk;

SELECT * FROM Supplier_Products_View;

-- Business purpose: The Purchase_Order_Details_View view will be used for fetching information about purchase orders and the suppliers who are reponsible for supplying the corresponding products. 
SELECT
    po.Purchase_Order_id,
    po.Purchased_Date,
    po.Quantity_Ordered,
    po.Unit_Cost,
    po.POD_Status,
    p.Product_Name,
    s.Supplier_Name
FROM
    Purchase_Order_Details po
JOIN
    Product p
ON
    po.Product_id_fk = p.Product_id
JOIN
    Supplier s
ON
    po.Supplier_id_fk = s.Supplier_id;

SELECT * FROM Purchase_Order_Details_View;

-- Business purpose: The Inventory_Summary_View view will be used to populate a list of products' stock status and their location in warehouses. 
CREATE VIEW Inventory_Summary_View AS
SELECT
    i.Inventory_id,
    p.Product_Name,
    i.Quantity,
    w.Location AS Warehouse_Location,
    i.Last_Update,
    i.Inventory_Status
FROM
    Inventory i
JOIN
    Product p
ON
    i.Product_id_fk = p.Product_id
JOIN
    Warehouse w
ON
    i.Warehouse_id_fk = w.Warehouse_id;

SELECT * FROM Inventory_Summary_View;

-- Business purpose: The Shipper_Order_View view will be used to populate a list of shippers and the purchase orders they are in charge of delivering. 
CREATE VIEW Shipper_Order_View AS
SELECT
    sh.Shipper_id,
    sh.Shipper_Name,
    sh.Consignment_Date,
    po.Purchase_Order_id,
    po.Purchased_Date,
    po.Quantity_Ordered
FROM
    Shipper sh
JOIN
    Purchase_Order_Details po
ON
    sh.Purchase_order_id_fk = po.Purchase_Order_id;

SELECT * FROM Shipper_Order_View;

-- Business purpose: The High_Rated_Suppliers_View view will be used to populate a list of suppliers who are highly rated (Rating > 4). 
CREATE VIEW High_Rated_Suppliers_View AS
SELECT
    Supplier_id,
    Supplier_Name,
    Supplier_Contact,
    Supplier_Address,
    Rating
FROM
    Supplier
WHERE
    Rating > 4;

SELECT * FROM High_Rated_Suppliers_View;

/* Create Sequences */
CREATE SEQUENCE Supplier_seq
START WITH 1
INCREMENT BY 1;

CREATE SEQUENCE Product_seq
START WITH 1
INCREMENT BY 1;

CREATE SEQUENCE Purchase_Order_seq
START WITH 1
INCREMENT BY 1;

CREATE SEQUENCE Shipper_seq
START WITH 1
INCREMENT BY 1;

CREATE SEQUENCE Inventory_seq
START WITH 1
INCREMENT BY 1;

CREATE SEQUENCE Warehouse_seq
START WITH 1
INCREMENT BY 1;

/* Create Triggers */
-- Business purpose: The Supplier_trigger_function trigger automatically assigns a sequential level ID to a newly-inserted row in the Supplier table.
CREATE OR REPLACE FUNCTION Supplier_trigger_function()
RETURNS TRIGGER AS $$
BEGIN
  NEW.Supplier_id := NEXTVAL('Supplier_seq');
  RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER Supplier_trigger
BEFORE INSERT ON Supplier
FOR EACH ROW
EXECUTE FUNCTION Supplier_trigger_function();

-- Business purpose: The Product_trigger_function trigger automatically assigns a sequential level ID to a newly-inserted row in the Product table.
CREATE OR REPLACE FUNCTION Product_trigger_function()
RETURNS TRIGGER AS $$
BEGIN
  NEW.Product_id := NEXTVAL('Product_seq');
  RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER Product_trigger
BEFORE INSERT ON Product
FOR EACH ROW
EXECUTE FUNCTION Product_trigger_function();

-- Business purpose: The Purchase_Order_trigger_function trigger automatically assigns a sequential level ID to a newly-inserted row in the Purchase_Order_Details table as well as setting the purchase date to the current system date.
CREATE OR REPLACE FUNCTION Purchase_Order_trigger_function()
RETURNS TRIGGER AS $$
BEGIN
    IF TG_OP = 'INSERT' THEN
        IF NEW.Purchase_Order_id IS NULL THEN
            NEW.Purchase_Order_id := nextval('Purchase_Order_seq');
        END IF;
        IF NEW.Purchased_Date IS NULL THEN
            NEW.Purchased_Date  := CURRENT_TIMESTAMP;
        END IF;
    END IF;
	RETURN NEW;
END;
$$ LANGUAGE plpgsql;


CREATE TRIGGER Purchase_Order_trigger
BEFORE INSERT ON Purchase_Order_Details
FOR EACH ROW
EXECUTE FUNCTION Purchase_Order_trigger_function();

-- Business purpose: The Shipper_trigger_function trigger automatically assigns a sequential level ID to a newly-inserted row in the Shipper table as well as setting the consignment date to the current system date, as well as assigning the approriate values to the created_by. 
CREATE OR REPLACE FUNCTION Shipper_trigger_function()
RETURNS TRIGGER AS $$
BEGIN
    IF TG_OP = 'INSERT' THEN
        IF NEW.Shipper_id IS NULL THEN
           NEW.Shipper_id := nextval('Shipper_seq');
        END IF;
        IF NEW.Consignment_Date  IS NULL THEN
            NEW.Purchased_Date  := CURRENT_TIMESTAMP;
        END IF;
		IF NEW.Created_By   IS NULL THEN
            NEW.Created_By   := COALESCE(NEW.Created_By, Shipper_Name );
        END IF;
    END IF;
	RETURN NEW;
END;
$$ LANGUAGE plpgsql;


CREATE TRIGGER Shipper_trigger
BEFORE INSERT ON Shipper
FOR EACH ROW
EXECUTE FUNCTION Shipper_trigger_function();

-- Business purpose: The Inventory_trigger_function trigger automatically assigns a sequential level ID to a newly-inserted row in the Inventory table.
CREATE OR REPLACE FUNCTION Inventory_trigger_function()
RETURNS TRIGGER AS $$
BEGIN
  NEW.Inventory_id := NEXTVAL('Inventory_seq');
  RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER Inventory_trigger
BEFORE INSERT ON Inventory
FOR EACH ROW
EXECUTE FUNCTION Inventory_trigger_function();

-- Business purpose: The Warehouse_trigger_function trigger automatically assigns a sequential level ID to a newly-inserted row in the Warehouse table.
CREATE OR REPLACE FUNCTION Warehouse_trigger_function()
RETURNS TRIGGER AS $$
BEGIN
  NEW.Warehouse_id := NEXTVAL('Warehouse_seq');
  RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER Warehouse_trigger
BEFORE INSERT ON Warehouse
FOR EACH ROW
EXECUTE FUNCTION Warehouse_trigger_function();



