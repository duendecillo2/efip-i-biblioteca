create database S32;

drop database S32;
use S32;
create table Articulo 
(idArticulo int not null identity primary key,
descripcion varchar(100) not null, precioU money not null default(0))

alter table Articulo drop column PrecioU;

alter table Articulo add fechaModificacion date null;

drop table Articulo;

--insert into Tabla (campos) values(valores)

insert into Articulo (Descripcion, precioU, fechaModificacion) 
		values('Jamon crudo',100.00,'23/05/2023')

		insert into Articulo 
		values('Queso cremoso',50.00,'23/05/2023')

-- select campos from tabla
select * from Articulo where idArticulo > 2 and precioU > 1000
begin tran

update Articulo set PrecioU = 400, Descripcion = 'Queso cuartirolo' where idArticulo = 3

delete from Articulo where idArticulo = 3

select * from Articulo
rollback tran
select * from Articulo



