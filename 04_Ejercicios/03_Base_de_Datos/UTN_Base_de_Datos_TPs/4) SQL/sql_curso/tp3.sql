/* 1) Cree el SP (Stored Procedure), que recibiendo un artículo determinado
y un par de fechas, devuelva la cantidad que se han vendido de dicho 
producto en el período conformado por las fechas recibidas*/
delimiter //
create procedure ejercicio1 (
	in idArt int, 
    in fecha1 date,
    in fecha2 date,
    out cantidadvendida int
)
begin
	select sum(iv.cantidad) into cantidadvendida
    from itemventa as iv
    inner join venta v on v.idVenta = iv.idVenta
    where v.fecha between fecha1 and fecha2 and iv.idArticulo = idArt;
end //
CALL ejercicio1(123, '2024-03-10', '2024-06-10', @CantidadVendida);
SELECT @CantidadVendida;



/* 2) Cree el SP, en la que recibiendo un mes y año, devuelva el listado 
clientes que compraron en ese período. En caso de no haber ningún 
cliente, que devuelva la leyenda SIN CLIENTES.*/
delimiter //
create procedure ejercicio2(in mes int, anio int)
begin
	declare cont_cli int;
    
    select count(token) into cont_cli from venta
    where month(fecha) = mes and year(fecha) = anio;
    if cont_cli = 0 then
		select 'SIN CLIENTES';
	else
		select c.*, count(v.idventa) CantidadCompras from Cliente c
        inner join venta v on c.Token = v.Token
        where year(v.fecha) = anio and month(v.fecha)=mes
        group by c.token;
	end if;
end //
call ejercicio2(4,2024);


/* 3)Crear el SP que devuelva los Clientes que han comprado más de 
$500000 en un año que se recibe por parámetro.*/
delimiter //
create procedure ClientesComprasMayorA(in anio int)
begin
	select c.Apellido, c.Nombre, c.DNI, sum(iv.precio * iv.Cantidad) as totalComprado from Cliente c
	join Venta v on c.Token = v.Token
	join itemventa iv on v.idVenta = iv.idVenta
	where year(v.Fecha) = anio
	group by c.Token
	having totalComprado > 500000;
end //



/* 4) Se requiere la creación de un SP que reciba una imagen como 
parámetro, la inserte a un producto que se recibe como parámetro, y 
luego devuelva la cantidad de fotos que tiene registrado el artículo 
correspondiente.*/
delimiter //
create procedure ejercicio4(in idImg int, idProd int)
begin
	select idImagen into idArticulo from imagen
    where idImagen=idImg and idArticulo=idProd;
end //



/* 5)  Cree un SP que devuelva las secciones que no tienen rubros asociados*/
delimiter //
create procedure ejercicio5()
begin
	select s.NombreSeccion from seccion s
    left join Rubro r on s.idSeccion = r.idSeccion where r.idRubro is null;
end //
call ejercicio5();


/* 6)  Escriba el SP RankingClientes que devuelva el listado de clientes 
acompañado por la cantidad de compras que ha realizado. En caso de 
haber clientes que nunca compraron devolver 0*/
delimiter //
create procedure ejercicio6()
begin
	select c.Apellido, c.Nombre, c.DNI, count(v.idVenta) as cantCompras from Cliente c 
    left join Venta v on c.Token = v.Token
    group by c.Token
    order by cantCompras desc;
end //
call ejercicio6();



/* 7) Crear el SP BuenosClientes que reciba un monto determinado, y 
devuelva el listado de clientes que superan el monto en al menos una 
compra*/
delimiter //
create procedure ejercicio7(in monto float)
begin 
	select c.Apellido, c.Nombre, sum(iv.Precio) as totalGastado from cliente c
    inner join venta v on c.Token=v.Token
    inner join itemventa iv on v.idVenta=iv.idVenta
    group by c.token
    having totalGastado>monto;
end //
call ejercicio7(90)    