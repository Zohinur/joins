#question 1
SELECT products.ProductID, products.ProductName, products.UnitPrice, categories.CategoryName
FROM products INNER JOIN
    categories ON products.CategoryID = categories.CategoryID
ORDER BY categories.CategoryName, products.ProductName;

#question 2
SELECT products.ProductID, products.ProductName, products.UnitPrice, suppliers.ContactName
from products INNER JOIN
    suppliers ON products.SupplierID = suppliers.SupplierID
WHERE products.ProductName IN (SELECT ProductName
                   FROM products
                   WHERE UnitPrice > 75)
ORDER BY products.ProductName;

#question 3
SELECT products.ProductID, products.ProductName, products.UnitPrice, suppliers.ContactName
from products INNER JOIN
     suppliers ON products.SupplierID = suppliers.SupplierID
ORDER BY products.ProductName;

#question 4

SELECT p.ProductName, categories.CategoryName
FROM products p INNER JOIN
    categories ON p.CategoryID = categories.CategoryID
WHERE UnitPrice = (SELECT MAX(UnitPrice)
                   FROM products);

#question 5
SELECT OrderID, ShipName, ShipAddress, ShipName
FROM orders
WHERE ShipCountry = 'Germany';

#question 6
SELECT orders.OrderID, orders.OrderDate, orders.ShipName, orders.ShipAddress, p.ProductName
FROM orders
     INNER JOIN `order details` on orders.OrderID = `order details`.OrderID
     INNER JOIN products p on `order details`.ProductID = p.ProductID
WHERE p.ProductName = 'Sasquatch Ale';



