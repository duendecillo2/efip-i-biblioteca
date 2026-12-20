/*TP 8*/

/*----ejercicio 1-----*/
create database ventas_e
go

use ventas_e
create login SistemaN with password='SisN*.*'
create user SistemaN for login SistemaN
alter authorization on database:: ventas_e to SistemaN

/*---------ejercicio 2--------*/

DROP TABLE IF EXISTS UsuarioXEmpresa;
DROP TABLE IF EXISTS Usuario;
DROP TABLE IF EXISTS Empresa;
GO

/*---a---*/
create table Usuario
(Token uniqueidentifier primary key,
AyN varchar(100) not null,
Usuario varchar(50) not null,
Password varchar(25) not null
)



/*---b---*/
create table Empresa
(idEmpresa int identity primary key,
RazonSocial varchar(100) not null,
CUIT varchar(13) not null,
Dominio varchar(50) not null
)

/*---c---*/
create table UsuarioxEmpresa
(Token uniqueidentifier,
idEmpresa int,
primary key( Token, idEmpresa),
foreign key(Token) references Usuario(Token) ON DELETE CASCADE ON UPDATE CASCADE,
foreign key(idEmpresa) references Empresa(idEmpresa)  ON DELETE CASCADE ON UPDATE CASCADE
)

/*--d--*/

/*Relación entre Usuario y UsuarioXEmpresa:

Cada Usuario puede estar asociado con una o más empresas a través de la tabla UsuarioXEmpresa.
Si un usuario es eliminado, deberíamos también eliminar todas las asociaciones en UsuarioXEmpresa 
(borrado en cascada).
Relación entre Empresa y UsuarioXEmpresa:

Cada Empresa puede tener uno o más usuarios asociados a través de la tabla UsuarioXEmpresa.
Si una empresa es eliminada, deberíamos también eliminar todas las asociaciones en UsuarioXEmpresa 
(borrado en cascada).
Justificación de las restricciones
Borrado en cascada (ON DELETE CASCADE): Garantiza que si un registro en la tabla padre (Usuario o Empresa)
es eliminado, todos los registros relacionados en la tabla UsuarioXEmpresa también sean eliminados automáticamente.
Esto mantiene la integridad referencial y evita orfandad de registros en la tabla relacional.
Restricción en cascada para actualizaciones (ON UPDATE CASCADE): Si cambiamos la clave primaria de Usuario o Empresa,
todos los registros relacionados en UsuarioXEmpresa se actualizarán automáticamente. Sin embargo, en la práctica, cambiar las claves primarias no es común, por lo que esta restricción puede no ser necesaria.*/


/*---ejercicio 3---*/

/*---a--*/
alter table Usuario drop column Usuario

use ventas_e
alter table Usuario add Usuario varchar(50)
/*---b--*/
alter table Usuario add email varchar(70)

/*---c--*/
alter table Usuario add Domicilio varchar(150), Telefono varchar(30)
alter table Empresa add Domicilio varchar(150), Telefono varchar(30)


/*---ejercicio 4---*/
insert into Empresa(RazonSocial, Domicilio, Telefono, CUIT, Dominio) 
values('ALBOCAR', '536 nro. 67', '0221 455-8523', '20-24563524-1', 'Albocar'),
('AUTOCLIPS VAER SA', 'Ate. Brown 876', '011 4457-7778', '30-56225853-4', ' Vaersa'),
('GOICOECHEA', 'Pte. Perón 4521', '0224 4522-3652', '30-57788523-5', ' Goicoechea'),
('CGO', '46 Nro. 1587', '0221 412-5623', '27-24245652-2', 'Districgo'),
('BELPE', '122 Nro. 4201', '0221 423-2323', '30-45235689-7', 'Belpe'),
('DISTRIFERR', 'Moreau Nro. 524', '0229 45-5623 ', '20-58545565-1', ' Distriferr'),
('AZ MOTOR', '44 esq. 200 Nro. 4522', ' 0221 452-5262', '30-44215532-5', ' Azmotor')


/*---ejercicio 5---*/

insert into Usuario(Token, AyN, Usuario, Password, email, Domicilio, Telefono) 
values(newid(), 'Juan Barnetche', 'juanBarnetche', '1234', 'juan@gmail.com', '23 4567', '2213567489'),
(newid(), 'Miguel Valcaneras', 'miguelValcaneras', '3455', 'miguel@gmail.com', '26 2597', '221345656'),
(newid(), 'Analia Zamora', 'analiaZamora', 'aaaa', 'Analia@gmail.com', '3 1345', '221456659'),
(newid(), 'Maximiliano Moreno', 'maxiMoreno', 'abcde', 'maxi@gmail.com', '15 5677', '221456566'),
(newid(), 'Tamara Castro', 'tamaraCastro', 'xyzz', 'tamara@gmail.com', '56 333', '221456664'),
(newid(), 'Miguel Suarez', 'miguelSuarez', 'hola123', 'migueS@gmail.com', '34 566', '221355656'),
(newid(), 'Enrique Moreno', 'enriqueMoreno', '1234', 'enrique@gmail.com', '23 4567', '2213567489'),
(newid(), 'Lionel Galo', 'lionelGalo', '1234', 'lionel@gmail.com', '23 4567', '2213567489'),
(newid(), 'Esperanza Mendez', 'esperanzaMendez', '1234', 'esperanza@gmail.com', '122 Nro. 201', '2213567489'),
(newid(), 'Maximiliano Gonzalez', 'maxiGonzalez', '1234', 'maximilianoGon@gmail.com', 'Perón 41', '2213567489'),
(newid(), 'Martin Perez', 'martinPerez', '1234', 'martin@gmail.com', 'Ate. Brown 876', '2213567489')


INSERT INTO UsuarioXEmpresa (Token, idEmpresa)
SELECT u.Token, e.idEmpresa
FROM Usuario u
JOIN Empresa e ON e.RazonSocial = 'Belpe'
WHERE u.AyN IN ('Juan Barnetche', 'Miguel Valcaneras', 'Analia Zamora')
UNION ALL
SELECT u.Token, e.idEmpresa
FROM Usuario u
JOIN Empresa e ON e.RazonSocial = 'CGO'
WHERE u.AyN IN ('Maximiliano Moreno', 'Tamara Castro')
UNION ALL
SELECT u.Token, e.idEmpresa
FROM Usuario u
JOIN Empresa e ON e.RazonSocial = 'Az Motor'
WHERE u.AyN = 'Miguel Suarez'
UNION ALL
SELECT u.Token, e.idEmpresa
FROM Usuario u
JOIN Empresa e ON e.RazonSocial = 'Goicoechea'
WHERE u.AyN IN ('Enrique Moreno', 'Lionel Galo', 'Esperanza Mendez')
UNION ALL
SELECT u.Token, e.idEmpresa
FROM Usuario u
JOIN Empresa e ON e.RazonSocial = 'Vaer S.A.'
WHERE u.AyN = 'Esperanza Mendez'
UNION ALL
SELECT u.Token, e.idEmpresa
FROM Usuario u
JOIN Empresa e ON e.RazonSocial = 'Albocar'
WHERE u.AyN IN ('Maximiliano Gonzalez', 'Martín Perez');




INSERT INTO UsuarioXEmpresa (Token, idEmpresa)
SELECT u.Token, e.idEmpresa
FROM Usuario u
JOIN Empresa e ON e.RazonSocial = 'Vaer S.A.'
WHERE u.AyN = 'Esperanza Mendez';
GO

-- Insertar la relación de Martín Perez con Albocar
INSERT INTO UsuarioXEmpresa (Token, idEmpresa)
SELECT u.Token, e.idEmpresa
FROM Usuario u
JOIN Empresa e ON e.RazonSocial = 'Albocar'
WHERE u.AyN = 'Martín Perez';





/*---ejercicio 6---*/
use ventas_e
select * from UsuarioxEmpresa
join Usuario on Usuario.Token=UsuarioxEmpresa.Token
inner join EMpresa on Empresa.idEmpresa=UsuarioxEmpresa.idEMpresa

--a
update UsuarioxEmpresa set 
idEmpresa=(select idEMpresa from Empresa 
where RazonSocial='CGO') 
where Token=(select Token from Usuario where AyN='Lionel Galo')

--b
delete UsuarioxEMpresa where Token=(select Token from Usuario where AyN='Maximiliano Gonzalez')

--c
update UsuarioxEMpresa set 
idEmpresa=(select idEMpresa from Empresa where RazonSocial='Albocar') 
where 
idEmpresa=(select idEMpresa from Empresa where RazonSocial='Az Motor')

--d
update Usuario set Password=555555 from Usuario
join UsuarioxEMpresa on usuario.Token= UsuarioxEmpresa.Token
inner join Empresa on empresa.idEmpresa = UsuarioxEmpresa.idEmpresa
where Empresa.idempresa=(select idEmpresa from Empresa where RazonSocial='Goicoechea')

