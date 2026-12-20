create database holamundo;
show databases;
use holamundo;
create table animales (
	id int,
	tipo varchar(255),
    estado varchar(255),
    PRIMARY KEY (id)
);

-- insert into animales (tipo, estado) values ('chanchito', 'feliz');
-- esta linea no será ejecutada


-- De esta manera podemos modificar una tabla que ya hemos creado
alter table animales modify column id int auto_increment;

show create table animales;

CREATE TABLE `animales` (
  `id` int NOT NULL AUTO_INCREMENT,
  `tipo` varchar(255) DEFAULT NULL,
  `estado` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`)
);

insert into animales (tipo, estado) values ('chanchito', 'feliz');
insert into animales (tipo, estado) values ('dragon', 'feliz');
insert into animales (tipo, estado) values ('felipe', 'triste');

select * from animales;
select * from animales where id = 1;
select * from animales where estado = 'feliz' AND tipo = 'felipe';

update animales set estado = 'feliz' where id = 4;

select * from animales;

delete from animales where estado = 'feliz' and id = 1;

update animales set estado = 'triste' where tipo = 'dragon';
-- esto también arroja error 1175.

create table user (
	id int not null auto_increment,
    name varchar(50) not null,
    edad int not null,
    email varchar(100) not null, 
    primary key (id)
);

INSERT INTO user (name, edad, email) values ('Oscar', 25, 'oscar@gmail.com');
INSERT INTO user (name, edad, email) values ('Jan', 5, 'jan@gmail.com');
INSERT INTO user (name, edad, email) values ('Eze', 17, 'eze@gmail.com');
INSERT INTO user (name, edad, email) values ('osval', 27, 'osval@gmail.com');

select * from user;
select * from user limit 1;
select * from user where edad > 15;
select * from user where edad >= 5;
select * from user where edad = 27 and email = 'osval@gmail.com';
select * from user where edad > 20 or email = 'osval@gmail.com';
select * from user where email != 'osval@gmail.com';
select * from user where edad between 15 and 30;
select * from user where email like '%gmail%';
select * from user where email like '%gmail';
select * from user where email like '%gmail.com';
select * from user where email like 'oscar%';

select * from user order by edad asc;
select * from user order by edad desc;

select max(edad) as mayor from user;
select min(edad) as menor from user;

select id, name as nombre from user;
select id, name as chanchito from user;


create table products (
	id int not null auto_increment,
    name varchar(50) not null,
    created_by int not null,
    marca varchar(50) not null,
    primary key(id),
    foreign key(created_by) references user(id)
);

rename table products to product;
select * from product;
insert into product (name, created_by, marca)
values
	('ipad', 1, 'apple'),
    ('iphone', 1, 'apple'),
    ('watch', 2, 'apple'),
    ('macbook', 1, 'apple'),
    ('imac', 3, 'apple'),
    ('ipad mini', 2, 'apple');

select * from product;
-- left join
select u.id, u.email, p.name from user u 
left join product p on u.id = p.created_by;
-- right join
select u.id, u.email, p.name from user u 
right join product p on u.id = p.created_by;
-- inner join
select u.id, u.email, p.name from user u inner join product p on u.id = p.created_by;
-- cross join: no necesitamos especificarle el campo en el cual se conectan ambas tablas.
select u.id, u.name, p.id, p.name from user u cross join product p;
-- group by
select count(id), marca from product group by marca;


select count(p.id), u.name from product p 
left join user u on u.id = p.created_by 
group by p.created_by;

-- having
select count(p.id), u.name from product p 
left join user u on u.id = p.created_by 
group by p.created_by
having count(p.id) >= 2;

-- eliminar tablas
drop table product;