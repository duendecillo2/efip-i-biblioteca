/*------------ejercicio 1-------------*/

create procedure CantidadVendida
@idArticulo int,
@FechaInicio date,
@FechaFin date
as
begin
select a.Descripcion, count(iv.cantidad) as CantidadVendida
from Articulo a
inner join ItemVenta iv on a.idArticulo= iv.idArticulo
inner join Venta v on iv.idVenta= v.idVenta where v.Fecha BETWEEN @FechaInicio AND @FechaFin
group by a.Descripcion
end;

EXEC CantidadVendida @idArticulo = 1, @FechaInicio = '2018-01-01', @FechaFin = '2018-10-10';

/*------------ejercicio 2-------------*/
create procedure ClientesPeriodo
@mes int,
@anio int
as
begin
if exists(
	select 1 from Venta v where month(v.Fecha) = @Mes and year(v.Fecha) = @Anio
    )
	begin
		select * from Cliente c
		inner join Venta v on v.Token=c.Token where month(v.Fecha)= @mes and year(v.Fecha)=@anio
	end
else 
	begin
		select 'Sin Clientes' as Cliente;
	end
end;

exec ClientesPeriodo @mes='01', @anio='2019'


/*------------ejercicio 3-------------*/
create procedure Clientes500mil
@anio int
as
begin 
	select c.RazonSocial as [Clientes que compraron +$500mil en un anio] from Cliente c
	inner join Venta v on v.Token = c.Token where year(v.Fecha)=@anio
	end

exec Clientes500mil @anio=2018

/*------------ejercicio 4-------------*/
create procedure CantidadFotos
@imagen  VARBINARY(MAX),
@idArticulo INT
as
begin
	insert into Imagen (idArticulo, Bin, Descripcion) values (@idArticulo, @Imagen, 'Imagen de artículo');
	select a.idArticulo, a.Descripcion, count(im.idImagen) as CantidadFotos from Articulo a
	inner join Imagen im on im.idArticulo=a.idArticulo
	group by a.idArticulo, a.Descripcion
end

exec CantidadFotos @imagen='logos.jpg', @idArticulo=1

/*------------ejercicio 5-------------*/
 create procedure SeccionesSinRubro
 as
 begin
	select s.NombreSeccion from Seccion s
	left join Rubro r on r.idSeccion= s.idSeccion where r.idSeccion is null
	group by s.NombreSeccion
end

exec SeccionesSinRubro


/*------------ejercicio 6-------------*/
 Escriba el SP RankingClientes que devuelva el listado de clientes 
acompañado por la cantidad de compras que ha realizado. En caso de 
haber clientes que nunca compraron devolver 0.

drop procedure RankingClientes
create procedure RankingClientes 
as 
begin
	select c.Token, c.RazonSocial, count(v.idVenta) as CantidadCompras from Cliente c
	left join Venta v on v.Token= c.Token
	group by c.Token, c.RazonSocial
	order by CantidadCompras desc
end

exec RankingClientes

/*------------ejercicio 7-------------*/
create procedure BuenosClientes
@monto int
as
begin
	select c.RazonSocial from Cliente c
	inner join Venta v on v.Token= c.Token
	inner join ItemVenta iv on iv.idVenta= v.idVenta 
	group by c.RazonSocial
	having max(iv.Precio*iv.Cantidad)> @monto
	end;

exec BuenosClientes @monto=1000


CREATE PROCEDURE Bueno
    @monto INT
AS
BEGIN
    -- Obtener los totales por cada venta
    SELECT c.RazonSocial, MAX(iv.TotalVenta) 
    FROM Cliente c
    INNER JOIN Venta v ON v.Token = c.Token
    INNER JOIN (
        SELECT idVenta, SUM(Precio * Cantidad) AS TotalVenta
        FROM ItemVenta
        GROUP BY idVenta
    ) iv ON iv.idVenta = v.idVenta
    GROUP BY c.RazonSocial
    HAVING MAX(iv.TotalVenta) > @monto;
END;

exec Bueno @monto=1000000

create procedure buenosCli
    @monto money
as
begin
    select c.Token, RazonSocial, v.idVenta, sum(Precio) as Total
        into #aux
        from Cliente c join Venta v on c.Token=v.Token join ItemVenta iv on v.idVenta=iv.idVenta
        group by c.Token, RazonSocial, v.idVenta
        having sum(Precio)>@monto
        order by Token, Total DESC

    select Token, RazonSocial, max(Total) as Total
        from #aux
        group by Token, RazonSocial
        order by Token
    drop table #aux
end

exec buenosCli @monto=1000000

use REDVEN
create procedure fotos
	@imagen varbinary,
    @idArticulo int
as
begin
	insert into imagen (idarticulo, bin, descripcion)
    values (@idArticulo, @imagen, 'imagen')
    
    select count(imagen.idImagen) as cantImagen
    from imagen 
    inner join articulo on imagen.idarticulo = articulo.idarticulo
    where articulo.idarticulo = @idArticulo
end

