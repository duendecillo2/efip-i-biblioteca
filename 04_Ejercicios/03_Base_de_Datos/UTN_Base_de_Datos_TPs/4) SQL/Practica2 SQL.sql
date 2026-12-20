/* Práctica 2 */
use practica2;
insert into Cliente(Token, Apellido, Nombre, Domicilio, Telefono, DNI, CUIT, IDTipolva, NombreUsuario, Password)values
	(1, 'Cruz', 'Bernardo', 'San Salvador de Luján 2332', '1141992313', '43257891','20-43257891-6', '1', 'buenardocruz', '11223344'),
    (2,'Cruz','Eliana', 'San Salvador de Luján 2332', '1141415795', '41590223','20-41590223-6', '2', 'eli2203', '21312312'),
    (3,'Torrico', 'Juan Pablo', '1 entre 48 y 49', '2213428694', '39999020', '17399990205', '1', 'juampitorrico', '4002939'),
    (4, 'Martinez', 'Lisandro', 'Av. San Martín 3400', '1557654522', '37820991', '15-37820991-4', '3', 'licha25', '2300421');

insert into Cliente(Token, Apellido, Nombre, Domicilio, Telefono, DNI, IDTipolva, NombreUsuario, Password)values
	(5, 'Fernandez', 'Juan Pablo', '7 entre 48 y 49', '2214135233', '42442433','2', 'juanpfernandez', '412442');
 
insert into tipodelva(IDTipolva, Descripcion, LetraImpresoraFiscal)values
	(1,'Responsable Inscripto', 'A'),
    (2,'Responsable Inscripto', 'B'),
    (3,'Responsable No Inscripto','C');

insert into articulo(idArticulo, idRubro, codigo, descripcion, precio, stock, fechatecnica)values
	(123, 1, 33223, 'Lata Pepsi', 720.65, 1000, '2024-04-27'),
    (234, 2, 12231, 'PS5', 974999.99, 50, '2023-10-30'),
    (345, 2, 22212, 'PS4', 479999.99, 100, '2018-04-20'),
    (456, 3, 31453, 'Cable unipolar', 32000, 20, '2023-05-23'),
    (567, 3, 43112, 'Unipolar flexible', 27300, 30, '2024-01-20');
insert into rubro(idRubro, idSeccion, nombrerubro)values
	(1, 10, 'Rubro P'),
    (2, 20, 'Rubro S'),
    (3, 30, 'Rubro E');
insert into seccion(idSeccion, idEmpresa, nombreseccion)values
	(10, 100, 'Seccion P'),
    (20, 200, 'Seccion S'),
    (30, 300, 'Seccion E'),
    (40, 100, 'Seccion N');
insert into empresa(idEmpresa, RazonSocial, CUIT, Dominio)values
	(100, 'PEPSICO DE ARGENTINA S.R.L.', '30-53764771-6', 'PepsiCo'),
    (200, 'Sony Music Entertainment España, S.L.', '23-5321471-4','Sony'),
    (300, 'CABLES EPUYEN S.R.L.','30-67826519-1','Epuyen');
insert into itemventa(idVenta,idArticulo, cantidad, precio)values
	(51308, 123, 2, (720.65*2)),
    (4124, 234, 1, 974999.99),
    (124135, 123, 1, 720.65),
    (153153, 234, 1, 974999.99),
    (5135, 345, 2, (479999.99*2)),
    (2142, 123, 4, (720.65*4)),
    (51218, 345, 1, 479999.99);
insert into venta(idVenta, token, idEmpresa, fecha)values
	(51308, 1, 100, '2024-04-30'),
    (4124, 2, 200, '2023-12-23'),
    (124135, 3, 100, '2024-05-3'),
    (153153, 4, 200, '2024-06-22'),
    (5135, 2, 200, '2019-04-20'),
    (2142, 3, 100, '2019-05-24'),
    (51218, 4, 100, '2024-04-24');
insert into usuario(usertoken, ayn)values
	(1, 'Juan Pablo Torrico'),
	(2, 'Lisandro Martinez'),
	(3, 'Bernardo Cruz');
insert into usuarioxempresa(idEmpresa, usertoken)values
	(100, 1),
    (200, 1),
    (300, 2),
    (300, 3),
    (200, 3);

/* 1 */
select * from cliente;

/* 2 */
select apellido, nombre from cliente order by apellido desc;

/* 3 */
select IDTipolva, count(IDTipolva) as CANTIDAD from cliente group by IDTipolva;

/* 4 */
select * from cliente where Apellido='Martinez';

/* 5 */
select Nombre, count(nombre) as Cantidad from cliente group by nombre order by cantidad desc;

/* 6 */
select a.descripcion as Nombre, count(iv.idArticulo) as VecesVendida from articulo as a 
inner join itemVenta as iv on iv.IDArticulo = a.IDArticulo
inner join Venta as v on v.IDVenta = iv.IDVenta
where year(v.fecha)=year(current_date()) group by Nombre;

/* 7 */
select apellido, nombre, dni from cliente where cuit is NULL order by dni asc;

/* 8 */
select c.apellido, c.nombre, c.cuit, c.IDTipolva, iva.descripcion from cliente as c
inner join tipodelva as iva on iva.IDTipolva=c.IDTipolva
where iva.descripcion='Responsable Inscripto' and c.cuit not like '__-________-_' or c.cuit is NULL
group by c.apellido, c.nombre, c.cuit, c.IDTipolva, iva.descripcion;

/* 9 */
select a.descripcion, a.codigo, avg(iv.cantidad) as promedio from articulo as a
inner join itemventa as iv on iv.idArticulo=a.idArticulo
group by a.descripcion, a.codigo;

/* 10 */
select count(a.idArticulo) as CantArticulos, s.nombreseccion as NombreSeccion, e.dominio as NombreEmpresa from articulo as a 
inner join rubro as r on r.idRubro=a.idRubro
inner join seccion as s on s.idSeccion=r.idSeccion
inner join empresa as e on e.idEmpresa=s.idEmpresa
group by NombreSeccion, NombreEmpresa order by CantArticulos desc;

/* 11 */
select e.dominio as Empresa, a.descripcion as Producto, sum(iv.precio) as MontoTotal from empresa as e
inner join venta as v on e.idEmpresa=v.idEmpresa
inner join itemventa as iv on v.idVenta=iv.idVenta
inner join articulo as a on iv.idArticulo=a.idArticulo
where year(v.fecha)=year(current_date())
group by Empresa, Producto order by MontoTotal desc;

/* 12 */
select descripcion as Nombre, Precio from articulo
where descripcion like '%unipolar%'
group by Nombre, Precio order by Precio desc;

/* 13 */
select e.dominio as NombreEmpresa, a.descripcion as NombreArticulo, a.precio as Precio from articulo as a
inner join rubro as r on a.idRubro=r.idRubro
inner join seccion as s on r.idSeccion=s.idSeccion
inner join empresa as e on s.idEmpresa=e.idEmpresa
group by NombreEmpresa, NombreArticulo, Precio;

/* 14 */
select u.ayn as ApellidoNombre, count(uxe.usertoken) as CantEmpRegis from usuario as u
inner join usuarioxempresa as uxe on u.UserToken=uxe.UserToken
group by ApellidoNombre
having CantEmpRegis > 1;

/* 15 */
select a.descripcion as ArticuloNoVendido from articulo as a
left join itemventa as iv on a.idArticulo=iv.idArticulo
where iv.idArticulo is null
group by ArticuloNoVendido;

select count(a.idArticulo) as CantNoVendidos from articulo as a
left join itemventa as iv on a.idArticulo=iv.idArticulo
where iv.idArticulo is null;

/* 16 */
select sum(iv.precio) as TotalVendido, month(v.fecha) as Mes, e.dominio as Empresa from venta as v
inner join itemventa as iv on v.idVenta=iv.idVenta
inner join empresa as e on v.idEmpresa=e.idEmpresa
where year(v.fecha)=2019
group by Mes, Empresa;

/* 17 */
SELECT DAY(Venta.Fecha) AS NumeroDia, MONTH(Venta.Fecha) AS Mes, DAYNAME(Venta.Fecha) AS DiaSemana, COUNT(*) AS NumeroDeVentas FROM Venta
GROUP BY NumeroDia, Mes, DiaSemana ORDER BY NumeroDia;

