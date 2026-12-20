
-- 1) crear base de datos
create database ejercicios;

-- 2) crear tablas
-- Creación tabla usuario
create table usuario (
	token varchar(36),
	ayn varchar(100),
    usuario varchar (50),
    password varchar(25),
    primary key (token)
);
-- creación tabla empresa
create table empresa (
	idEmpresa int auto_increment,
    nombre varchar(30),
    cuit varchar(13),
    dominio varchar(50),
    primary key (idEmpresa)
);
select * from empresa;

-- creación de tabla usuarioXempresa
create table usuarioXempresa (
	token varchar(36),
    idEmpresa int,
    primary key (token, idEmpresa),
    foreign key (token) references usuario(token) on delete cascade on update cascade,
    foreign key (idEmpresa) references empresa(idEmpresa) on delete cascade on update cascade
);


-- 3)Aplicar cambios a las tablas
-- a) eliminar de la tabla usuario el campo Usuario.
alter table usuario drop column usuario;
-- b) agregar el campo email a la tabla usuario
alter table usuario add column email varchar(70);
-- c) Agregar los campos Domicilio (varchar(150)) y Telefono (varcvhar(30)) en la tabla Usuario.
alter table usuario add column domicilio varchar(150);
alter table usuario add column telefono varchar(30);
alter table empresa add column domicilio varchar(150);
alter table empresa add column telefono varchar(30);


-- 4) llenar la tabla empresa 
INSERT INTO empresa (nombre, domicilio, telefono, cuit, dominio) VALUES 
('Albocar', '536 nro. 67', '0221 455-8523', '20-24563524-1', 'albocar.com'),
('Vaersa', 'Ate. Brown 876', '011 4457-7778', '30-56225853-4', 'vaersa.com'),
('Goicoechea', 'Pte. Perón 4521', '0224 4522-3652', '30-57788523-5', 'goicoechea.com'),
('CGO', '46 Nro. 1587', '0221 412-5623', '27-24245652-2', 'districgo.com'),
('Belpe', '122 Nro. 4201', '0221 423-2323', '30-45235689-7', 'belpe.com'),
('Distriferr', 'Moreau Nro. 524', '0229 45-5623', '20-58545565-1', 'distriferr.com'),
('Azmotor', '44 esq. 200 Nro. 4522', '0221 452-5262', '30-44215532-5', 'azmotor.com');
select * from empresa;



-- 5) LLENAR TABLA USUARIO Y SUS RELACIONES
-- Juan Barnetche
insert into usuario (token, ayn, password, email, domicilio, telefono) values ('1', 'Barnetche Juan', '12345678', 'juanBarnetche@gmail.com', 'J.B.Justo 123', '0115647852');
-- Miguel Valcaneras
insert into usuario (token, ayn, password, email, domicilio, telefono) values ('2', 'Balcaneras Miguel', '14578963', 'miguelBalcaneras@gmail.com', 'J.B.Justo 124', '5849635784');
-- Zamora Analia
insert into usuario (token, ayn, password, email, domicilio, telefono) values ('3', 'Zamora Analia', 'chanchitofeliz', 'analiaZamora@gmail.com', 'J.B.Justo 125', '0115647857');
select * from usuario;
insert into usuarioXempresa (token, idEmpresa) values
	('1', (select idEmpresa from empresa where nombre = 'Belpe')),
    ('2', (select idEmpresa from empresa where nombre = 'Belpe')),
    ('3', (select idEmpresa from empresa where nombre = 'Belpe'));

-- Maximiliano Moreno
insert into usuario (token, ayn, password, email, domicilio, telefono) values ('4', 'Moreno Maximiliano', '12345678', 'maxiMoreno@gmail.com', 'J.B.Justo 126', '01145689758');
-- Tamara Castro
insert into usuario (token, ayn, password, email, domicilio, telefono) values ('5', 'Castro Tamara', '12345678', 'tamaraCastro@gmail.com', 'J.B.Justo 126', '0115612345');
insert into usuarioXempresa (token, idEmpresa) values
	('4', (select idEmpresa from empresa where nombre = 'CGO')),
    ('5', (select idEmpresa from empresa where nombre = 'CGO'));
-- Suarez Miguel
insert into usuario(token, ayn, password, email, domicilio, telefono) values ('6', 'Miguel Suarez', '12345678', 'miguelSuarez@gmail.com', 'J.B.Justo 127', '01145681548');
insert into usuarioXEmpresa (token, idEmpresa) values ('6', (select idEmpresa from empresa where nombre = 'Azmotor'));
-- Enrique Moreno
insert into usuario(token, ayn, password, email, domicilio, telefono) values ('7', 'Moreno Enrique', '12345678', 'enriqueMoreno@gmail.com', 'Av figueroa Alcorta 1234', '1234573819');
-- Lionel Galo
insert into usuario(token, ayn, password, email, domicilio, telefono) values ('8', 'Galo Lionel', '12345678', 'lionelGalo@gmail.com', 'Av figueroa Alcorta 1237', '123448819');
-- Esperanza Mendez
insert into usuario(token, ayn, password, email, domicilio, telefono) values ('9', 'Mendez Esperanza', '12345678', 'esperanzaMendez@gmail.com', 'Av Trujillo 8999', '123123456');
insert into usuarioXempresa (token, idEmpresa) values 
	('7', (select idEmpresa from empresa where nombre = 'Goicoechea')),
	('8', (select idEmpresa from empresa where nombre = 'Goicoechea')),
	('9', (select idEmpresa from empresa where nombre = 'Goicoechea')),
	('9', (select idEmpresa from empresa where nombre = 'Vaersa'));
-- Maximiliano Gonzalez
insert into usuario(token, ayn, password, email, domicilio, telefono) values ('10', 'Maximiliano Gonzalez', '12345678', 'maxiGonzalez@gmail.com', 'Av figueroa Alcorta 0002', '9124578569');
insert into usuario(token, ayn, password, email, domicilio, telefono) values ('11', 'Perez Martin', '12345678', 'martinPerez@gmail.com', 'Av Trujillo 899', '2215648965');
insert into usuarioxEmpresa (token, idEmpresa) values
	('10', (select idEmpresa from empresa where nombre = 'Albocar')),
	('11', (select idEmpresa from empresa where nombre = 'Albocar'));
select * from usuarioXempresa;
select * from usuario;


-- 6) cambios en las bases de datos
-- a) Lionel trabaja ahora para CGO
update usuarioXempresa set idEmpresa = (select idEmpresa from empresa where nombre = 'CGO') where token = (select token from usuario where ayn = 'Galo Lionel');
-- b) Maxi no trabaja más temporalmente. 
delete from usuarioXempresa where token = (select token from usuario where ayn = 'Maximiliano Gonzalez');
-- c) Albocar compró az motor, por lo que los empleados de esta última pertenecen ahora a Albocar
update usuarioXempresa set idEmpresa = (select idEmpresa from empresa where nombre = 'Albocar') where idEmpresa = (select idEmpresa from empresa where nombre = 'Azmotor');
-- d) hay que cambiar las contraseñas de empleados de Goicochea
CREATE TEMPORARY TABLE goicoechea_tokens AS
SELECT u.token
FROM usuario u
JOIN usuarioXempresa ux ON u.token = ux.token
JOIN empresa e ON ux.idEmpresa = e.idEmpresa
WHERE e.nombre = 'Goicoechea';
UPDATE usuario
SET password = 'new_password'  -- Reemplaza 'new_password' con la nueva contraseña deseada
WHERE token IN (SELECT token FROM goicoechea_tokens);
