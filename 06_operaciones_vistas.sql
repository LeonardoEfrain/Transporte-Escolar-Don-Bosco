-- OPERACION 1: registrar mudanza del estudiante 1
set search_path to pasajeros;
begin;

update direccion_estudiante
set fecha_hasta = to_date('30-11-2026', 'DD-MM-YYYY')
where estudiante_id = 1 and fecha_hasta is null;

insert into direccion_estudiante(estudiante_id, direccion, zona_barrio, fecha_desde, fecha_hasta)
values (1, 'calle los sauces 45', 'zona este', to_date('01-12-2026', 'DD-MM-YYYY'), null);

commit;

select direccion_id,
       estudiante_id,
       direccion,
       zona_barrio,
       to_char(fecha_desde, 'DD-MM-YYYY') as fecha_desde,
       to_char(fecha_hasta, 'DD-MM-YYYY') as fecha_hasta
from direccion_estudiante
where estudiante_id = 1
order by fecha_desde;

-- OPERACION 2: registrar abono parcial de Bs 100 a una cuota pendiente
set search_path to pasajeros;
begin;

with nuevo_pago as (
    insert into pago(contacto_id, metodo_pago_id, fecha_pago, observacion)
    values (13, 2, to_date('12-11-2026', 'DD-MM-YYYY'), 'abono parcial mes de noviembre')
    returning pago_id
)
insert into pago_cuota(pago_id, cuota_id, monto_aplicado)
select np.pago_id, c.cuota_id, 100.00
from nuevo_pago np
join cuota c
  on c.estudiante_id = 13
 and c.gestion_id = 2
 and c.mes = 11;

commit;

select cuota_id, estudiante_id, anio, mes, monto, pagado, saldo
from v_saldo_cuota
where estudiante_id = 13 and gestion_id = 2 and mes = 11;

-- OPERACION 3: registrar retiro de un estudiante activo en la gestion 2026
set search_path to pasajeros;
update inscripcion
set estado = 'retirado',
    fecha_retiro = to_date('20-11-2026', 'DD-MM-YYYY'),
    motivo_retiro = 'termino anticipado de ciclo'
where estudiante_id = 6 and gestion_id = 2;

select i.estudiante_id,
       e.nombres,
       e.apellidos,
       i.gestion_id,
       i.estado,
       to_char(i.fecha_retiro, 'DD-MM-YYYY') as fecha_retiro,
       i.motivo_retiro
from inscripcion i
join estudiante e on e.estudiante_id = i.estudiante_id
where i.estudiante_id = 6 and i.gestion_id = 2;

-- VISTA: v_cobranza_pendiente
set search_path to pasajeros;
create or replace view v_cobranza_pendiente as
select e.estudiante_id,
       e.nombres || ' ' || e.apellidos as estudiante,
       v.anio,
       v.mes,
       v.monto,
       v.pagado,
       v.saldo,
       c.nombres || ' ' || c.apellidos as apoderado,
       string_agg(distinct t.numero, ', ' order by t.numero) as telefonos
from v_saldo_cuota v
join estudiante e on e.estudiante_id = v.estudiante_id
left join contacto_estudiante ce on ce.estudiante_id = e.estudiante_id and ce.es_apoderado
left join contacto c on c.contacto_id = ce.contacto_id
left join telefono t on t.contacto_id = c.contacto_id
where v.saldo > 0
group by e.estudiante_id, e.nombres, e.apellidos, v.anio, v.mes, v.monto, v.pagado, v.saldo, c.nombres, c.apellidos;

select *
from v_cobranza_pendiente
order by estudiante_id, anio, mes
limit 10;