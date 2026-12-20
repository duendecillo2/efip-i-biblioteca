-- Crear la base de datos
CREATE DATABASE IF NOT EXISTS Ejercicio3;
USE Ejercicio3;

-- Crear la tabla Provincia
CREATE TABLE Provincia (
    idProvincia INT PRIMARY KEY AUTO_INCREMENT,
    Nombre VARCHAR(50)
);

-- Crear la tabla Localidad
CREATE TABLE Localidad (
    idLocalidad INT PRIMARY KEY AUTO_INCREMENT,
    idProvincia INT,
    Nombre VARCHAR(50),
    CP VARCHAR(10),
    FOREIGN KEY (idProvincia) REFERENCES Provincia(idProvincia)
);

-- Crear la tabla TipoDoc
CREATE TABLE TipoDoc (
    idTipoDoc INT PRIMARY KEY AUTO_INCREMENT,
    Nombre VARCHAR(50),
    NombreCorto VARCHAR(5)
);

-- Crear la tabla Persona
CREATE TABLE Persona (
    idPersona INT PRIMARY KEY AUTO_INCREMENT,
    idTipoDoc INT,
    idLocalidad INT,
    Apellido VARCHAR(50),
    Nombres VARCHAR(50),
    NroDocumento VARCHAR(20),
    Telefonos VARCHAR(50),
    DomicilioLegal VARCHAR(100),
    Email VARCHAR(50),
    FOREIGN KEY (idTipoDoc) REFERENCES TipoDoc(idTipoDoc),
    FOREIGN KEY (idLocalidad) REFERENCES Localidad(idLocalidad)
);

-- Crear la tabla UnidadFuncional
CREATE TABLE UnidadFuncional (
    idUF INT PRIMARY KEY AUTO_INCREMENT,
    idConsorcio INT,
    Piso VARCHAR(10),
    Designacion VARCHAR(50),
    Coeficiente DECIMAL(5,2)
);

-- Crear la tabla Tercero
CREATE TABLE Tercero (
    idTercero INT PRIMARY KEY AUTO_INCREMENT,
    Nombre VARCHAR(50),
    Domicilio VARCHAR(100),
    Telefono VARCHAR(50),
    Email VARCHAR(50)
);

-- Crear la tabla Inquilino
CREATE TABLE Inquilino (
    idPersona INT,
    idUF INT,
    idPropietario BOOLEAN,
    idPagoOrdinarios DECIMAL(10,2),
    idPagoExtraOrd DECIMAL(10,2),
    FechaAlta DATE,
    FechaBaja DATE,
    Activo BOOLEAN,
    SaldoInicial DECIMAL(10,2),
    PRIMARY KEY (idPersona, idUF),
    FOREIGN KEY (idPersona) REFERENCES Persona(idPersona),
    FOREIGN KEY (idUF) REFERENCES UnidadFuncional(idUF)
);

-- Crear la tabla TerceroXUF
CREATE TABLE TerceroXUF (
    idUF INT,
    idTercero INT,
    PRIMARY KEY (idUF, idTercero),
    FOREIGN KEY (idUF) REFERENCES UnidadFuncional(idUF),
    FOREIGN KEY (idTercero) REFERENCES Tercero(idTercero)
);

-- Insertar datos de ejemplo en la tabla Provincia
INSERT INTO Provincia (Nombre) VALUES 
('Buenos Aires'),
('Salta'),
('Córdoba');

-- Insertar datos de ejemplo en la tabla Localidad
INSERT INTO Localidad (idProvincia, Nombre, CP) VALUES 
(1, 'La Plata', '1900'),
(1, 'Bahía Blanca', '8000'),
(2, 'Salta', '4400');

-- Insertar datos de ejemplo en la tabla TipoDoc
INSERT INTO TipoDoc (Nombre, NombreCorto) VALUES 
('Documento Nacional de Identidad', 'DNI'),
('Documento Único', 'DU');

-- Insertar datos de ejemplo en la tabla Persona
INSERT INTO Persona (idTipoDoc, idLocalidad, Apellido, Nombres, NroDocumento, Telefonos, DomicilioLegal, Email) VALUES 
(1, 1, 'Pérez', 'Juan', '12345678', '111-2222', 'Calle Falsa 123', 'juan.perez@example.com'),
(1, 2, 'Gómez', 'María', '87654321', '333-4444', 'Avenida Siempre Viva 456', 'maria.gomez@example.com');

-- Insertar datos de ejemplo en la tabla UnidadFuncional
INSERT INTO UnidadFuncional (idConsorcio, Piso, Designacion, Coeficiente) VALUES 
(1, '1A', 'Departamento 1A', 1.50),
(2, '2B', 'Departamento 2B', 2.00);

-- Insertar datos de ejemplo en la tabla Tercero
INSERT INTO Tercero (Nombre, Domicilio, Telefono, Email) VALUES 
('Tercero 1', 'Domicilio 1', '555-5555', 'tercero1@example.com'),
('Tercero 2', 'Domicilio 2', '666-6666', 'tercero2@example.com');

-- Insertar datos de ejemplo en la tabla Inquilino
INSERT INTO Inquilino (idPersona, idUF, idPropietario, idPagoOrdinarios, idPagoExtraOrd, FechaAlta, FechaBaja, Activo, SaldoInicial) VALUES 
(1, 1, TRUE, 1500, 200, '2022-01-01', NULL, TRUE, 0),
(2, 2, FALSE, 2000, 300, '2023-01-01', NULL, TRUE, 0);

-- Insertar datos de ejemplo en la tabla TerceroXUF
INSERT INTO TerceroXUF (idUF, idTercero) VALUES 
(1, 1),
(2, 2);


-- 1) agregar provincia de bs as y la localidad de la plata en las tablas que correspondan. 
insert into Provincia (idProvincia, Nombre) values ('4', 'Buenos Aires');
select * from Provincia;
insert into Localidad (idLocalidad, idProvincia, Nombre, CP) values (4, 4, 'La Plata', '1900');



-- 2) cambiar el tipo de documento a du a todas las personas que lo tienen como dni
update Persona 
set idTipoDoc = (select idTipoDoc from TipoDoc where NombreCorto = 'DU')
where idTipoDoc = (select idTipoDoc from TipoDoc where NombreCorto = 'DNI');


-- 3) Escribir la consulta que devuelva la lista de todas las personas que viven en la provincia 
-- de Salta ordenados por Localidad ascendente y en orden alfabético por Apellido.
select p.Apellido from Persona p
inner join Localidad l on p.idLocalidad = l.idLocalidad
inner join Provincia pr on l.idProvincia = pr.idProvincia
where pr.Nombre = 'Salta'
order by l.nombre asc, p.Apellido asc;


-- 4)Realice un script que devuelva la cantidad de inquilinos que tienen más de 4 años como 
-- tales en sus respectivas unidades funcionales.
select count(*) cantInqui from Inquilino
where datediff(curdate(), FechaAlta) > (4 * 365);



-- 5) Generar un SP que devuelva el listado de personas que son propietarios de más de X
--  unidades funcionales. X se recibe como parámetro.
delimiter // 
create procedure ejercicio5( 
	in x int
)
begin
	select p.Apellido, p.Nombres, count(i.idUF) cantUF from persona p 
    inner join Inquilino i on p.idPersona = i.idPersona
    where i.idPropietario = true
    group by p.apellido, p.Nombres 
    having cantUF > x;
end //
delimiter ;
call ejercicio5(2);
    
-- 6)
DELIMITER //
CREATE PROCEDURE ListadoInquilinosNoPropietarios(in idConsorcio INT)
BEGIN
    SELECT p.Apellido, p.Nombres, p.NroDocumento,
           CASE
               WHEN i.FechaBaja IS NULL THEN 'ACTIVO'
               ELSE 'INACTIVO'
           END AS Estado
    FROM Inquilino i
    INNER JOIN Persona p ON i.idPersona = p.idPersona
    INNER JOIN UnidadFuncional uf ON i.idUF = uf.idUF
    WHERE uf.idConsorcio = idConsorcio
    AND i.idPropietario = FALSE;
END //
DELIMITER ;

-- Llamada al procedimiento con un idConsorcio específico
CALL ListadoInquilinosNoPropietarios(1);

    
    
    