select
A.idArticulo, Descripcion, promedio = avg(IV.Cantidad)
from ItemVenta IV 
join articulo A on IV.idarticulo = A.idArticulo
group by A.idArticulo, Descripcion 
order by A.idarticulo, descripcion




select
A.idArticulo, Descripcion, promedio = (count(IV.idItem) * 100) /
(select count(IVV.idItem) from ItemVenta IVV)
from ItemVenta IV 
join articulo A on IV.idarticulo = A.idArticulo
group by A.idArticulo, Descripcion 
order by promedio desc

SELECT A.idArticulo, A.Descripcion --, COUNT(A.idArticulo) AS CANTIDAD
FROM Articulo A
WHERE idArticulo NOT IN (SELECT DISTINCT idArticulo FROM itemVenta);

6:16 p.m.
select a.Descripcion from ItemVenta iv
right join Articulo a on a.idArticulo = iv.idArticulo where iv.idArticulo is null

select count(a.idarticulo) from ItemVenta iv right join Articulo a 
on a.idArticulo = iv.idArticulo where iv.idArticulo is null

alter procedure BuenosClietes 
@monto money
as

select distinct c.RazonSocial--, v.idVenta, MontoTotal = Sum(iv.cantidad * iv.precio)
from venta v join itemventa iv on v.idVenta = iv.idVenta
join cliente c on v.token = c.token
group by v.idventa,c.RazonSocial
having @monto < Sum(iv.cantidad * iv.precio)

exec BuenosClietes 1500