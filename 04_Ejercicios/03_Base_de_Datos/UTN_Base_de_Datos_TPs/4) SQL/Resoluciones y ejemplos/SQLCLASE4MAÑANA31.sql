select listacampos from tabla o tablas 

select Codigo,Descripcion from articulo

select codigo, descripcion from articulo 
where stock > 0 and stock < 5

select * from articulo 
where stock between 0 and 5

select * from articulo 
where descripcion like '%PLASTICA%'

select * from venta
select * from venta where year(fecha) = 2018
				and month(fecha) = 11
				and day(fecha) = 20
select * from venta where DATEDIFF(y,fecha,getdate()) = 8
select token, idEmpresa, 
años = DATEDIFF(yy,fecha,getdate()) ,
dias = DATEDIFF(d,fecha,getdate()),
relacion = DATEDIFF(d,fecha,getdate()) 
/ DATEDIFF(yy,fecha,getdate()) from venta
where DATEDIFF(d,fecha,getdate()) 
/ DATEDIFF(yy,fecha,getdate()) 
in (343,250,400)

select count(*) from rubro where NombreRubro like 'A%'
sum()
avg()
max()
min()

select fecha as fechita, cantidad = count(*),
fechaprom = sum(idEmpresa) from venta
group by fecha

select idrubro as codigRubro, 
cantidad = avg(stock) from articulo 
where descripcion like 'A%'
group by idrubro 
having avg(stock) > 50
order by cantidad desc 

select S.NombreSeccion, R.NombreRubro, A.descripcion
from seccion S,rubro R,articulo A 
where S.idSeccion = R.idSeccion and
R.idRubro = A.idRubro

select S.NombreSeccion, CantidadRubros = count(R.idRubro),
R.NombreRubro, CantidadArt = count(A.descripcion)
from seccion S,rubro R,articulo A 
where S.idSeccion = R.idSeccion and
R.idRubro = A.idRubro
group by S.NombreSeccion, R.NombreRubro

select S.NombreSeccion from Seccion S inner join Rubro R 
			on S.idSeccion = R.idSeccion

select * from Seccion S left join Rubro R 
			on S.idSeccion = R.idSeccion

select * from Seccion S right join Rubro R 
			on S.idSeccion = R.idSeccion

select DISTINCT(S.NombreSeccion) 
from Seccion S inner join Rubro R 
			on S.idSeccion = R.idSeccion

