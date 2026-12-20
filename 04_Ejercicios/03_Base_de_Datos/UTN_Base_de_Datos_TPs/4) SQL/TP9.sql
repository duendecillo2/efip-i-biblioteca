/*-----ejercicio 1------*/
use REDVEN
select * from Cliente

/*-----ejercicio 2------*/
select Apellido, Nombre from Cliente order by desc

/*-------ejercicio 3---------*/

use REDVEN
SELECT TipoDeIva.Descripcion AS TipoIva, COUNT(Cliente.Token) AS CantidadClientes
FROM Cliente
JOIN TipoDeIva ON Cliente.IDTipoIva = TipoDeIva.IDTipoIva
GROUP BY TipoDeIva.Descripcion;

/*-------ejercicio 4---------*/
select * from Cliente where Apellido='Martinez'

/*-------ejercicio 5---------*/
select RazonSocial, COUNT(*)as CantidadClientes 
from Cliente
GROUP BY RazonSocial
Having count(*) > 1;


/*-------ejercicio 6---------*/
select a.Descripcion as Producto,
count(iv.idArticulo) as [Veces Vendido]
from ItemVenta iv
join Articulo a on iv.idArticulo = a.idArticulo
join Venta v on iv.idVenta = v.idVenta
where year(v.Fecha) = year('2019')
group by a.Descripcion
order by [Veces Vendido] desc

/*-------ejercicio 7---------*/
select RazonSocial, DNI from Cliente where CUIT is NULL
order by DNI asc

/*-------ejercicio 8---------*/
select * from Cliente where idTipoIva=1 and (CUIT is null or CUIT='')
/*---duda: se puede utilizar el id ya conociendo su numero o hay que buscarlo por descripcion?----*/

/*-------ejercicio 9---------*/
/*select a.idArticulo, a.Descripcion, count(iv.cantidad) as PromedioVendido
from Articulo a
inner join ItemVenta iv on iv.idArticulo= a.idArticulo
group by a.idArticulo, a.Descripcion
order by PromedioVendido desc*/
use REDVEN
select a.Codigo, a.Descripcion, count(iv.idArticulo) as CantidadVecesVendido, 
count(iv.idArticulo) * 1.0 / (select count(*) from Venta) as PromedioRespectoTotal
from Articulo a
join ItemVenta iv on a.idArticulo = iv.idArticulo
group by a.Codigo, a.Descripcion
order by PromedioRespectoTotal desc;


/*-------ejercicio 10---------*/

select e.RazonSocial, s.NombreSeccion, count(a.idArticulo) as CantidadArticulos
from Empresa e
inner join Seccion s on e.idEmrpesa=s.idEmpresa
inner join Rubro r on s.idSeccion=r.idSeccion
inner join Articulo a on r.idRubro=a.idRubro
group by e.RazonSocial, s.NombreSeccion
order by e.RazonSocial, s.NombreSeccion asc

/*-------ejercicio 11---------*/
use redven
select e.RazonSocial, sum(iv.Precio) as MontoVendido
from Empresa e
inner join Seccion s on e.idEmrpesa=s.idEmpresa
inner join Rubro r on s.idSeccion=r.idSeccion
inner join Articulo a on r.idRubro=a.idRubro
inner join ItemVenta iv on a.idArticulo=iv.idArticulo
inner join Venta v on iv.idVenta = v.idVenta where year(v.Fecha)='2019'
group by e.RazonSocial


/*-------ejercicio 12---------*/

select a.Descripcion, a.Precio from Articulo a where a.Descripcion like '%unipolar%' 


/*-------ejercicio 13---------*/
Generar la consulta que emita la lista de precios más completa de cada empresa.

select a.Precio


/*-------ejercicio 14---------*/
select u.AyN, count(uxe.idEmpresa) as CantidadEmpresas from Usuario u
inner join UsuarioXEmpresa uxe on uxe.UserToken= u.UserToken
inner join Empresa e on e.idEmrpesa= uxe.idEmpresa 
group by u.AyN
Having count(uxe.idEmpresa) >1 


/*-------ejercicio 15---------*/
select a.Descripcion from ItemVenta iv
right join Articulo a on a.idArticulo = iv.idArticulo where iv.idArticulo is null

/*-------ejercicio 16---------*/
select e.RazonSocial, month(v.Fecha) as Mes, sum(iv.precio) as MontoTotal
from Empresa e
inner join Seccion s on e.idEmrpesa=s.idEmpresa
inner join Rubro r on s.idSeccion=r.idSeccion
inner join Articulo a on r.idRubro=a.idRubro
inner join ItemVenta iv on a.idArticulo=iv.idArticulo
inner join Venta v on iv.idVenta = v.idVenta where year(v.Fecha)='2019'
group by e.RazonSocial, month(v.Fecha)


/*-------ejercicio 17---------*/
select count(v.idVenta) as Cantidad ,  datepart(dw, v.Fecha) as DiaSemana from Venta v
group by datepart(dw, v.Fecha)
order by datepart(dw, v.Fecha) asc





