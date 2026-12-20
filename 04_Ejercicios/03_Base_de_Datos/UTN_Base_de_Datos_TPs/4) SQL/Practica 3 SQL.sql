/* 1 */
delimiter //
create procedure ejercicio1 (in idArt int, fecha1 date, fecha2 date)
begin
	select sum(iv.cantidad) as CantidadVendida from itemventa as iv
    inner join venta as v on v.idVenta=iv.idVenta
    where (v.Fecha between fecha1 and fecha2) and iv.idArticulo=idArt;
end //

call ejercicio1(123,'2024-03-10','2024-06-10');

/* 2 */
delimiter //
create procedure ejercicio2(in mes int, anio int)
begin
	declare cont_cli int;
    select count(token) into cont_cli from venta
	where month(fecha) = mes and year(fecha)= anio;
    if cont_cli=0 then
		select 'SIN CLIENTES';
	else
		select c.*, count(v.idVenta) as CantidadCompras, v.Fecha from cliente as c
		inner join venta as v on c.Token=v.Token
		where year(v.fecha)=anio and month(v.fecha)=mes
		group by c.token, v.fecha;
    end if;
end //
call ejercicio2(4,2024); 

/* 3 */
DELIMITER //
CREATE PROCEDURE ejercicio3(IN anio int)
BEGIN
	select c.*, sum(iv.precio) as TotalGastado from cliente as c
    inner join venta as v on c.token=v.token
    inner join itemventa as iv on v.idVenta=iv.idVenta
    where year(v.fecha)=anio
    group by c.token
    having TotalGastado>500000;
END //
CALL ejercicio3(2024);

/* 4 */
DELIMITER //
CREATE PROCEDURE ejercicio4(IN idImg int, idProd int)
BEGIN
	select idImagen into idArticulo from imagen 
    where idImagen=idImg and idArticulo=idProd;
END //
CALL ejercicio4(1,2);

/* 5 */
DELIMITER //
CREATE PROCEDURE ejercicio5()
BEGIN
	select s.* from seccion as s
    inner join rubro as r on s.idSeccion=r.idSeccion
	where r.idSeccion is null
    group by s.idSeccion;
END //
CALL ejercicio5;

/* 6 */
DELIMITER //
CREATE PROCEDURE ejercicio6()
BEGIN
	select c.apellido, c.nombre, c.token, count(v.Token) as CantidadCompras from cliente as c
    inner join venta as v on c.Token=v.Token
    group by c.apellido, c.nombre, c.token order by CantidadCompras desc;
    if c.token!=v.token then
		select 0 as CantidadCompras;
	else
		select count(v.Token) as CantidadCompras;
	end if;
END //
CALL ejercicio6;

/* 7 */
DELIMITER //
CREATE PROCEDURE ejercicio7(in monto float)
BEGIN
	select c.*, sum(iv.precio) as TotalGastado from cliente as c
    inner join venta as v on c.Token=v.Token
    inner join itemventa as iv on v.idVenta=iv.idVenta
    group by c.token
    having TotalGastado>monto;
END //
CALL ejercicio7(1000000);

