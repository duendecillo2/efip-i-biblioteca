SELECT * from cliente 

select razonsocial, 
case when (CUIT is not null) then 
CUIT else 'NO TIENE' end
from cliente