CREATE DATABASE BD2024NOCHE;

CREATE TABLE ALUMNOS 
(idAlum int identity primary key not null,
AyN varchar(30) not null,
Direccion varchar(50) null,
Telefono varchar(25) null,
EMail varchar(60) null)

INSERT INTO ALUMNOS 
(AyN, Direccion, Telefono) 
values('Juan','60 y 124','666-3322')

insert into alumnos values('Martin','55 y 9',null, null)

insert into mascotas values('Polka',1)
insert into mascotas values('Coco',1)
insert into mascotas values('Pichico',3)

update mascotas set idAlum = 2 where idMascota = 3

insert into mascotas values('Mora',3)

delete from mascotas where idMascota = 7

alter table mascotas add idRaza int null

alter table mascotas drop column idRaza

select lista de campos from tabla where condicion

select AyN,direccion as domicilio, Factor = idAlum * 5
from alumnos where idAlum > 1 and idAlum < 3

select AyN,direccion as domicilio, Factor = idAlum * 5
from alumnos where idAlum between 2 and 10

alter table mascotas add cumple date null
update mascotas set cumple = '01/08/2023' where idMascota = 1
update mascotas set cumple = '9/01/2024' where idMascota = 2
update mascotas set cumple = '12/08/2020' where idMascota = 4

select * from mascotas 
where cumple between '01/01/2022' and getdate()