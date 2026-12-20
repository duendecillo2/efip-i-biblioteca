-- 1) Muestra todos los campos de la tabla customers
select * from customers;


-- 2) lista los nombres de los productos de la tabla products en orden alfabético
select ProductName pName from products p
order by pName asc;

-- 3)Muestra el nombre (FirstName) y apellido (LastName) de todos los empleados, ordenados por apellido de forma descendente.
select e.FirstName, e.LastName from employees e
order by e.LastName desc;


-- 4)Selecciona los productos cuyo precio (UnitPrice) sea mayor a 20.
select 	p.ProductID, p.Price from products p
where p.Price > 20;

-- 5) Cuenta cuántos clientes hay por país.
select c.Country, count(c.country) from customers c
group by c.Country;


-- 6) Calcula el promedio de precio (UnitPrice) de los productos.
select avg(p.Price) prom from products p;


-- 7) Muestra el nombre del producto y el nombre de su categoría.
select p.ProductName, p.CategoryID from products p;


-- 8)Lista los pedidos (Orders) junto con el nombre del cliente que hizo cada pedido.
select o.orderID, c.CustomerName from orders o
inner join customers c on o.customerID = c.customerID;


-- 9) Encuentra los productos que tienen un precio superior al promedio.
select p.ProductName, p.Price from products p
where p.Price > (select avg(p.Price) prom from products p);



-- 10) Lista los clientes que no han realizado ningún pedido.
select c.CustomerName from customers c
left join orders o on c.CustomerID = o.CustomerID
where o.OrderID is null;



-- 11) Muestra los productos que se han vendido más de 100 unidades en total.
select p.ProductName, sum(od.Quantity) suma from products p 
inner join orderdetails od on p.ProductID = od.ProductID
group by p.ProductName
having suma > 100;


-- 12) Clasifica los productos por categoría y muestra los 3 productos más caros de cada categoría.
-- Subconsulta para obtener el precio máximo por categoría
-- Primero, encuentra el precio máximo por categoría
WITH MaxPrices AS (
    SELECT 
        p.CategoryID,
        MAX(p.UnitPrice) AS MaxPrice
    FROM Products p
    GROUP BY p.CategoryID
),
RankedProducts AS (
    SELECT 
        p.ProductID,
        p.ProductName,
        p.CategoryID,
        p.UnitPrice,
        -- Asigna un ranking a los productos por categoría basado en su precio
        RANK() OVER (PARTITION BY p.CategoryID ORDER BY p.UnitPrice DESC) AS Rank
    FROM Products p
    INNER JOIN MaxPrices mp ON p.CategoryID = mp.CategoryID AND p.UnitPrice >= mp.MaxPrice
)
SELECT 
    rp.ProductID,
    rp.ProductName,
    rp.UnitPrice,
    c.CategoryName
FROM RankedProducts rp
INNER JOIN Categories c ON rp.CategoryID = c.CategoryID
WHERE rp.Rank <= 3
ORDER BY c.CategoryName, rp.UnitPrice DESC;


select max(p.Price) maximo, p.CategoryID from products p
group by p.CategoryID;



-- 13)Calcula las ventas totales por año y mes, mostrando también la diferencia respecto al mes anterior.




-- 14) Encuentra el producto más vendido para cada categoría en el año 1997
-- Calcular la cantidad total vendida por producto y categoría en 1997
WITH ProductSales1997 AS (
    SELECT 
        p.ProductID,
        p.ProductName,
        p.CategoryID,
        SUM(od.Quantity) AS TotalQuantity FROM Products p
    INNER JOIN OrderDetails od ON p.ProductID = od.ProductID
    INNER JOIN Orders o ON od.OrderID = o.OrderID
    WHERE YEAR(o.OrderDate) = 1997
    GROUP BY p.ProductID, p.ProductName, p.CategoryID
),
-- Encontrar el producto con la mayor cantidad vendida en cada categoría
MaxProductSales1997 AS (
    SELECT 
        CategoryID,
        MAX(TotalQuantity) AS MaxQuantity FROM ProductSales1997
    GROUP BY CategoryID
)

-- Unir las dos CTEs para obtener los productos más vendidos por categoría en 1997
SELECT 
    ps.ProductName,
    ps.CategoryID,
    ps.TotalQuantity
FROM ProductSales1997 ps
INNER JOIN MaxProductSales1997 mps ON ps.CategoryID = mps.CategoryID AND ps.TotalQuantity = mps.MaxQuantity
ORDER BY ps.CategoryID;



-- 14) Lista los clientes que han comprado todos los productos de una categoría específica.
SET @CategoryID = 5;
SELECT o.CustomerID
FROM Orders o
JOIN OrderDetails od ON o.OrderID = od.OrderID
JOIN Products p ON od.ProductID = p.ProductID
WHERE p.CategoryID = @CategoryID
GROUP BY o.CustomerID
HAVING COUNT(DISTINCT od.ProductID) = (
    SELECT COUNT(DISTINCT ProductID)
    FROM Products
    WHERE CategoryID = @CategoryID
);




-- 15) Obtén una lista con los nombres de los productos y sus respectivas categorías.
select p.ProductName, c.CategoryName from products p
inner join categories c on p.CategoryID = c.CategoryID;



-- 16) Muestra los pedidos con el nombre del cliente y la fecha del pedido.
select o.orderID, c.CustomerName, o.OrderDate from orders o
inner join customers c on o.CustomerID = c.CustomerID;



-- 18)	Lista los productos y sus proveedores.
select p.ProductID, s.SupplierName from products p
inner join suppliers s on p.SupplierID = s.SupplierID;




-- 19) Lista los clientes y sus pedidos, incluyendo aquellos que no han realizado pedidos
select o.OrderID, c.CustomerName from orders o
right join customers c on o.CustomerID = c.CustomerID;



-- 20) Obtén una lista de pedidos con los productos incluidos en cada uno.
select p.ProductName, o.orderID from products p
inner join orderdetails o on p.ProductID = o.ProductID;


-- 21)Lista los productos con sus categorías y proveedores, incluyendo productos sin proveedor.
select p.ProductName, s.SupplierName from products p
left join suppliers s on p.SupplierID = s.SupplierID;



-- 22)Lista los productos vendidos en 1997 con sus respectivas categorías y cantidades.
select p.ProductName, c.CategoryName, sum(od.Quantity) totalQuantity from products p
inner join categories c on p.CategoryID = c.CategoryID
inner join orderdetails od on p.ProductID = od.ProductID
inner join orders o on o.OrderID = od.OrderID
where o.OrderDate = 1997
group by p.ProductName, c.CategoryName;


-- 23) Muestra los clientes y la cantidad total de pedidos que han realizado.
select c.CustomerName, count(o.orderID) totalOrders from customers c
inner join orders o on o.CustomerID = c.CustomerID
group by c.CustomerName;




-- 24) Obtén una lista de empleados con el total de ventas que han generado.
select e.LastName, count(o.orderID) totalSales from employees e
inner join orders o on e.EmployeeID = o.EmployeeID
group by e.LastName;



-- 25)Lista los proveedores y la cantidad de productos que suministran.
select s.SupplierName, count(p.ProductID) suppliedProdQuantity from suppliers s
left join products p on s.SupplierID = p.SupplierID
group by s.SupplierName;




-- 27) Obtén una lista de categorías con la cantidad total de unidades vendidas.
select c.CategoryName, count(od.Quantity) soldUnits from categories c 
inner join products p on p.CategoryID = c.CategoryID
inner join orderdetails od on od.ProductID = p.ProductID
group by c.CategoryName;



-- 28) Lista los clientes y el valor total de sus pedidos por año.
select c.customerName, sum(od.Quantity * p.price) ValorTotalPerYear, year (o.orderDate) anito from customers c
inner join orders o on o.CustomerID = c.CustomerID
inner join orderdetails od on od.OrderID = o.OrderID
inner join products p on p.ProductID = od.productID
group by c.CustomerName, anito;





-- EJERCICIOS DE JOINS Y SUBCONSULTAS

-- 29)Lista los productos cuyo precio es mayor que el promedio de todos los productos.
select p.ProductName, p.Price from products p
where p.price > (select avg(p.Price) prom from products p);



-- 30)Muestra los clientes que han realizado pedidos de más de 5 productos diferentes.
select c.CustomerName, count(distinct od.ProductID) distinctProd from customers c
inner join orders o on o.CustomerID = c.CustomerID
inner join orderdetails od on o.OrderID = od.OrderID
group by c.CustomerName
having count(distinct od.ProductID) > 5;



-- 31)Obtén una lista de empleados que han vendido productos de todas las categorías.
select e.LastName, count(distinct p.CategoryID) catProd from employees e
inner join orders o on e.EmployeeID = o.EmployeeID
inner join orderdetails od on o.OrderID = od.OrderID
inner join products p on od.ProductID = p.ProductID
group by e.LastName
having catProd = (select count(*) from categories);

 

-- 32)Lista los proveedores que suministran productos más caros que el promedio de su categoría.
select s.SupplierName, c.CategoryName, p.price from suppliers s
inner join products p on p.SupplierID = s.SupplierID
inner join categories c on p.CategoryID = c.CategoryID
inner join (select c.CategoryID, avg(p.Price) average from products p
			inner join categories c on p.CategoryID = c.CategoryID
			group by c.CategoryID) promCat on promCat.CategoryID = p.CategoryID
where p.price > promCat.average
group by s.SupplierName, c.CategoryID, p.Price;



-- 33)Muestra los clientes que han realizado pedidos en todos los años disponibles en la bd.
select c.CustomerName, count(year(o.orderDate)) anio from customers c
inner join orders o on o.CustomerID = c.CustomerID
group by c.CustomerName
having anio = (select count(distinct year(o.OrderDate)) anios from orders o);


-- STORED PROCEDURES 

-- 34)Crea un SP que reciba un ID de producto y dos fechas, y devuelva la cantidad 
-- vendida de ese producto en el período especificado.
delimiter //
create procedure GetProductsSalesByDateRange(
	in productID int,  -- id del producto
    in startDate date, -- fecha de inicio del periodo
    in endDate date,  -- fecha de fin del periodo
    out totalSales int -- cantidad total vendida 
)
begin
	set totalSales = 0;
    select sum(od.Quantity) into totalSales from orderdetails od
    inner join orders o on od.OrderID = o.OrderID
    where od.ProductID = productID AND o.OrderDate between startDate and endDate;
    if totalSales is null then
		set totalSales = 0;
	end if;
end //
delimiter ;



-- 35)Desarrolla un SP que reciba un año como parámetro 
-- y devuelva los clientes que han realizado compras por más de $10,000 en ese año.
delimiter //
create procedure ejercicio35(
	in anio int
)
begin
	select c.CustomerName, sum(od.quantity * p.Price) cant from customers c
    inner join orders o on o.CustomerID = c.CustomerID
    inner join orderdetails od on o.OrderID = od.OrderID
    inner join products p on p.ProductID = od.ProductID
    where year(o.OrderDate) = anio
    group by c.CustomerName
    having cant > 10000;
end //
delimiter ;
call ejercicio35(1996);


-- 36) d)	Crea un Stored Procedure que liste todos los productos de una categoría específica (categoría como parámetro).
delimiter //
create procedure ejercicio36(
	in categoria int
)
begin 
	select p.ProductName, c.CategoryName from products p 
    inner join categories c on p.CategoryID = c.CategoryID
    where c.CategoryID = categoria;
end //
delimiter ;
call ejercicio36(2);



-- 37) e)Desarrolla un Stored Procedure que actualice el precio 
-- de un producto (ID del producto y nuevo precio como parámetros)

delimiter //
create procedure ejercicio37(
	in ProdID int,
    in price decimal
)
begin
	update products
    set Price = price
    where ProductID = ProdID;
end //
delimiter ;



-- 38) f) Implementa un Stored Procedure que devuelva el total de ventas para un año específico (año como parámetro).
delimiter //
create procedure ejercicio38(
	in anio int
)
begin
	select count(o.OrderID) total from orders o
    where year(o.OrderDate) = anio;
end //
delimiter ;
call ejercicio38(1996);



-- 39) g)	Crea un Stored Procedure que añada un nuevo cliente a la base de datos 
-- datos del cliente como parámetros).
delimiter //
create procedure ejercicio39(
	in custoID int,
    in custoName varchar(50),
    in custoContactName varchar(50),
    in custoAddress varchar(50),
    in custoCity varchar (20),
    in custoPostalC varchar(10),
    in custoCountry varchar(15)
)
begin
insert into customers(CustomerID, CustomerName, ContactName, Address, City, PostalCode, Country) values
	(custoID, custoName, custoContactName, custoAddress, custoCity, custoPostalC, custoCountry);
end //
delimiter ;
call ejercicio39(12345, 'JohnPaigua', 'JohnPaigua', 'Pueyrredon 2025', 'Bs As', '1999', 'Argentina');
select * from customers;



-- 40)h)Desarrolla un Stored Procedure que liste los N productos más vendidos (N como parámetro).
delimiter //
create procedure ejercicio40(
	in N int
)
begin
	select p.ProductName, count(o.OrderID) cantVendida from products p
	inner join orderdetails od on p.ProductID = od.ProductID
    inner join orders o on o.OrderID = od.OrderID
    group by p.ProductName
    order by cantVendida desc
    limit N;
end //
delimiter ;
call ejercicio40(10)



-- 41)Implementa un Stored Procedure que calcule el total de ventas por
-- empleado en un período de tiempo (fechas de inicio y fin como parámetros).
delimiter //
create procedure ejercicio41(
	in startDate date,
    in finalDate date
)
begin
	select e.LastName, count(o.OrderID) totalOrders from employees e
    inner join orders o on e.EmployeeID = o.EmployeeID
    where o.OrderDate between startDate and finalDate
    group by e.LastName;
end //
delimiter ;
call ejercicio41('1996-01-01', '1997-12-31');



-- 42)Desarrolla un Stored Procedure que genere un informe de ventas por categoría
-- para un año específico.
delimiter //
create procedure ejercicio42(
	in anio int
)
begin
	select c.CategoryID, count(od.OrderID) cant from categories c
    inner join products p on p.CategoryID = c.CategoryID
    inner join orderdetails od on p.ProductID = od.ProductID
    inner join orders o on o.OrderID = od.OrderID
    where year(o.OrderDate) = anio
    group by c.CategoryID;
end // 
delimiter ;
call ejercicio42(1996);


-- 43) 