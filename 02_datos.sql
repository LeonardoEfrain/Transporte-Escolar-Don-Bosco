set search_path to pasajeros;

insert into nivel(nombre) values ('kinder'), ('basico'), ('secundaria');

insert into gestion(anio, fecha_inicio, fecha_fin, tarifa_mensual) values
(2025, to_date('01-02-2025', 'DD-MM-YYYY'), to_date('30-11-2025', 'DD-MM-YYYY'), 200.00),
(2026, to_date('01-02-2026', 'DD-MM-YYYY'), to_date('30-11-2026', 'DD-MM-YYYY'), 200.00);

insert into curso(nivel_id, nombre) values
(1, 'pre-kinder'),
(1, 'kinder b'),
(2, 'segundo a'),
(2, 'tercero b'),
(2, 'cuarto b'),
(2, 'quinto a'),
(2, 'sexto a'),
(3, 'primero de secundaria'),
(3, 'segundo de secundaria'),
(3, 'tercero de secundaria');

insert into curso_gestion(curso_id, gestion_id, nombre_profesora) values
(1, 2, 'Gabriela Ortiz'), (2, 2, 'Andrea Suarez'),
(3, 2, null), (4, 2, null), (5, 2, null), (6, 2, null), (7, 2, null),
(8, 2, null), (9, 2, null), (10, 2, null),
(3, 1, null), (5, 1, null), (6, 1, null), (7, 1, null), (9, 1, null);

insert into metodo_pago(nombre) values ('efectivo'), ('qr');

insert into estudiante(nombres, apellidos, fecha_nacimiento) values
('Mateo', 'Rojas Vaca', to_date('12-03-2016', 'DD-MM-YYYY')),
('Valentina', 'Rojas Vaca', to_date('21-07-2020', 'DD-MM-YYYY')),
('Sebastian', 'Salvatierra Pena', to_date('05-09-2013', 'DD-MM-YYYY')),
('Camila', 'Cuellar Mendez', to_date('30-01-2015', 'DD-MM-YYYY')),
('Diego', 'Cuellar Mendez', to_date('17-11-2012', 'DD-MM-YYYY')),
('Joaquin', 'Parada Roca', to_date('09-06-2014', 'DD-MM-YYYY')),
('Lucas', 'Medina Justiniano', to_date('14-02-2021', 'DD-MM-YYYY')),
('Emma', 'Medina Justiniano', to_date('25-08-2018', 'DD-MM-YYYY')),
('Nicolas', 'Medina Justiniano', to_date('03-04-2013', 'DD-MM-YYYY')),
('Isabella', 'Justiniano Arce', to_date('11-10-2017', 'DD-MM-YYYY')),
('Thiago', 'Rivero Soliz', to_date('19-05-2016', 'DD-MM-YYYY')),
('Alma', 'Rivero Soliz', to_date('02-09-2020', 'DD-MM-YYYY')),
('Bruno', 'Flores Terrazas', to_date('08-12-2013', 'DD-MM-YYYY')),
('Zoe', 'Montano Gutierrez', to_date('22-04-2015', 'DD-MM-YYYY')),
('Ian', 'Montano Gutierrez', to_date('14-08-2012', 'DD-MM-YYYY')),
('Samuel', 'Arias Roca', to_date('27-02-2014', 'DD-MM-YYYY')),
('Renata', 'Arias Roca', to_date('30-06-2018', 'DD-MM-YYYY')),
('Dylan', 'Arias Roca', to_date('16-10-2011', 'DD-MM-YYYY')),
('Mia', 'Ortiz Chavez', to_date('11-03-2021', 'DD-MM-YYYY')),
('Gael', 'Ortiz Chavez', to_date('25-01-2017', 'DD-MM-YYYY'));

insert into inscripcion(estudiante_id, gestion_id, curso_id) values
(1, 2, 4), (2, 2, 2), (3, 2, 8), (4, 2, 6), (5, 2, 10),
(6, 2, 7), (7, 2, 1), (8, 2, 3), (9, 2, 9),
(11, 2, 4), (12, 2, 2), (13, 2, 8), (14, 2, 6), (15, 2, 9),
(16, 2, 7), (17, 2, 3), (18, 2, 10), (19, 2, 1),
(1, 1, 3), (4, 1, 5), (3, 1, 7), (16, 1, 6), (18, 1, 9);

insert into inscripcion(estudiante_id, gestion_id, curso_id, estado, fecha_retiro, motivo_retiro) values
(10, 2, 5, 'retirado', to_date('15-03-2026', 'DD-MM-YYYY'), 'se mudo de casa'),
(20, 2, 5, 'retirado', to_date('20-06-2026', 'DD-MM-YYYY'), 'ya no necesita el servicio');

insert into contacto(nombres, apellidos) values
('Carla', 'Vaca'),
('Luis', 'Rojas'),
('Daniela', 'Pena'),
('Jorge', 'Salvatierra'),
('Elena', 'Cuellar'),
('Marcos', 'Cuellar'),
('Ricardo', 'Parada'),
('Hugo', 'Parada'),
('Patricia', 'Medina'),
('Sandra', 'Justiniano'),
('Lidia', 'Soliz'),
('Pablo', 'Rivero'),
('Gladys', 'Terrazas'),
('Rosario', 'Gutierrez'),
('Teresa', 'Montano'),
('Walter', 'Arias'),
('Silvia', 'Roca'),
('Nelly', 'Ortiz');

insert into contacto_estudiante(estudiante_id, contacto_id, parentesco, es_apoderado, orden_llamada) values
(1, 1, 'madre', true, 1), (1, 2, 'padre', false, 2),
(2, 1, 'madre', true, 1), (2, 2, 'padre', false, 2),
(3, 3, 'madre', true, 1), (3, 4, 'padre', false, 2),
(4, 5, 'abuela', true, 1), (4, 6, 'padre', false, 2),
(5, 5, 'abuela', true, 1), (5, 6, 'padre', false, 2),
(6, 7, 'padre', true, 1), (6, 8, 'abuelo', false, 2),
(7, 9, 'madre', true, 1),
(8, 9, 'madre', true, 1),
(9, 9, 'madre', true, 1),
(10, 10, 'madre', true, 1),
(11, 11, 'madre', true, 1), (11, 12, 'padre', false, 2),
(12, 11, 'madre', true, 1), (12, 12, 'padre', false, 2),
(13, 13, 'madre', true, 1),
(14, 14, 'madre', true, 1), (14, 15, 'abuela', false, 2),
(15, 14, 'madre', true, 1), (15, 15, 'abuela', false, 2),
(16, 16, 'padre', true, 1), (16, 17, 'madre', false, 2),
(17, 16, 'padre', true, 1), (17, 17, 'madre', false, 2),
(18, 16, 'padre', true, 1), (18, 17, 'madre', false, 2),
(19, 18, 'abuela', true, 1),
(20, 18, 'abuela', true, 1);

insert into telefono(contacto_id, numero) values
(1, '71234567'), (1, '72200111'),
(2, '70011223'),
(3, '76543210'),
(4, '77889900'),
(5, '73322110'),
(6, '74455667'),
(7, '75566778'),
(9, '78899001'), (9, '79900112'),
(10, '71122334'),
(11, '76112233'),
(12, '77112244'),
(13, '72334455'),
(14, '71998877'), (14, '72998866'),
(16, '73445566'),
(17, '74556677'),
(18, '75667788');

insert into direccion_estudiante(estudiante_id, direccion, zona_barrio, fecha_desde, fecha_hasta) values
(1, 'calle los pinos 120', 'zona norte', to_date('10-01-2024', 'DD-MM-YYYY'), null),
(2, 'calle los pinos 120', 'zona norte', to_date('10-01-2024', 'DD-MM-YYYY'), null),
(3, 'av. las palmas 45', 'zona sur', to_date('01-02-2023', 'DD-MM-YYYY'), null),
(4, 'calle sucre 300', 'zona sur', to_date('15-01-2024', 'DD-MM-YYYY'), to_date('31-12-2025', 'DD-MM-YYYY')),
(4, 'av. central 88', 'zona centro', to_date('10-01-2026', 'DD-MM-YYYY'), null),
(5, 'calle sucre 300', 'zona sur', to_date('15-01-2024', 'DD-MM-YYYY'), to_date('31-12-2025', 'DD-MM-YYYY')),
(5, 'av. central 88', 'zona centro', to_date('10-01-2026', 'DD-MM-YYYY'), null),
(6, 'calle bolivar 210', 'zona sur', to_date('01-02-2023', 'DD-MM-YYYY'), null),
(7, 'calle las flores 15', 'zona este', to_date('01-02-2025', 'DD-MM-YYYY'), null),
(8, 'calle las flores 15', 'zona este', to_date('01-02-2025', 'DD-MM-YYYY'), null),
(9, 'calle las flores 15', 'zona este', to_date('01-02-2025', 'DD-MM-YYYY'), null),
(10, 'calle olmos 77', 'zona norte', to_date('01-02-2024', 'DD-MM-YYYY'), null),
(11, 'calle libertad 52', 'zona norte', to_date('01-02-2025', 'DD-MM-YYYY'), null),
(12, 'calle libertad 52', 'zona norte', to_date('01-02-2025', 'DD-MM-YYYY'), null),
(13, 'av. las palmas 120', 'zona sur', to_date('15-01-2024', 'DD-MM-YYYY'), null),
(14, 'calle comercio 33', 'zona centro', to_date('01-02-2024', 'DD-MM-YYYY'), null),
(15, 'calle comercio 33', 'zona centro', to_date('01-02-2024', 'DD-MM-YYYY'), null),
(16, 'calle 24 de septiembre 410', 'zona sur', to_date('01-02-2023', 'DD-MM-YYYY'), to_date('31-12-2025', 'DD-MM-YYYY')),
(16, 'calle los tajibos 9', 'zona este', to_date('08-01-2026', 'DD-MM-YYYY'), null),
(17, 'calle 24 de septiembre 410', 'zona sur', to_date('01-02-2023', 'DD-MM-YYYY'), to_date('31-12-2025', 'DD-MM-YYYY')),
(17, 'calle los tajibos 9', 'zona este', to_date('08-01-2026', 'DD-MM-YYYY'), null),
(18, 'calle 24 de septiembre 410', 'zona sur', to_date('01-02-2023', 'DD-MM-YYYY'), to_date('31-12-2025', 'DD-MM-YYYY')),
(18, 'calle los tajibos 9', 'zona este', to_date('08-01-2026', 'DD-MM-YYYY'), null),
(19, 'calle ballivian 71', 'zona sur', to_date('01-02-2025', 'DD-MM-YYYY'), null),
(20, 'calle ballivian 71', 'zona sur', to_date('01-02-2025', 'DD-MM-YYYY'), null);

insert into cuota(estudiante_id, gestion_id, mes)
select i.estudiante_id, i.gestion_id, m.mes
from inscripcion i
cross join generate_series(2, 11) as m(mes)
where i.gestion_id = 2
  and i.estudiante_id not in (10, 20);

insert into cuota(estudiante_id, gestion_id, mes) values
(10, 2, 2), (10, 2, 3),
(20, 2, 2), (20, 2, 3), (20, 2, 4), (20, 2, 5), (20, 2, 6);

create temp table tmp_pagar as
select row_number() over(order by c.estudiante_id, c.mes) as n,
       c.cuota_id, c.estudiante_id, c.mes, ce.contacto_id
from cuota c
join contacto_estudiante ce
  on ce.estudiante_id = c.estudiante_id and ce.es_apoderado
where c.gestion_id = 2
  and (   (c.estudiante_id in (1, 2, 4, 5) and c.mes between 2 and 9)
       or (c.estudiante_id in (7, 8, 9) and c.mes between 3 and 9)
       or (c.estudiante_id = 3 and c.mes between 2 and 8)
       or (c.estudiante_id = 6 and c.mes between 2 and 6)
       or (c.estudiante_id = 10 and c.mes = 2)
       or (c.estudiante_id in (11, 12) and c.mes between 2 and 11)
       or (c.estudiante_id = 13 and c.mes between 2 and 10)
       or (c.estudiante_id in (16, 17, 18) and c.mes between 2 and 8)
       or (c.estudiante_id = 19 and c.mes between 2 and 10)
       or (c.estudiante_id = 20 and c.mes between 2 and 5));

insert into pago(pago_id, contacto_id, metodo_pago_id, fecha_pago)
overriding system value
select t.n, t.contacto_id,
       case when t.estudiante_id in (6, 16, 17, 18) then 1 else 2 end,
       make_date(2026, t.mes, 10)
from tmp_pagar t;

insert into pago_cuota(pago_id, cuota_id, monto_aplicado)
select t.n, t.cuota_id, g.tarifa_mensual
from tmp_pagar t
join cuota c on c.cuota_id = t.cuota_id
join gestion g on g.gestion_id = c.gestion_id;

select setval(pg_get_serial_sequence('pago', 'pago_id'), (select max(pago_id) from pago));

with p as (
    insert into pago(contacto_id, metodo_pago_id, fecha_pago)
    values (9, 2, to_date('10-02-2026', 'DD-MM-YYYY'))
    returning pago_id
)
insert into pago_cuota(pago_id, cuota_id, monto_aplicado)
select p.pago_id, c.cuota_id, 200
from p
cross join cuota c
where c.estudiante_id in (7, 8, 9) and c.mes = 2;

insert into pago(contacto_id, metodo_pago_id, fecha_pago)
select 14, 2, make_date(2026, m.mes, 10)
from generate_series(2, 9) as m(mes);

insert into pago_cuota(pago_id, cuota_id, monto_aplicado)
select p.pago_id, c.cuota_id, 200
from pago p
join cuota c
  on c.estudiante_id in (14, 15)
 and c.gestion_id = 2
 and c.mes = extract(month from p.fecha_pago)
where p.contacto_id = 14;

drop table tmp_pagar;

select (select count(*) from estudiante) as estudiantes,
       (select count(*) from contacto) as contactos,
       (select count(*) from contacto_estudiante) as relaciones,
       (select count(*) from telefono) as telefonos,
       (select count(*) from direccion_estudiante) as direcciones,
       (select count(*) from curso_gestion) as curso_gestion,
       (select count(*) from inscripcion) as inscripciones,
       (select count(*) from cuota) as cuotas,
       (select count(*) from pago) as pagos,
       (select count(*) from pago_cuota) as pagos_cuota;