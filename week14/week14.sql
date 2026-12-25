use company;
-- INSERT

-- Q1. Insert a new category called 'Electronics'.
INSERT INTO categories (CategoryName, Description)
VALUES ('Electronics', 'Elektronik ürünler');

SELECT * FROM categories;

-- Q2. Insert a new supplier named 'Tech Supplies' from Germany.
INSERT INTO suppliers (SupplierID,SupplierName, ContactName, Address, City, PostalCode, Country, Phone)
VALUES ('31','Tech Supplies', 'null', 'null', 'null', 'null', 'Germany', 'null');

SELECT * FROM suppliers where SupplierID =31;
-- Q3. Insert a new order for customer Alfreds Futterkiste handled by employee 1.
INSERT INTO orders (OrderID,CustomerID, EmployeeID, OrderDate, ShipperID)
VALUES (10445,
    (SELECT CustomerID FROM customers WHERE CustomerName = 'Alfreds Futterkiste'),
    1,
    CURDATE(),
    3
);

SELECT * FROM orders WHERE  OrderID= 10445;



-- UPDATE
-- Q4. Update the country of customer 'Around the Horn' to 'Sweden'.
UPDATE customers
SET Country = 'Sweden', City ='Stockholm'
WHERE CustomerName = 'Around the Horn' and  CustomerID = 4;

SELECT CustomerID,CustomerName,City,Country
FROM customers WHERE CustomerName = 'Around the Horn';

-- Q5. Increase the price of all products in the Dairy Products category by 100%.
UPDATE products
SET Price = Price * 2
WHERE CategoryID = (SELECT CategoryID FROM categories WHERE CategoryName = 'Dairy Products');

SELECT  ProductID,ProductName,Price
FROM products
WHERE CategoryID = (SELECT CategoryID FROM categories WHERE CategoryID = '4');
-- DELETE

-- Q6. Delete the category 'Electronics'.
SELECT SQL_SAFE_UPDATES =0;
DELETE FROM categories
WHERE CategoryName = 'Electronics';

SELECT * FROM categories;

-- Q7. Delete orders for CustomerID = 69.
SELECT CustomerID, CustomerName, City, Country
FROM customers
WHERE CustomerID = 69;

SELECT o.OrderID, o.OrderDate, COUNT(od.OrderDetailID) AS DetailRows
FROM orders o
JOIN orderdetails od ON od.OrderID = o.OrderID
WHERE o.CustomerID = 69
GROUP BY o.OrderID, o.OrderDate;

DELETE od
FROM orderdetails od
JOIN orders o ON od.OrderID = o.OrderID
WHERE o.CustomerID = 69;

DELETE FROM orders
WHERE CustomerID = 69;

SELECT * FROM orders WHERE CustomerID = 69;

