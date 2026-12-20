-- TURNO MAÑANA
STORE PROCEDURE 

CREATE PROCEDURE Nombre 
Listado de parametro
as

alter procedure ArticuloMasVendido
@año int
as

IF (
(SELECT COUNT(idVenta) 
from venta where year(fecha) = @año) > 0 
)
begin 
select TOP 1 A.idArticulo, A.Descripcion, 
Cantidad = count(A.idArticulo),
case when (count(A.idArticulo)> 500) 
then 'META CUMPLIDA' else 'META INCUMPLIDA' end
from venta V join itemventa IV on v.idVenta = IV.idVenta
join Articulo A on IV.idArticulo = A.idArticulo
where year(V.Fecha) = @año
group by A.idArticulo, A.Descripcion
order by Cantidad desc 
end
else
begin 
select 'NO EXISTEN VENTAS EN EL AÑO INDICADO'
end
Exec ArticuloMasVendido 2017;


