-- 1. Violacion de CHECK: mes fuera del rango 2 a 11
set search_path to pasajeros;
insert into cuota(estudiante_id, gestion_id, mes)
values (1, 2, 12);

-- 2. Violacion de UNIQUE parcial: segundo apoderado para el estudiante 1
set search_path to pasajeros;
insert into contacto_estudiante(estudiante_id, contacto_id, parentesco, es_apoderado, orden_llamada)
values (1, 8, 'abuelo', true, 3);

-- 3. Violacion de FK inexistente: metodo_pago_id 99 no existe
set search_path to pasajeros;
insert into pago(contacto_id, metodo_pago_id, fecha_pago)
values (1, 99, '2026-10-10');

-- 4. Violacion de CHECK: tarifa mensual negativa o cero
set search_path to pasajeros;
insert into gestion(anio, fecha_inicio, fecha_fin, tarifa_mensual)
values (2027, to_date('01-02-2027', 'DD-MM-YYYY'), to_date('30-11-2027', 'DD-MM-YYYY'), 0.00);

-- 5. Violacion de UNIQUE funcional: intento de duplicar un estudiante existente
set search_path to pasajeros;
insert into estudiante(nombres, apellidos, fecha_nacimiento)
values ('isabella', 'justiniano arce', to_date('11-10-2017', 'DD-MM-YYYY'));

-- 6. Violacion de PK: intento de duplicar inscripcion en la misma gestion
set search_path to pasajeros;
insert into inscripcion(estudiante_id, gestion_id, curso_id)
values (10, 2, 5);