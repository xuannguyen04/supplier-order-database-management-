SET search_path TO DBF;

/* Populate all tables */
----Inserting Values into Supplier----
INSERT INTO Supplier (Supplier_id, Supplier_Name, Supplier_Contact, Supplier_Address, Rating)
VALUES 
(1, 'ABC Supplies', '123-456-7890', '123 Main St, Cityville', 5),
(2, 'Global Tech', '987-654-3210', '456 Elm St, Metropolis', 4),
(3, 'FastDelivery Co', '555-333-2222', '789 Pine St, Gotham', 3),
(4, 'Reliable Goods', '321-555-6789', '123 Oak Ave, Smalltown', 4),
(5, 'Quick Supplies', '222-444-6666', '654 Birch Ln, Springfield', 3),
(6, 'Prime Electronics', '111-222-3333', '789 Maple St, Rivertown', 5),
(7, 'Furniture World', '888-999-7777', '101 Cedar Rd, Woodville', 4),
(8, 'Tech Source', '666-777-8888', '222 Pine Ave, Capital City', 5),
(9, 'Eco Products', '555-888-4444', '444 Willow St, Greendale', 4),
(10, 'Metro Suppliers', '333-666-9999', '888 Elm Blvd, Urbanville', 3),
(11, 'Delta Wholesale', '999-333-1111', '123 Cherry St, Seaside', 4),
(12, 'Home Essentials', '777-555-3333', '555 Aspen Way, Hilltown', 5),
(13, 'Industrial Tools', '444-333-2222', '987 Poplar Ln, Industrial Park', 3),
(14, 'Quality Goods', '222-111-0000', '111 Spruce Dr, Midtown', 4),
(15, 'Best Supplies', '888-444-7777', '999 Fir Ave, Downtown', 5);

----Inserting Values into Product----
INSERT INTO Product (Product_id, Product_Name, Price, Category, Stock_Level, Supplier_id_fk)
VALUES 
(101, 'Laptop', 1200.00, 'Electronics', 50, 1),
(102, 'Smartphone', 800.00, 'Electronics', 100, 1),
(103, 'Office Chair', 150.00, 'Furniture', 75, 2),
(104, 'Desk Lamp', 45.00, 'Furniture', 200, 3),
(105, 'Tablet', 600.00, 'Electronics', 60, 6),
(106, 'Gaming Monitor', 300.00, 'Electronics', 40, 8),
(107, 'Bookshelf', 90.00, 'Furniture', 150, 7),
(108, 'Standing Desk', 500.00, 'Furniture', 30, 7),
(109, 'Headphones', 120.00, 'Accessories', 80, 1),
(110, 'Printer', 200.00, 'Electronics', 25, 6),
(111, 'Wireless Mouse', 30.00, 'Accessories', 300, 9),
(112, 'Keyboard', 70.00, 'Accessories', 200, 9),
(113, 'Recliner Sofa', 700.00, 'Furniture', 20, 2),
(114, 'Microwave', 150.00, 'Appliances', 50, 10),
(115, 'Air Purifier', 180.00, 'Appliances', 70, 10);

INSERT INTO Product (Product_id, Product_Name, Price, Category, Stock_Level, Supplier_id_fk)
VALUES (120, 'Apple', 0.99, 'Food', 100, 1),
(121, 'Banana', 1.19, 'Food', 150, 2),
(123, 'Chicken Breast', 5.49, 'Food', 200, 3),
(124, 'Lettuce', 1.99, 'Food', 120, 4),
(125, 'Tomato', 2.29, 'Food', 180, 5),
(126, 'Milk', 2.99, 'Food', 250, 6),
(127, 'Cheddar Cheese', 4.49, 'Food', 90, 7),
(128, 'Bread', 1.79, 'Food', 300, 8),
(129, 'Eggs', 3.19, 'Food', 160, 9),
(130, 'Carrot', 0.89, 'Food', 200, 10);

INSERT INTO Product (Product_id, Product_Name, Price, Category, Stock_Level, Supplier_id_fk)
VALUES (11, 'Lipstick', 12.99, 'Cosmetics', 50, 1),
(12, 'Foundation', 18.99, 'Cosmetics', 60, 2),
(13, 'Mascara', 9.99, 'Cosmetics', 70, 3),
(14, 'Blush', 14.49, 'Cosmetics', 80, 4),
(15, 'Eyeliner', 8.99, 'Cosmetics', 65, 5),
(16, 'Moisturizer', 22.99, 'Cosmetics', 40, 6),
(17, 'Shampoo', 6.49, 'Cosmetics', 150, 7),
(18, 'Conditioner', 7.99, 'Cosmetics', 140, 8),
(19, 'Face Cream', 20.99, 'Cosmetics', 50, 9),
(20, 'Nail Polish', 5.49, 'Cosmetics', 100, 10);

INSERT INTO Product (Product_id, Product_Name, Price, Category, Stock_Level, Supplier_id_fk)
VALUES (21, 'Notebook', 3.49, 'Office Supplies', 300, 1),
(22, 'Pen', 1.29, 'Office Supplies', 500, 2),
(23, 'Pencil', 0.89, 'Office Supplies', 600, 3),
(24, 'Stapler', 7.99, 'Office Supplies', 150, 4),
(25, 'Paper Clips', 2.49, 'Office Supplies', 400, 5),
(26, 'Scissors', 4.99, 'Office Supplies', 100, 6),
(27, 'Tape Dispenser', 5.49, 'Office Supplies', 90, 7),
(28, 'Printer Paper', 6.99, 'Office Supplies', 250, 8),
(29, 'Highlighter', 1.79, 'Office Supplies', 200, 9),
(30, 'Folder', 2.99, 'Office Supplies', 300, 10);

INSERT INTO Product (Product_id, Product_Name, Price, Category, Stock_Level, Supplier_id_fk)
VALUES (31, 'Coca-Cola', 1.99, 'Beverages', 200, 1),
(32, 'Pepsi', 1.89, 'Beverages', 180, 2),
(33, 'Orange Juice', 3.49, 'Beverages', 120, 3),
(34, 'Water', 0.99, 'Beverages', 300, 4),
(35, 'Coffee', 5.99, 'Beverages', 150, 5),
(36, 'Tea', 2.49, 'Beverages', 200, 6),
(37, 'Lemonade', 2.99, 'Beverages', 100, 7),
(38, 'Energy Drink', 3.79, 'Beverages', 90, 8),
(39, 'Iced Coffee', 3.49, 'Beverages', 110, 9),
(40, 'Milkshake', 4.99, 'Beverages', 70, 10);

----Inserting Values into Purchase_order_Details----
INSERT INTO Purchase_Order_Details (Purchase_Order_id, Product_id_fk, Quantity_Ordered, Unit_Cost, Purchased_Date, POD_Status, Supplier_id_fk)
VALUES 
(1001, 101, 10, 1150.00, '2024-11-20', 'Pending', 1),
(1002, 103, 5, 140.00, '2024-11-22', 'Shipped', 2),
(1003, 104, 20, 40.00, '2024-11-23', 'Delivered', 3),
(1004, 105, 8, 580.00, '2024-11-24', 'Pending', 6),
(1005, 106, 3, 290.00, '2024-11-25', 'Pending', 8),
(1006, 107, 15, 85.00, '2024-11-26', 'Pending', 7),
(1007, 108, 2, 480.00, '2024-11-27', 'Pending', 7),
(1008, 109, 25, 115.00, '2024-11-28', 'Shipped', 1),
(1009, 110, 10, 190.00, '2024-11-29', 'Delivered', 6),
(1010, 111, 50, 28.00, '2024-11-30', 'Pending', 9),
(1011, 112, 40, 65.00, '2024-12-01', 'Pending', 9),
(1012, 113, 5, 680.00, '2024-12-02', 'Pending', 2),
(1013, 114, 12, 145.00, '2024-12-03', 'Pending', 10),
(1014, 115, 15, 175.00, '2024-12-04', 'Pending', 10),
(1015, 101, 20, 1150.00, '2024-12-05', 'Pending', 1);

----Inserting Values into Shipper----
INSERT INTO Shipper (Shipper_id, Shipper_Name, Shipper_Status, Consignment_Date, Created_By, Purchase_Order_id_fk)
VALUES 
(1, 'FedEx', 'Active', '2024-11-21', 'John Doe', 1001),
(2, 'UPS', 'Active', '2024-11-22', 'Jane Smith', 1002),
(3, 'DHL', 'Active', '2024-11-23', 'Alice Johnson', 1003),
(4, 'BlueDart', 'Active', '2024-11-24', 'Mark Spencer', 1004),
(5, 'USPS', 'Active', '2024-11-25', 'Emily White', 1005),
(6, 'Amazon Logistics', 'Active', '2024-11-26', 'Chris Black', 1006),
(7, 'Royal Mail', 'Active', '2024-11-27', 'Sarah Lee', 1007),
(8, 'Aramex', 'Active', '2024-11-28', 'David King', 1008),
(9, 'FedEx', 'Active', '2024-11-29', 'John Doe', 1009),
(10, 'UPS', 'Active', '2024-11-30', 'Jane Smith', 1010),
(11, 'DHL', 'Active', '2024-12-01', 'Alice Johnson', 1011),
(12, 'BlueDart', 'Active', '2024-12-02', 'Mark Spencer', 1012),
(13, 'USPS', 'Active', '2024-12-03', 'Emily White', 1013),
(14, 'Amazon Logistics', 'Active', '2024-12-04', 'Chris Black', 1014),
(15, 'Royal Mail', 'Active', '2024-12-05', 'Sarah Lee', 1015);

----Inserting Values into Warehouse----
INSERT INTO Warehouse (Warehouse_id, Location, Capacity, Manager_Name, Warehouse_PhNo)
VALUES
(1, 'New York City', 5000, 'Alice Johnson', '555-123-4567'),
(2, 'Los Angeles', 4000, 'Bob Smith', '555-987-6543'),
(3, 'Chicago', 4500, 'Charlie Brown', '555-456-7890'),
(4, 'Houston', 3500, 'Diane Miller', '555-654-3210'),
(5, 'Phoenix', 3000, 'Edward Wilson', '555-321-9876'),
(6, 'San Diego', 2800, 'Fiona Green', '555-789-1234'),
(7, 'Dallas', 3700, 'George White', '555-333-4444'),
(8, 'San Jose', 3200, 'Hannah Black', '555-222-6666'),
(9, 'Austin', 2900, 'Ian Gray', '555-444-5555'),
(10, 'San Francisco', 3100, 'Jack Brown', '555-111-7777'),
(11, 'Seattle', 3300, 'Karen Davis', '555-999-8888'),
(12, 'Denver', 3400, 'Laura Scott', '555-888-9999'),
(13, 'Miami', 3600, 'Mark Harris', '555-777-1111'),
(14, 'Atlanta', 4100, 'Nancy Taylor', '555-666-2222'),
(15, 'Boston', 3000, 'Oliver King', '555-555-3333');

----Inserting Values into Inventory----
INSERT INTO Inventory (Inventory_id, Product_id_fk, Warehouse_id_fk, Quantity, Last_update, Aisle_No, Inventory_Status)
VALUES
(1, 101, 1, 30, '2024-11-20', 'A1', 'Available'),
(2, 102, 2, 50, '2024-11-21', 'B2', 'Available'),
(3, 103, 3, 100, '2024-11-22', 'C3', 'Available'),
(4, 104, 1, 20, '2024-11-23', 'A4', 'Low Stock'),
(5, 105, 2, 10, '2024-11-24', 'B5', 'Low Stock'),
(6, 106, 3, 40, '2024-11-25', 'C1', 'Available'),
(7, 107, 1, 15, '2024-11-26', 'A2', 'Low Stock'),
(8, 108, 2, 25, '2024-11-27', 'B6', 'Available'),
(9, 109, 3, 30, '2024-11-28', 'C4', 'Available'),
(10, 110, 1, 12, '2024-11-29', 'A3', 'Low Stock'),
(11, 111, 2, 60, '2024-11-30', 'B7', 'Available'),
(12, 112, 3, 18, '2024-12-01', 'C2', 'Low Stock'),
(13, 113, 1, 50, '2024-12-02', 'A5', 'Available'),
(14, 114, 2, 35, '2024-12-03', 'B8', 'Available'),
(15, 115, 3, 45, '2024-12-04', 'C5', 'Available');

COMMIT;

--Check the DBMS data dictionary to make sure that all objects and values have been created and inserted successfully
select * from Inventory;
select * from Product;
select * from Shipper;
select * from Supplier;
select * from Warehouse;
select * from Purchase_Order_Details;