create database tp2;
-- Creación de la tabla TipoDelva
CREATE TABLE TipoDelva (
    IDTipoIva INT PRIMARY KEY,
    Descripcion VARCHAR(255),
    LetraImpresoraFiscal CHAR(1)
);

-- Creación de la tabla Cliente
CREATE TABLE Cliente (
    Token VARCHAR(36) PRIMARY KEY,
    Apellido VARCHAR(255),
    Nombre VARCHAR(255),
    Domicilio VARCHAR(255),
    Telefono VARCHAR(30),
    DNI VARCHAR(20),
    CUIT VARCHAR(13),
    IDTipoIva INT,
    NombreUsuario VARCHAR(50),
    Password VARCHAR(25),
    FOREIGN KEY (IDTipoIva) REFERENCES TipoDelva(IDTipoIva)
);

-- Creación de la tabla Empresa
CREATE TABLE Empresa (
    idEmpresa INT AUTO_INCREMENT PRIMARY KEY,
    RazonSocial VARCHAR(255),
    CUIT VARCHAR(13),
    Dominio VARCHAR(50)
);

-- Creación de la tabla Seccion
CREATE TABLE Seccion (
    idSeccion INT AUTO_INCREMENT PRIMARY KEY,
    idEmpresa INT,
    NombreSeccion VARCHAR(255),
    FOREIGN KEY (idEmpresa) REFERENCES Empresa(idEmpresa)
);

-- Creación de la tabla Rubro
CREATE TABLE Rubro (
    idRubro INT AUTO_INCREMENT PRIMARY KEY,
    idSeccion INT,
    NombreRubro VARCHAR(255),
    FOREIGN KEY (idSeccion) REFERENCES Seccion(idSeccion)
);

-- Creación de la tabla Articulo
CREATE TABLE Articulo (
    idArticulo INT AUTO_INCREMENT PRIMARY KEY,
    idRubro INT,
    Codigo VARCHAR(50),
    Descripcion TEXT,
    Precio DECIMAL(10, 2),
    Stock INT,
    FechaTecnica DATE,
    FOREIGN KEY (idRubro) REFERENCES Rubro(idRubro)
);

-- Creación de la tabla Imagen
CREATE TABLE Imagen (
    idImagen INT AUTO_INCREMENT PRIMARY KEY,
    idArticulo INT,
    Bin LONGBLOB,
    Descripcion TEXT,
    FOREIGN KEY (idArticulo) REFERENCES Articulo(idArticulo)
);

-- Creación de la tabla Usuario
CREATE TABLE Usuario (
    UserToken VARCHAR(36) PRIMARY KEY,
    AyN VARCHAR(255),
    Usuario VARCHAR(50),
    Password VARCHAR(25)
);

-- Creación de la tabla UsuarioXEmpresa
CREATE TABLE UsuarioXEmpresa (
    idEmpresa INT,
    UserToken VARCHAR(36),
    PRIMARY KEY (idEmpresa, UserToken),
    FOREIGN KEY (idEmpresa) REFERENCES Empresa(idEmpresa),
    FOREIGN KEY (UserToken) REFERENCES Usuario(UserToken)
);

-- Creación de la tabla Venta
CREATE TABLE Venta (
    idVenta INT AUTO_INCREMENT PRIMARY KEY,
    Token VARCHAR(36),
    idEmpresa INT,
    Fecha DATE,
    FOREIGN KEY (Token) REFERENCES Cliente(Token),
    FOREIGN KEY (idEmpresa) REFERENCES Empresa(idEmpresa)
);

-- Creación de la tabla ItemVenta
CREATE TABLE ItemVenta (
    idVenta INT,
    idArticulo INT,
    Cantidad INT,
    Precio DECIMAL(10, 2),
    PRIMARY KEY (idVenta, idArticulo),
    FOREIGN KEY (idVenta) REFERENCES Venta(idVenta),
    FOREIGN KEY (idArticulo) REFERENCES Articulo(idArticulo)
);

-- Inserción de datos para entender mejor los ejercicios
INSERT INTO TipoDelva (IDTipoIva, Descripcion, LetraImpresoraFiscal)
VALUES 
(1, 'Responsable Inscripto', 'A'),
(2, 'Monotributista', 'B'),
(3, 'Exento', 'C');
INSERT INTO Cliente (Token, Apellido, Nombre, Domicilio, Telefono, DNI, CUIT, IDTipoIva, NombreUsuario, Password)
VALUES 
('uuid-1111', 'Garcia', 'Juan', 'Calle Falsa 123', '123456789', '12345678', '20-12345678-1', 1, 'jgarcia', 'pass123'),
('uuid-1112', 'Perez', 'Maria', 'Calle Verdadera 456', '987654321', '87654321', '27-87654321-2', 2, 'mperez', 'pass456'),
('uuid-1113', 'Lopez', 'Carlos', 'Avenida Siempreviva 742', '456789123', '23456789', '23-23456789-3', 3, 'clopez', 'pass789'),
('uuid-1114', 'Garcia', 'Juan', 'Calle Nueva 789', '321654987', '34567890', '24-34567890-4', 1, 'jgarcia2', 'pass321'),
('uuid-1115', 'Diaz', 'Ana', 'Boulevard de los Sueños 135', '159357258', '45678901', '25-45678901-5', 2, 'adiaz', 'pass654'),
('uuid-1116', 'Martinez', 'Juan', 'Calle del Sol 951', '753951456', '56789012', '26-56789012-6', 3, 'jmartinez', 'pass987');
INSERT INTO Empresa (RazonSocial, CUIT, Dominio)
VALUES 
('Empresa A', '30-12345678-9', 'empresaA.com'),
('Empresa B', '30-98765432-1', 'empresaB.com'),
('Empresa C', '30-11121314-5', 'empresaC.com');
INSERT INTO Seccion (idEmpresa, NombreSeccion)
VALUES 
(1, 'Seccion A1'),
(1, 'Seccion A2'),
(2, 'Seccion B1'),
(3, 'Seccion C1');
INSERT INTO Rubro (idSeccion, NombreRubro)
VALUES 
(1, 'Rubro A1-1'),
(1, 'Rubro A1-2'),
(2, 'Rubro A2-1'),
(3, 'Rubro B1-1'),
(4, 'Rubro C1-1');
INSERT INTO Articulo (idRubro, Codigo, Descripcion, Precio, Stock, FechaTecnica)
VALUES 
(1, 'A1-1-001', 'Articulo 1', 100.50, 10, '2024-01-01'),
(2, 'A1-2-001', 'Articulo 2', 150.75, 20, '2024-02-01'),
(3, 'A2-1-001', 'Articulo 3', 200.00, 15, '2024-03-01'),
(4, 'B1-1-001', 'Articulo 4', 250.25, 5, '2024-04-01'),
(5, 'C1-1-001', 'Articulo 5', 300.00, 8, '2024-05-01');
INSERT INTO Usuario (UserToken, AyN, Usuario, Password)
VALUES 
('user-1111', 'Juan Garcia', 'jgarcia', 'pass123'),
('user-1112', 'Maria Perez', 'mperez', 'pass456'),
('user-1113', 'Carlos Lopez', 'clopez', 'pass789');
INSERT INTO UsuarioXEmpresa (idEmpresa, UserToken)
VALUES 
(1, 'user-1111'),
(2, 'user-1112'),
(3, 'user-1113');
INSERT INTO Venta (Token, idEmpresa, Fecha)
VALUES 
('uuid-1111', 1, '2024-06-01'),
('uuid-1112', 2, '2024-06-02'),
('uuid-1113', 3, '2024-06-03');
INSERT INTO ItemVenta (idVenta, idArticulo, Cantidad, Precio)
VALUES 
(1, 1, 2, 100.50),
(2, 2, 1, 150.75),
(3, 3, 3, 200.00);


-- 1)Mostrar toda la información de los clientes
select * from Cliente;

-- 2)Listar solamente el “apellido y nombres” (orden descendente) de todos los clientes.
select Apellido, Nombre from Cliente order by Apellido desc, Nombre desc;


-- 3)Mostrar la CANTIDAD total de clientes por tipo de IVA existente.
select IDTipoIva, count(IDTipoIva) as cantidad from Cliente
group by IDTipoIva;


-- 4)Realizar una selección que le permita listar toda la información pertinente de aquellos clientes que tienen  el apellido Martinez.
select * from Cliente where Apellido = 'Martinez';


-- 5)Muestre un informe que brinde como resultado: la cantidad de clientes que tienen un mismo nombre. 
-- Debe indicar Nombre, Cantidad
select Nombre, count(*) as cantidad from Cliente
group by Nombre;

-- 6) Listar la cantidad de veces que se vendió cada producto en el año actual. 
-- Cantidad de veces, no es cantidad de artículos.
select a.Descripcion, count(iv.idVenta) as cantidadVendida from ItemVenta iv
join venta v on iv.idVenta = v.idVenta
join Articulo a on iv.idArticulo = a.idArticulo
where year(v.Fecha) = year(curdate())
group by a.Descripcion, iv.idArticulo;


-- 7) Realizar una selección que le permita listar solamente el “apellido y nombre” y DNI de todos los clientes
-- ordenados por DNI (ascendente), que no tengan un CUIT registrado
select c.Apellido, c.Nombre, c.DNI from cliente c
where c.CUIT is NULL 
order by c.DNI asc;


-- 8)Listar los clientes que están registrados como Responsables Inscriptos, pero no tienen registrado su 
-- CUIT como es debido.
select c.Nombre, c.Apellido, c.DNI, iva.IDTipoIva, iva.Descripcion from cliente c
join tipodelva iva on c.IDTipoIva = iva.IDTipoIva
where iva.Descripcion = "Responsable Inscripto" and c.cuit not like '__-________-_' or c.cuit is NULL
group by c.Nombre, c.Apellido, c.DNI, iva.IDTipoIva;


-- 9)Realizar una selección que le permita listar el promedio de veces que ha sido vendido cada artículo en el 
-- historial, y ordenar de manera descendente de mayor a menor. De cada artículo incluir el dato de código y 
-- descripción.
select a.Descripcion, a.idArticulo, a.codigo, avg(iv.cantidad) as promedio from articulo a
inner join itemventa iv on a.idArticulo = iv.idArticulo
group by a.Descripcion, a.codigo, a.idArticulo
order by promedio desc;



-- 10)Devuelva el listado de la cantidad de artículos registrada por cada sección por cada empresa. Ordenar todo por orden alfabético.
select count(a.idArticulo) as cantArt, s.NombreSeccion as nomSeccion, e.dominio as nomEmpresa from articulo a
inner join rubro r on r.idRubro = a.idRubro
inner join seccion s on s.idSeccion = r.idSeccion
inner join empresa e on e.idEmpresa = s.idEmpresa
group by NombreSeccion, nomEmpresa
order by NombreSeccion asc, nomEmpresa asc;


-- 11) Resuelva el listado que devuelva cual fue el monto vendido por empresa en el año actual.
select e.dominio nomEmpresa, a.descripcion as Producto, sum(iv.precio) as MontoTotal from empresa e
inner join venta as v on e.idEmpresa=v.idEmpresa
inner join itemventa as iv on v.idVenta = iv.idVenta
inner join articulo a on a.idArticulo = iv.idArticulo
where year(v.fecha) = year(current_date())
group by nomEmpresa, Producto
order by montoTotal desc;



-- 12) Realizar una selección de los productos que se contengan la palabra “unipolar”, junto con sus precios
select a.Descripcion, a.Precio from articulo a
where a.Descripcion like '%unipolar%'
group by a.Descripcion, a.Precio;



-- 13) Generar la consulta que emita la lista de precios más completa de cada empresa.
select e.dominio empresa, a.Descripcion producto, a.Precio precio from articulo a 
inner join rubro r on a.idRubro = r.idRubro
inner join seccion s on r.idSeccion = s.idSeccion
inner join empresa e on e.idEmpresa = s.idEmpresa
order by empresa desc, producto desc, precio desc;



-- 14) Devolver el listado de los Usuarios que estén registrados en más de una empresa. Devolver, Apellido y 
-- Nombre, y la cantidad de empresas en las que se encuentra registrado
select u.AyN as ApYNom, count(uxe.UserToken) cantEmpRegistradas from usuario u
inner join usuarioxempresa as uxe on uxe.UserToken = u.UserToken
group by ApYNom
order by cantEmpRegistradas;



-- 15) Listar los artículos que nunca han sido vendidos. Luego listar la cantidad de artículos que jamás fueron vendidos
select a.descripcion artNoVendido from articulo a
left join itemventa iv on a.idArticulo = iv.idArticulo
where iv.idArticulo is null
group by artNovendido;

select count(a.idArticulo) cantNoVendidos from articulo a 
left join itemventa iv on a.idArticulo = iv.idArticulo
where iv.idArticulo is null;



-- 16) Listar el monto total vendido por mes en el año 2019 por cada una de las empresas.
select sum(iv.Precio) as TotalVendido, month(v.fecha) as Mes, e.dominio nomEmp from venta v
inner join itemventa iv on v.idVenta = iv.idVenta
inner join empresa e on v.idEmpresa = e.idEmpresa
where year(v.fecha)=2019
group by Mes, nomEmp;



-- 17) Listar las ventas realizadas por día de la semana en todo el historial de la base de datos, pero, 
-- ordenada por número de día
select day(Venta.Fecha) numDia, month(Venta.Fecha) mes, dayname(Venta.Fecha) diaSem, count(*) numVentas from Venta
group by numDia, mes, diaSem 
order by numDia;