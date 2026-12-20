use Northwind;
-- 1) Listado completo de clientes
-- Devuelve todas las columnas de la tabla Customers.
select * from Customers;

-- 2) Nombre de empresa y país de clientes
-- Muestra únicamente CustomerName y Country de Customers.
select CustomerName, Country from Customers;

-- 3) Primeros 10 productos
-- Obtén ProductName, Price y Unit de los primeros 10 registros de Products.
select ProductName, Price, Unit from Products
limit 10;

-- 4) Órdenes realizadas en 1997
-- Devuelve OrderID, OrderDate y CustomerID de Orders donde el año de 
-- OrderDate sea 1997.
select OrderID, OrderDate, CustomerID from Orders
where year(OrderDate) = 1997;

-- 5) Empleados sin nota registrada
-- Lista EmployeeID, FirstName, LastName de Employees donde el campo Notes 
-- sea NULL o cadena vacía.
select EmployeeID, FirstName, LastName from Employees
where Notes = null;

-- 6) Productos con precio mayor a 50
-- Muestra ProductID, ProductName y Price de todos los artículos 
-- de Products cuyo Price > 50.
select ProductID, ProductName, Price from Products
where Price > 50;

-- 7) Clientes ordenados alfabéticamente por nombre
-- Devuelve CustomerID, CustomerName de Customers, ordenados ascendente 
-- por CustomerName.
select CustomerID, CustomerName from Customers
order by CustomerName asc;

-- 8)Listado de proveedores (suppliers)
-- Muestra SupplierID, SupplierName, ContactName y Country de Suppliers.
select SupplierID, SupplierName, ContactName, Country from Suppliers;


-- 9)Todos los shippers (transportistas)
-- Devuelve ShipperID, ShipperName y Phone de la tabla Shippers.
select ShipperID, ShipperName, Phone telefono from Shippers;

-- 10) Categorías de productos
-- Muestra CategoryID y CategoryName de la tabla Categories, 
-- ordenadas por CategoryName ascendente.
select CategoryID, CategoryName from Categories
order by CategoryName asc;

-- 11) Cantidad de clientes por país
-- Para cada país en Customers, cuenta cuántos clientes hay. 
-- Muestra Country y CantidadClientes.
select Country, count(*) as CantidadClientes from Customers
group by Country;


-- 12) Precio promedio de todos los productos
-- Calcula el AVG(Price) de la tabla Products y muestra el resultado como PrecioPromedio.
select avg(Price) as PrecioPromedio from Products;

-- 13) Unidades totales vendidas de cada producto
-- Une OrderDetails con Products.
-- Agrupa por ProductID y muestra ProductID, ProductName y SUM(Quantity) 
-- como TotalUnidadesVendidas.
select od.ProductID, sum(od.Quantity) TotalUnidadesVendidas from OrderDetails od
join Products p on p.ProductID = od.ProductID
group by p.ProductID, p.ProductName;

-- 14) Productos cuyo precio supere el promedio de su categoría
-- Para cada producto, compara Price con el promedio de precios en el mismo CategoryID.
-- Muestra ProductID, ProductName, Price y el promedio de esa categoría.
select p.ProductID, p.ProductName, p.Price, cat_prom.Promedio from Products p
join (
	select CategoryID, avg(Price) as Promedio from Products
	group by CategoryID) cat_prom on cat_prom.CategoryID = p.CategoryID
where p.Price > cat_prom.Promedio;

-- 15) Clientes sin ninguna orden
-- Muestra CustomerID, CustomerName de Customers que no aparecen en ninguna fila de Orders.
select c.CustomerID, c.CustomerName from Customers c
inner join Orders o ON o.CustomerID = c.CustomerID
where o.OrderID is null;
     
-- 16) Productos nunca vendidos
-- Lista ProductID, ProductName de Products que no tienen registros en OrderDetails.
select p.ProductID, p.ProductName from Products p
left join OrderDetails od on od.ProductID = p.ProductID
where od.ProductID is null;

-- 17)Recuento de órdenes por cliente
-- Une Customers con Orders.
-- Agrupa por CustomerID y muestra CustomerID, CustomerName y COUNT(OrderID) como TotalOrdenes.


