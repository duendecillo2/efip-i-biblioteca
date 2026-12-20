ALTER procedure listaclientes
@patron varchar(50)
as

if ((select count(token) from cliente 
	where razonsocial like '%' + @patron + '%') = 0)
	begin
	SELECT 'NO HAY COINCIDENCIAS'
	end
	else
	begin
		select * from cliente 
		where razonsocial like '%' + @patron + '%'
end

Exec listaclientes 'SIMONETTISSSSS';

