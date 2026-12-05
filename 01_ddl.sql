drop schema if exists pasajeros cascade;
create schema pasajeros;
set search_path to pasajeros;

-- catalogos academicos
create table nivel(
    nivel_id  smallint    generated always as identity primary key,
    nombre    varchar(15) not null unique
);

create table gestion(
    gestion_id      smallint     generated always as identity primary key,
    anio            smallint     not null unique,
    fecha_inicio    date         not null,
    fecha_fin       date         not null,
    tarifa_mensual  numeric(8,2) not null,
    constraint ck_gestion_fechas check(fecha_fin > fecha_inicio),
    constraint ck_gestion_tarifa check(tarifa_mensual > 0)
);

create table curso(
    curso_id  integer     generated always as identity primary key,
    nivel_id  smallint    not null,
    nombre    varchar(40) not null,
    constraint fk_curso_nivel foreign key (nivel_id)
        references nivel (nivel_id) on delete restrict,
    constraint uq_curso unique(nivel_id, nombre)
);

create table curso_gestion(
    curso_id          integer  not null,
    gestion_id        smallint not null,
    nombre_profesora  varchar(100),
    primary key(curso_id, gestion_id),
    constraint fk_cg_curso foreign key (curso_id)
        references curso (curso_id) on delete restrict,
    constraint fk_cg_gestion foreign key (gestion_id)
        references gestion (gestion_id) on delete restrict
);

-- estudiantes y contactos
create table estudiante(
    estudiante_id     integer     generated always as identity primary key,
    nombres           varchar(80) not null,
    apellidos         varchar(80) not null,
    fecha_nacimiento  date        not null,
    constraint ck_estudiante_nombres
        check(trim(nombres) <> ''),
    constraint ck_estudiante_apellidos
        check(trim(apellidos) <> ''),
    constraint ck_estudiante_nacimiento
        check(fecha_nacimiento <= current_date)
);

create unique index uq_estudiante_identidad
    on estudiante (lower(trim(nombres)), lower(trim(apellidos)), fecha_nacimiento);

create table inscripcion(
    estudiante_id  integer      not null,
    gestion_id     smallint     not null,
    curso_id       integer      not null,
    estado         varchar(10)  not null default 'activo',
    fecha_retiro   date,
    motivo_retiro  varchar(150),
    primary key(estudiante_id, gestion_id),
    constraint fk_insc_estudiante foreign key (estudiante_id)
        references estudiante (estudiante_id) on delete cascade,
    constraint fk_insc_curso_gestion foreign key (curso_id, gestion_id)
        references curso_gestion (curso_id, gestion_id) on delete restrict,
    constraint ck_inscripcion_estado
        check(estado in ('activo', 'retirado')),
    constraint ck_inscripcion_retiro
        check(
            (estado = 'activo' and fecha_retiro is null and motivo_retiro is null)
         or (estado = 'retirado' and fecha_retiro is not null)
        )
);

create table contacto(
    contacto_id  integer     generated always as identity primary key,
    nombres      varchar(80) not null,
    apellidos    varchar(80) not null
);

create table contacto_estudiante(
    estudiante_id  integer     not null,
    contacto_id    integer     not null,
    parentesco     varchar(10) not null,
    es_apoderado   boolean     not null default false,
    orden_llamada  smallint    not null,
    primary key(estudiante_id, contacto_id),
    constraint fk_ce_estudiante foreign key (estudiante_id)
        references estudiante (estudiante_id) on delete cascade,
    constraint fk_ce_contacto foreign key (contacto_id)
        references contacto (contacto_id) on delete restrict,
    constraint ck_ce_parentesco
        check(parentesco in ('madre', 'padre', 'abuela', 'abuelo', 'tia', 'tio', 'tutor', 'otro')),
    constraint ck_ce_orden check(orden_llamada > 0),
    constraint uq_ce_orden unique(estudiante_id, orden_llamada)
);

create unique index uq_un_apoderado_por_estudiante
    on contacto_estudiante (estudiante_id)
    where es_apoderado;

create table telefono(
    telefono_id  integer     generated always as identity primary key,
    contacto_id  integer     not null,
    numero       varchar(20) not null,
    constraint fk_tel_contacto foreign key (contacto_id)
        references contacto (contacto_id) on delete cascade,
    constraint ck_tel_numero check(numero ~ '^[0-9+ -]{7,20}$'),
    constraint uq_tel_contacto_numero unique(contacto_id, numero)
);

create table direccion_estudiante(
    direccion_id   integer      generated always as identity primary key,
    estudiante_id  integer      not null,
    direccion      varchar(200) not null,
    zona_barrio    varchar(80)  not null,
    fecha_desde    date         not null default current_date,
    fecha_hasta    date,
    constraint fk_dir_estudiante foreign key (estudiante_id)
        references estudiante (estudiante_id) on delete cascade,
    constraint ck_dir_fechas
        check(fecha_hasta is null or fecha_hasta >= fecha_desde)
);

create unique index uq_una_direccion_vigente
    on direccion_estudiante (estudiante_id)
    where fecha_hasta is null;

-- control de pagos
create table metodo_pago(
    metodo_pago_id  smallint    generated always as identity primary key,
    nombre          varchar(30) not null unique
);

create table cuota(
    cuota_id       integer  generated always as identity primary key,
    estudiante_id  integer  not null,
    gestion_id     smallint not null,
    mes            smallint not null,
    constraint fk_cuota_inscripcion foreign key (estudiante_id, gestion_id)
        references inscripcion (estudiante_id, gestion_id) on delete restrict,
    constraint ck_cuota_mes check(mes between 2 and 11),
    constraint uq_cuota unique(estudiante_id, gestion_id, mes)
);

create table pago(
    pago_id         integer      generated always as identity primary key,
    contacto_id     integer      not null,
    metodo_pago_id  smallint     not null,
    fecha_pago      date         not null default current_date,
    observacion     varchar(200),
    constraint fk_pago_contacto foreign key (contacto_id)
        references contacto (contacto_id) on delete restrict,
    constraint fk_pago_metodo foreign key (metodo_pago_id)
        references metodo_pago (metodo_pago_id) on delete restrict
);

create table pago_cuota(
    pago_id         integer      not null,
    cuota_id        integer      not null,
    monto_aplicado  numeric(8,2) not null,
    primary key(pago_id, cuota_id),
    constraint fk_pc_pago foreign key (pago_id)
        references pago (pago_id) on delete cascade,
    constraint fk_pc_cuota foreign key (cuota_id)
        references cuota (cuota_id) on delete restrict,
    constraint ck_pc_monto check(monto_aplicado > 0)
);

create view v_saldo_cuota as
select c.cuota_id,
       c.estudiante_id,
       c.gestion_id,
       g.anio,
       c.mes,
       g.tarifa_mensual as monto,
       coalesce(sum(pc.monto_aplicado), 0) as pagado,
       g.tarifa_mensual - coalesce(sum(pc.monto_aplicado), 0) as saldo
from cuota c
join gestion g on g.gestion_id = c.gestion_id
left join pago_cuota pc on pc.cuota_id = c.cuota_id
group by c.cuota_id, c.estudiante_id, c.gestion_id, g.anio, c.mes, g.tarifa_mensual;

-- indices
create index ix_ce_contacto on contacto_estudiante (contacto_id);
create index ix_tel_contacto on telefono (contacto_id);
create index ix_dir_estudiante on direccion_estudiante (estudiante_id);
create index ix_insc_curso on inscripcion (curso_id, gestion_id);
create index ix_pc_cuota on pago_cuota (cuota_id);
create index ix_pago_contacto on pago (contacto_id);

select table_name, table_type
from information_schema.tables
where table_schema = 'pasajeros'
order by table_name;