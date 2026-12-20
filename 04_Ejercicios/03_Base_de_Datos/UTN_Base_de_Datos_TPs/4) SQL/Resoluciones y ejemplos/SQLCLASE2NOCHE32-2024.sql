SELECT listado de campos FROM  tablas

select Token, Fecha from venta V
select V.Token, V.Fecha from venta V
select V.Token, year(V.Fecha) as Año 
from venta V
select V.Token, Año = year(V.Fecha) 
from venta V
select V.Token, Calculo = year(Fecha) + 1000 
from venta V
select V.Token, Año = year(V.Fecha) 
from venta V where year(V.Fecha) = 2018
year() month() day() 
datediff(paso,fechaINI,fechaFIN)
paso = d, MM,yyyy
select token
from venta 
where datediff(d,fecha,getdate()) >2000

select token, fecha from venta
where datediff(d,fecha,getdate()) 
between 2000 and 2100

select descripcion from articulo
select * from articulo
where descripcion like 'BALDE%'
select descripcion from articulo
where descripcion like '%BALDE%'

select * from articulo
where codigo not in (str(205),str(210),str(235),'206')

select idRubro,count(idArticulo) as cantidad
from articulo
group by idRubro

select idRubro,count(idArticulo) as cantidad
from articulo
group by idRubro
having count(idArticulo) > 10
count() contar
sum() sumar
avg() promedio
max() maximo
min() minimo 

select A.Descripcion, R.NombreRubro
from articulo A, rubro R
where A.idRubro = R.idRubro

select A.Descripcion, R.NombreRubro
from Articulo A join Rubro R 
on A.idRubro = R.idRubro
join Seccion S on R.idSeccion = S.idSeccion

select C.RazonSocial,
Count(A.idarticulo) as cantidad   
from articulo A join ItemVenta IV 
on A.idArticulo = IV.idArticulo
join Venta V on IV.idVenta = V.idVenta
join Cliente C on V.Token = C.Token 
where C.RazonSocial like '%Garcia%'
group by C.RazonSocial
order by C.RazonSocial asc
join
inner join
left join
right join

select distinct C.RazonSocial from Cliente C
