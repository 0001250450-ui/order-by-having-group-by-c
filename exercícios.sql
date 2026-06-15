-- Bloco 1: Aquecimento e Exploração
-- Exercício 1
SELECT ProductName, (Price * 2) AS DobroPreco 
FROM Products 
LIMIT 10;

-- Exercício 2
SELECT CONCAT('O produto ', ProductName, ' custa ', Price, ' euros') AS Info 
FROM Products 
ORDER BY Price ASC 
LIMIT 5;

-- Exercício 3
SELECT OrderDetailID, (Quantity * 10) AS ValorTotal 
FROM OrderDetails 
LIMIT 15;

-- Exercício 4
SELECT CONCAT(FirstName, ' ', LastName, ' - Funcionário Senai') AS NomeCompleto 
FROM Employees 
LIMIT 3;

-- Exercício 5
SELECT ProductName, (Price * 0.85) AS PrecoComDesconto 
FROM Products 
ORDER BY Price DESC 
LIMIT 8;

-- Exercício 6
SELECT CONCAT(CustomerName, ' - ', City) AS ClienteCidade 
FROM Customers 
ORDER BY CustomerName ASC 
LIMIT 12;

-- Exercício 7
SELECT (100 - Quantity) AS DiferencaStock 
FROM OrderDetails 
LIMIT 20;

-- Exercício 8
SELECT CONCAT(CategoryName, ' - ', Description) AS CategoriaDesc 
FROM Categories 
LIMIT 5;

-- Exercício 9
SELECT SupplierName, (50 * Price) AS CustoTotal 
FROM Suppliers 
JOIN Products ON Suppliers.SupplierID = Products.SupplierID 
LIMIT 10;

-- Exercício 10
SELECT CONCAT(Address, ', ', City, ', ', PostalCode) AS 'Morada Completa' 
FROM Customers 
LIMIT 25;

-- Bloco 2: Agrupamentos e Contagens
-- Exercício 11
SELECT City, COUNT(*) AS TotalClientes 
FROM Customers 
GROUP BY City 
ORDER BY TotalClientes DESC 
LIMIT 5;

-- Exercício 12
SELECT CategoryID, COUNT(*) AS TotalProdutos 
FROM Products 
GROUP BY CategoryID 
LIMIT 3;

-- Exercício 13
SELECT EmployeeID, COUNT(*) AS TotalEncomendas 
FROM Orders 
GROUP BY EmployeeID 
ORDER BY TotalEncomendas DESC 
LIMIT 5;

-- Exercício 14
SELECT Country, COUNT(*) AS TotalFornecedores 
FROM Suppliers 
GROUP BY Country 
LIMIT 10;

-- Exercício 15
SELECT OrderID, COUNT(ProductID) AS TiposProdutos 
FROM OrderDetails 
GROUP BY OrderID 
LIMIT 15;

-- Exercício 16
SELECT City, COUNT(*) AS TotalShippers 
FROM Shippers 
GROUP BY City 
LIMIT 2;

-- Exercício 17
SELECT SupplierID, COUNT(*) AS TotalProdutos 
FROM Products 
GROUP BY SupplierID 
LIMIT 5;

-- Exercício 18
SELECT OrderDate, COUNT(*) AS TotalEncomendas 
FROM Orders 
GROUP BY OrderDate 
ORDER BY TotalEncomendas DESC 
LIMIT 10;

-- Exercício 19
SELECT PostalCode, COUNT(*) AS TotalClientes 
FROM Customers 
GROUP BY PostalCode 
LIMIT 8;

-- Exercício 20
SELECT COUNT(DISTINCT CategoryID) AS TotalCategorias 
FROM Categories;

-- Bloco 3: O Poder do Filtro (HAVING)
-- Exercício 21
SELECT Country, COUNT(*) 
FROM Customers 
GROUP BY Country 
HAVING COUNT(*) > 5;

-- Exercício 22
SELECT EmployeeID, COUNT(*) 
FROM Orders 
GROUP BY EmployeeID 
HAVING COUNT(*) > 10;

-- Exercício 23
SELECT CategoryID, COUNT(*) 
FROM Products 
GROUP BY CategoryID 
HAVING COUNT(*) > 12;

-- Exercício 24
SELECT City, COUNT(*) 
FROM Suppliers 
GROUP BY City 
HAVING COUNT(*) = 2;

-- Exercício 25
SELECT OrderID, COUNT(ProductID) 
FROM OrderDetails 
GROUP BY OrderID 
HAVING COUNT(ProductID) > 3;

-- Exercício 26
SELECT City, COUNT(*) 
FROM Customers 
GROUP BY City 
HAVING COUNT(*) > 3;

-- Exercício 27
SELECT SupplierID, COUNT(*) 
FROM Products 
GROUP BY SupplierID 
HAVING COUNT(*) < 5;

-- Exercício 28
SELECT CategoryID, COUNT(*) 
FROM Products 
GROUP BY CategoryID 
HAVING COUNT(*) IN (SELECT COUNT(*) FROM Products GROUP BY CategoryID HAVING COUNT(*) > 0);

-- Exercício 29
SELECT YEAR(BirthDate) AS AnoNascimento, COUNT(*) 
FROM Employees 
GROUP BY YEAR(BirthDate) 
HAVING COUNT(*) > 1;

-- Exercício 30
SELECT Country, COUNT(*) 
FROM Suppliers 
GROUP BY Country 
HAVING COUNT(*) > 1;

-- Bloco 4: Criação de Tabelas (SELECT INTO)
-- Exercício 31
SELECT * INTO TopClientes_Senai FROM Customers LIMIT 10;

-- Exercício 32
SELECT * INTO ProdutosCaros FROM Products WHERE Price > 50;

-- Exercício 33
SELECT * INTO BackupCategorias FROM Categories;

-- Exercício 34
SELECT LastName, FirstName INTO EquipaVendas FROM Employees;

-- Exercício 35
SELECT * INTO EncomendasRecentes FROM Orders ORDER BY OrderDate DESC LIMIT 20;

-- Exercício 36
SELECT * INTO FornecedoresNacionais FROM Suppliers WHERE City = 'Lisboa';

-- Exercício 37
SELECT ShipperName, Phone INTO ContactosTransporte FROM Shippers;

-- Exercício 38
SELECT * INTO DetalhesGrandes FROM OrderDetails WHERE Quantity > 50;

-- Exercício 39
SELECT CustomerName, ContactName INTO MailingList FROM Customers;

-- Exercício 40
SELECT * INTO ProdutosInativos FROM Products WHERE Price = 0 OR Price IS NULL;

-- Bloco 5: O Desafio Final
-- Exercício 41
SELECT CONCAT('Categoria Nº ', CategoryID) AS Categoria, COUNT(*) AS Total 
FROM Products 
GROUP BY CategoryID 
HAVING COUNT(*) > 5 
LIMIT 3;

-- Exercício 42
SELECT OrderID, SUM(Quantity) AS TotalItens INTO ResumoEncomendas 
FROM OrderDetails 
GROUP BY OrderID;

-- Exercício 43
SELECT CONCAT(FirstName, ' ', LastName) AS NomeCompleto INTO VeteranosSenai 
FROM Employees 
ORDER BY BirthDate ASC 
LIMIT 5;

-- Exercício 44
SELECT City, COUNT(*) AS TotalClientes INTO CidadesEstrategicas 
FROM Customers 
GROUP BY City 
HAVING COUNT(*) > 2 
LIMIT 5;

-- Exercício 45
SELECT CONCAT('Produto: ', ProductName, ' IVA: ', Price * 0.23) AS Info 
FROM Products 
LIMIT 15;

-- Exercício 46
SELECT ProductID, AVG(Quantity) AS MediaQuantidade 
FROM OrderDetails 
GROUP BY ProductID 
HAVING AVG(Quantity) > 20;

-- Exercício 47
SELECT CONCAT(SupplierName, ' - ', ContactName) AS Contato INTO ContactosFornecedores 
FROM Suppliers 
LIMIT 10;

-- Exercício 48
SELECT EmployeeID, COUNT(*) AS Total 
FROM Orders 
GROUP BY EmployeeID 
HAVING (COUNT(*) * 2) > 50;

-- Exercício 49
SELECT ShipperID, COUNT(*) AS TotalEncomendas INTO ResumoTransportes 
FROM Orders 
GROUP BY ShipperID 
ORDER BY TotalEncomendas DESC 
LIMIT 2;

-- Exercício 50
SELECT CONCAT(E.FirstName, ' ', E.LastName) AS Funcionario, COUNT(O.OrderID) AS TotalEncomendas INTO RelatorioFinal 
FROM Employees E 
JOIN Orders O ON E.EmployeeID = O.EmployeeID 
GROUP BY E.EmployeeID 
HAVING COUNT(O.OrderID) > 5 
ORDER BY TotalEncomendas DESC 
LIMIT 3;
