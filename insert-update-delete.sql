USE northwind;

-- 1
INSERT INTO suppliers(CompanyName, ContactName, ContactTitle, Address, City, PostalCode, Country, Phone)
VALUES("Roger's Chips", "Roger", "Sales Agent", "1232 Main St", "Brooklyn", "13245", "USA", "777-777-7777");

-- 2
INSERT INTO products(ProductName, SupplierID, CategoryID, QuantityPerUnit, UnitPrice, UnitsInStock)
VALUES("Potato Chips", 30, 2, "16 oz per bag", 1.00, 333);

-- 3
SELECT *, s.CompanyName from products p 
JOIN suppliers s
WHERE s.SupplierID = p.SupplierID;

-- 4 
SET SQL_SAFE_UPDATES = 0;
UPDATE products p
JOIN suppliers s
SET UnitPrice = UnitPrice * 1.15
WHERE s.CompanyName = "Roger's Chips";
SET SQL_SAFE_UPDATES = 1;

-- 5
SELECT p.ProductName, p.UnitPrice FROM products p
JOIN suppliers s
WHERE s.SupplierID = p.SupplierID;

-- 6
DELETE FROM products
WHERE SupplierID = 30;

-- 7
DELETE FROM suppliers
WHERE SupplierID = 30;

-- 8
SELECT * FROM products;

-- 9
SELECT * FROM suppliers;