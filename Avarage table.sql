SELECT * FROM INFORMATION_SCHEMA.TABLES

SELECT * FROM Production.Product

EXEC sp_help 'Production.Product'


---------- AGGREGATE FUNCTION
SELECT COUNT(*) AS TOTALORDERS
FROM Sales.SalesOrderHeader;

SELECT COUNT(TerritoryID) AS TerritoryID
FROM Sales.SalesOrderHeader;

SELECT distinct TerritoryID
FROM Sales.SalesOrderHeader;

SELECT distinct count(distinct TerritoryID) AS TerritoryID
FROM Sales.SalesOrderHeader;

SELECT SUM(TotalDue) AS TotalSales
FROM Sales.SalesOrderHeader;

SELECT AVG(TotalDue) AS AVRAGEORDERVALUE
FROM Sales.SalesOrderHeader;


SELECT * FROM Sales.SalesOrderDetail
SELECT * FROM Production.Product

SELECT NAME,SUM(UnitPrice) FROM Sales.SalesOrderDetail S
LEFT JOIN Production.Product P 
ON S.ProductID = P.ProductID
GROUP BY NAME
ORDER BY SUM(UnitPrice) DESC

SELECT NAME,SUM(UnitPrice) FROM Sales.SalesOrderDetail S
LEFT JOIN Production.Product P 
ON S.ProductID = P.ProductID
GROUP BY NAME
ORDER BY NAME ASC

SELECT NAME,SUM(UnitPrice) FROM Sales.SalesOrderDetail S
LEFT JOIN Production.Product P 
ON S.ProductID = P.ProductID
GROUP BY NAME
Having NAME = 'CABLE LOCK'
ORDER BY NAME ASC

