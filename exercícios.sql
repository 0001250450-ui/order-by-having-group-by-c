-- Bloco 1
-- 1
SELECT ProductName, (Price * 2) 
AS DobroPreco 
FROM Products
LIMIT 10;

-- 2
SELECT CONCAT('O produto ', ProductName, ' custa ', Price, ' euros') 
AS Info 
FROM Products
ORDER BY Price 
ASC LIMIT 5;
-- 3
SELECT OrderDetailID, (Quantity * 10) 
AS ValorTotal 
FROM OrderDetails 
LIMIT 15;

-- 4
SELECT CONCAT(FirstName, ' ', LastName, ' - Funcionário Senai') 
AS NomeCompleto 
FROM Employees 
LIMIT 3;

-- 5
SELECT ProductName, (Price * 0.85) 
AS PrecoComDesconto 
FROM Products 
ORDER BY Price 
DESC LIMIT 8;

-- 6
SELECT CONCAT(CustomerName, ' - ', City) 
AS ClienteCidade 
FROM Customers 
ORDER BY CustomerName 
ASC LIMIT 12;
-- 7
SELECT (100 - Quantity) 
AS DiferencaStock 
FROM OrderDetails 
LIMIT 20;

-- 8
SELECT CONCAT(CategoryName, ' - ', Description) 
AS CategoriaDesc 
FROM Categories 
LIMIT 5;

-- 9
SELECT SupplierName, (50 * Price) 
AS CustoTotal 
FROM Suppliers 
JOIN Products 
ON Suppliers.SupplierID = Products.SupplierID 
LIMIT 10;
-- 10
SELECT CONCAT(Address, ', ', City, ', ', PostalCode) 
AS 'Morada Completa' 
FROM Customers 
LIMIT 25;

-- Bloco 2
-- 11
SELECT City,
COUNT(*) 
AS TotalClientes 
FROM Customers 
GROUP BY City 
ORDER BY TotalClientes
DESC LIMIT 5;

-- 12
SELECT CategoryID, COUNT(*) 
AS TotalProdutos 
FROM Products 
GROUP BY CategoryID 
LIMIT 3;

-- 13
SELECT EmployeeID, COUNT(*) 
AS TotalEncomendas 
FROM Orders 
GROUP BY EmployeeID 
ORDER BY TotalEncomendas DESC 
LIMIT 5;

-- 14
SELECT Country, COUNT(*) 
AS TotalFornecedores 
FROM Suppliers 
GROUP BY Country 
LIMIT 10;

-- 15
SELECT OrderID, COUNT(ProductID) 
AS TiposProdutos 
FROM OrderDetails 
GROUP BY OrderID 
LIMIT 15;

-- 16
SELECT City, COUNT(*) 
AS TotalShippers 
FROM Shippers 
GROUP BY City 
LIMIT 2;

-- 17
SELECT SupplierID,
COUNT(*) 
AS TotalProdutos 
FROM Products 
GROUP BY SupplierID 
LIMIT 5;

-- 18
SELECT OrderDate, 
COUNT(*) 
AS TotalEncomendas 
FROM Orders 
GROUP BY OrderDate 
ORDER BY TotalEncomendas DESC 
LIMIT 10;

-- 19
SELECT PostalCode,
COUNT(*) 
AS TotalClientes 
FROM Customers
GROUP BY PostalCode 
LIMIT 8;

-- 20
SELECT COUNT(DISTINCT CategoryID) 
AS TotalCategorias 
FROM Categories;

-- Bloco 3
-- 21
SELECT Country, 
COUNT(*) 
FROM Customers 
GROUP BY Country 
HAVING COUNT(*) > 5;

-- 22
SELECT EmployeeID, 
COUNT(*) 
FROM Orders 
GROUP BY EmployeeID 
HAVING COUNT(*) > 10;

-- 23
SELECT CategoryID, COUNT(*) FROM Products GROUP BY CategoryID HAVING COUNT(*) > 12;

-- 24
SELECT City, 
COUNT(*) 
FROM Suppliers 
GROUP BY City 
HAVING COUNT(*) = 2;

-- 25
SELECT OrderID, 
COUNT(ProductID) 
FROM OrderDetails
GROUP BY OrderID 
HAVING COUNT(ProductID) > 3;

-- 26
SELECT City,
COUNT(*) 
FROM Customers 
GROUP BY City 
HAVING COUNT(*) > 3;

-- 27
SELECT SupplierID, 
COUNT(*) 
FROM Products 
GROUP BY SupplierID 
HAVING COUNT(*) < 5;

-- 28
SELECT CategoryID, 
COUNT(*) 
FROM Products 
GROUP BY CategoryID 
HAVING CategoryID IN (SELECT CategoryID 
FROM Products 
GROUP BY CategoryID 
HAVING COUNT(*) > 0);

-- 29
SELECT YEAR(BirthDate) 
AS AnoNascimento, 
COUNT(*) 
FROM Employees 
GROUP BY YEAR(BirthDate) 
HAVING COUNT(*) > 1;

-- 30
SELECT Country, 
COUNT(*) 
FROM Suppliers
GROUP BY Country 
HAVING COUNT(*) > 1;

-- Bloco 4

-- 31
SELECT *
INTO TopClientes_Senai
FROM Customers 
LIMIT 10;

-- 32
SELECT *
INTO ProdutosCaros 
FROM Products
WHERE Price > 50;

-- 33
SELECT * 
INTO BackupCategorias 
FROM Categories;

-- 34
SELECT LastName, FirstName 
INTO EquipaVendas 
FROM Employees;

-- 35
SELECT *
INTO EncomendasRecentes 
FROM Orders 
ORDER BY OrderDate 
DESC LIMIT 20;

-- 36
SELECT * 
INTO FornecedoresNacionais 
FROM Suppliers
WHERE City = 'London';
-- 37
SELECT ShipperName, Phone 
INTO ContactosTransporte 
FROM Shippers;

-- 38
SELECT * 
INTO DetalhesGrandes 
FROM OrderDetails
WHERE Quantity > 50;

-- 39
SELECT CustomerName, ContactName
INTO MailingList 
FROM Customers;

-- 40
SELECT * 
INTO ProdutosInativos 
FROM Products 
WHERE Price = 0 
OR Price IS NULL;

-- Bloco 5
-- 41
SELECT CONCAT('Categoria Nº ', CategoryID) 
AS Categoria, COUNT(*) 
AS Total 
FROM Products 
GROUP BY CategoryID
HAVING COUNT(*) > 5 
LIMIT 3;

-- 42
SELECT OrderID, SUM(Quantity) 
AS TotalItens 
INTO ResumoEncomendas 
FROM OrderDetails 
GROUP BY OrderID;

-- 43
SELECT CONCAT(FirstName, ' ', LastName) 
AS NomeCompleto 
INTO VeteranosSenai 
FROM Employees 
ORDER BY BirthDate 
ASC LIMIT 5;

-- 44
SELECT City, 
COUNT(*) 
AS TotalClientes 
INTO CidadesEstrategicas 
FROM Customers 
GROUP BY City 
HAVING COUNT(*) > 2 
LIMIT 5;

-- 45
SELECT CONCAT('Produto: ', ProductName, ' IVA: ', Price * 0.23) 
AS Info 
FROM Products
LIMIT 15;

-- 46
SELECT ProductID, AVG(Quantity) 
AS MediaQuantidade 
FROM OrderDetails 
GROUP BY ProductID
HAVING AVG(Quantity) > 20;

-- 47
SELECT CONCAT(SupplierName, ' - ', ContactName) 
AS Contato 
INTO ContactosFornecedores 
FROM Suppliers 
LIMIT 10;

-- 48
SELECT EmployeeID, 
COUNT(*) 
AS Total 
FROM Orders 
GROUP BY EmployeeID
HAVING (COUNT(*) * 2) > 50;

-- 49
SELECT ShipperID, 
COUNT(*) 
AS TotalEncomendas
INTO ResumoTransportes
FROM Orders 
GROUP BY ShipperID
ORDER BY TotalEncomendas 
DESC LIMIT 2;

-- 50
SELECT CONCAT(E.FirstName, ' ', E.LastName) 
AS Funcionario,
COUNT(O.OrderID) 
AS TotalEncomendas 
INTO RelatorioFinal 
FROM Employees E 
JOIN Orders O 
ON E.EmployeeID = O.EmployeeID 
GROUP BY E.EmployeeID, E.FirstName,;
