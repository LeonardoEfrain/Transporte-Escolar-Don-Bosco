-- 1. estudiantes activos por nivel en la gestion 2026
set search_path to pasajeros;
select n.nombre as nivel, count(*) as estudiantes
from estudiante e
join inscripcion i on i.estudiante_id = e.estudiante_id
join gestion g on g.gestion_id = i.gestion_id and g.anio = 2026
join curso c on c.curso_id = i.curso_id
join nivel n on n.nivel_id = c.nivel_id
where i.estado = 'activo'
group by n.nivel_id, n.nombre
order by n.nombre;

-- 2. edad calculada de cada estudiante activo
set search_path to pasajeros;
select e.nombres || ' ' || e.apellidos as estudiante,
       to_char(e.fecha_nacimiento, 'DD-MM-YYYY') as fecha_nacimiento,
       extract(year from age(current_date, e.fecha_nacimiento))::int as edad
from estudiante e
join inscripcion i on i.estudiante_id = e.estudiante_id
join gestion g on g.gestion_id = i.gestion_id and g.anio = 2026
where i.estado = 'activo'
order by e.fecha_nacimiento;

-- 3. curso y profesora de cada estudiante en 2026
set search_path to pasajeros;
select e.nombres || ' ' || e.apellidos as estudiante,
       n.nombre as nivel,
       c.nombre as curso,
       cg.nombre_profesora
from inscripcion i
join gestion g on g.gestion_id = i.gestion_id and g.anio = 2026
join estudiante e on e.estudiante_id = i.estudiante_id
join curso c on c.curso_id = i.curso_id
join nivel n on n.nivel_id = c.nivel_id
left join curso_gestion cg on cg.curso_id = i.curso_id and cg.gestion_id = i.gestion_id
order by n.nivel_id, c.nombre, estudiante;

-- 4. estudiantes con mas de una gestion inscrita y su recorrido
set search_path to pasajeros;
select e.nombres || ' ' || e.apellidos as estudiante,
       string_agg(c.nombre || ' (' || g.anio || ')', ', ' order by g.anio) as recorrido
from inscripcion i
join estudiante e on e.estudiante_id = i.estudiante_id
join curso c on c.curso_id = i.curso_id
join gestion g on g.gestion_id = i.gestion_id
group by e.estudiante_id, e.nombres, e.apellidos
having count(*) > 1
order by estudiante;

-- 5. cuantos telefonos tiene cada contacto
set search_path to pasajeros;
select c.nombres || ' ' || c.apellidos as contacto,
       count(t.telefono_id) as telefonos
from contacto c
left join telefono t on t.contacto_id = c.contacto_id
group by c.contacto_id, c.nombres, c.apellidos
order by telefonos desc, contacto;

-- 6. contactos sin ningun telefono
set search_path to pasajeros;
select c.contacto_id, c.nombres, c.apellidos
from contacto c
left join telefono t on t.contacto_id = c.contacto_id
where t.telefono_id is null
order by c.contacto_id;

-- 7. apoderados con mas de un hijo en el servicio
set search_path to pasajeros;
select c.nombres || ' ' || c.apellidos as apoderado,
       count(*) as hijos
from contacto_estudiante ce
join contacto c on c.contacto_id = ce.contacto_id
join inscripcion i on i.estudiante_id = ce.estudiante_id
join gestion g on g.gestion_id = i.gestion_id and g.anio = 2026
where ce.es_apoderado
  and i.estado = 'activo'
group by c.contacto_id, c.nombres, c.apellidos
having count(*) > 1
order by hijos desc, apoderado;

-- 8. a quien llamar y en que orden, con sus telefonos (estudiante 4)
set search_path to pasajeros;
select ce.orden_llamada,
       ce.parentesco,
       c.nombres || ' ' || c.apellidos as contacto,
       t.numero
from contacto_estudiante ce
join contacto c on c.contacto_id = ce.contacto_id
left join telefono t on t.contacto_id = c.contacto_id
where ce.estudiante_id = 4
order by ce.orden_llamada, t.numero;

-- 9. estudiantes retirados con el contacto para volver a llamarlos
set search_path to pasajeros;
select e.nombres || ' ' || e.apellidos as estudiante,
       to_char(i.fecha_retiro, 'DD-MM-YYYY') as fecha_retiro,
       i.motivo_retiro,
       c.nombres || ' ' || c.apellidos as apoderado,
       t.numero
from inscripcion i
join estudiante e on e.estudiante_id = i.estudiante_id
join contacto_estudiante ce on ce.estudiante_id = e.estudiante_id and ce.es_apoderado
join contacto c on c.contacto_id = ce.contacto_id
left join telefono t on t.contacto_id = c.contacto_id
where i.estado = 'retirado'
order by e.estudiante_id, t.numero;

-- 10. estudiantes activos por zona (solo direccion vigente)
set search_path to pasajeros;
select d.zona_barrio,
       count(*) as estudiantes
from direccion_estudiante d
join inscripcion i on i.estudiante_id = d.estudiante_id
join gestion g on g.gestion_id = i.gestion_id and g.anio = 2026
where d.fecha_hasta is null and i.estado = 'activo'
group by d.zona_barrio
order by d.zona_barrio;

-- 11. estudiantes que se mudaron (mas de una direccion en el historial)
set search_path to pasajeros;
select e.nombres || ' ' || e.apellidos as estudiante,
       count(*) as direcciones
from direccion_estudiante d
join estudiante e on e.estudiante_id = d.estudiante_id
group by e.estudiante_id, e.nombres, e.apellidos
having count(*) > 1
order by estudiante;

-- 12. control de integridad: estudiantes sin apoderado
set search_path to pasajeros;
select e.estudiante_id, e.nombres, e.apellidos
from estudiante e
where not exists (
    select 1
    from contacto_estudiante ce
    where ce.estudiante_id = e.estudiante_id and ce.es_apoderado
);

-- 13. deuda por estudiante (cuotas con saldo pendiente)
set search_path to pasajeros;
select e.nombres || ' ' || e.apellidos as estudiante,
       count(*) as cuotas_pendientes,
       sum(v.saldo) as deuda
from v_saldo_cuota v
join estudiante e on e.estudiante_id = v.estudiante_id
where v.saldo > 0
group by e.estudiante_id, e.nombres, e.apellidos
order by deuda desc, estudiante;

-- 14. deuda por familia (apoderado)
set search_path to pasajeros;
select c.nombres || ' ' || c.apellidos as apoderado,
       count(*) as cuotas_pendientes,
       sum(v.saldo) as deuda
from v_saldo_cuota v
join contacto_estudiante ce on ce.estudiante_id = v.estudiante_id and ce.es_apoderado
join contacto c on c.contacto_id = ce.contacto_id
where v.saldo > 0
group by c.contacto_id, c.nombres, c.apellidos
order by deuda desc;

-- 15. estudiantes con cuotas pendientes y detalle de meses adeudados
set search_path to pasajeros;
select e.nombres || ' ' || e.apellidos as estudiante,
       string_agg(v.mes::text, ', ' order by v.mes) as meses_pendientes,
       sum(v.saldo) as deuda_total
from v_saldo_cuota v
join estudiante e on e.estudiante_id = v.estudiante_id
where v.saldo > 0
group by e.estudiante_id, e.nombres, e.apellidos
order by deuda_total desc, estudiante;

-- 16. pagos realizados por quien no es el apoderado principal del estudiante
set search_path to pasajeros;
select p.pago_id,
       to_char(p.fecha_pago, 'DD-MM-YYYY') as fecha_pago,
       c.nombres || ' ' || c.apellidos as pagador,
       e.nombres || ' ' || e.apellidos as estudiante,
       sum(pc.monto_aplicado) as monto
from pago p
join contacto c on c.contacto_id = p.contacto_id
join pago_cuota pc on pc.pago_id = p.pago_id
join cuota cu on cu.cuota_id = pc.cuota_id
join estudiante e on e.estudiante_id = cu.estudiante_id
where not exists (
    select 1
    from contacto_estudiante ce
    where ce.estudiante_id = cu.estudiante_id
      and ce.contacto_id = p.contacto_id
      and ce.es_apoderado
)
group by p.pago_id, p.fecha_pago, c.nombres, c.apellidos, e.nombres, e.apellidos
order by p.fecha_pago, p.pago_id;

-- 17. recaudado por metodo de pago
set search_path to pasajeros;
select m.nombre as metodo,
       count(distinct p.pago_id) as pagos,
       sum(pc.monto_aplicado) as total
from pago p
join metodo_pago m on m.metodo_pago_id = p.metodo_pago_id
join pago_cuota pc on pc.pago_id = p.pago_id
group by m.metodo_pago_id, m.nombre
order by total desc, m.nombre;

-- 18. pagos que cubrieron mas de una cuota
set search_path to pasajeros;
select p.pago_id,
       c.nombres || ' ' || c.apellidos as pagador,
       count(*) as cuotas,
       sum(pc.monto_aplicado) as total
from pago p
join contacto c on c.contacto_id = p.contacto_id
join pago_cuota pc on pc.pago_id = p.pago_id
group by p.pago_id, c.nombres, c.apellidos
having count(*) > 1
order by p.pago_id;

-- 19. estado de cuenta por estudiante con case
set search_path to pasajeros;
select case when coalesce(d.cuotas, 0) = 0 then 'al dia'
            when d.cuotas <= 2 then 'debe 1-2 cuotas'
            else 'moroso (3 o mas)' end as situacion,
       count(*) as estudiantes
from estudiante e
left join (
    select estudiante_id, count(*) as cuotas
    from v_saldo_cuota
    where saldo > 0
    group by estudiante_id
) d on d.estudiante_id = e.estudiante_id
group by 1
order by min(coalesce(d.cuotas, 0));

-- 20. verificacion cruzada: recaudado + deuda = total cobrable
set search_path to pasajeros;
select sum(monto) as cobrable,
       sum(pagado) as recaudado,
       sum(saldo) as deuda
from v_saldo_cuota;