-- 1. INSERT
set search_path to pasajeros;
select contacto_id, telefono_id, numero
from telefono
where contacto_id = 8;

insert into telefono(contacto_id, numero)
values (8, '76001122');

select contacto_id, telefono_id, numero
from telefono
where contacto_id = 8;

-- 2. UPDATE (con WHERE)
set search_path to pasajeros;
select i.estudiante_id,
       e.nombres,
       e.apellidos,
       i.gestion_id,
       i.estado,
       to_char(i.fecha_retiro, 'DD-MM-YYYY') as fecha_retiro,
       i.motivo_retiro
from inscripcion i
join estudiante e on e.estudiante_id = i.estudiante_id
where i.estudiante_id = 10 and i.gestion_id = 2;

update inscripcion
set motivo_retiro = 'se mudo de barrio y cambio de colegio'
where estudiante_id = 10 and gestion_id = 2;

select i.estudiante_id,
       e.nombres,
       e.apellidos,
       i.gestion_id,
       i.estado,
       to_char(i.fecha_retiro, 'DD-MM-YYYY') as fecha_retiro,
       i.motivo_retiro
from inscripcion i
join estudiante e on e.estudiante_id = i.estudiante_id
where i.estudiante_id = 10 and i.gestion_id = 2;

-- 3. DELETE (con WHERE)
select telefono_id, contacto_id, numero
from telefono
where contacto_id = 8 and numero = '76001122';

delete from telefono
where contacto_id = 8 and numero = '76001122';

select contacto_id, telefono_id, numero
from telefono
where contacto_id = 8;