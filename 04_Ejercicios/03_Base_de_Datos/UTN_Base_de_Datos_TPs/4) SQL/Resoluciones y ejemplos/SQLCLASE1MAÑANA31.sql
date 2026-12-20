create database S31;

use S31;

create table Articulo 
(idArticulo int identity primary key not null,
descripcion varchar(100) not null,
precioU money not null default(0))

drop table Articulo

alter table Articulo add iva decimal(4,2) null

alter table Articulo drop column iva

create table Factura (numero int identity not null primary key,
fecha date not null default(getdate()),
idCliente int not null, Total money not null)

create table Item (idItem int identity not null primary key,
			numero int not null, idArticulo int not null, 
			PrecioUnitario money not null, Cantidad decimal(6,2) not null)

insert into Cliente (Apellido, Nombre, DNI, Mascota) 
			Values('Amoretti', 'Maxi', 22222222,'Polka')
insert into Cliente (Apellido, Nombre, DNI)
			Values('Sanchez', 'Juan', 22445566)

insert into Cliente values('Montero','Juan Pablo', 57777666,'Marucha','Calle 50 Nro. 1355')

select * from Cliente

alter table Cliente add domicilio varchar(100) null

update Cliente set domicilio = 'Calle 60 Nro. 334' where idCliente = 2

update Cliente set domicilio = 'Calle 50 Nro. 1245' where idCliente = 3

delete from Cliente where idCliente = 3

select * from Cliente where Mascota is null

select Apellido, Nombre from Cliente where Mascota is null

select ApellidoYNombre = Apellido + ' ' + Nombre from Cliente

select * from cliente
Select * from articulo
select * from factura
select * from item

select Apellido, Nombre from Cliente where DNI between 111111 and 33333333

select * from Articulo where Descripcion like '_a%'

select * from Cliente where idCliente in (1,2,3)
select * from Cliente where idCliente in (select idCliente from factura)

select Mascota, Cantidad = Count(*) from Cliente
group by Mascota
sum()
avg()
Max()
Min()

select Mascota, Cantidad = Count(*) from Cliente 
group by Mascota
having Count(*) >1
order by Cantidad asc