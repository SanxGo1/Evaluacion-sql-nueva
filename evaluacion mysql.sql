drop database if exists medisistema;
create database medisistema;
use medisistema;

create table especialidades (
  id_especialidad int auto_increment primary key,
  nombre varchar(100) not null unique
);

create table tipo_medicos (
  id_tipo int auto_increment primary key,
  nombre enum("titular","interino","sustituto") not null unique
);

create table tipo_empleado (
  id_tipo_empleado int auto_increment primary key,
  nombre varchar(50) not null unique
);

create table medicos (
  id_medico int auto_increment primary key,
  documento varchar(50) not null unique,
  nombre varchar(45) not null,
  apellido varchar(50) not null,
  id_tipo_medico int not null,
  id_especialidad int not null,
  activo boolean not null default true,
  constraint fk_medico_tipo foreign key (id_tipo_medico) references tipo_medicos(id_tipo),
  constraint fk_medico_especialidad foreign key (id_especialidad) references especialidades(id_especialidad)
);

create table empleados (
  id_empleados int auto_increment primary key,
  documento varchar(50) not null unique,
  nombre varchar(100) not null,
  apellido varchar(50) not null,
  id_tipo_empleado int not null,
  activo boolean not null default true,
  constraint fk_empleado_tipo foreign key (id_tipo_empleado) references tipo_empleado(id_tipo_empleado)
);

create table supervision_empleados_medicos (
  id_supervision int auto_increment primary key,
  id_empleado int not null,
  id_medico int not null,
  fecha_inicio date not null,
  fecha_fin date null,
  constraint fk_sup_empleados foreign key (id_empleado) references empleados(id_empleados),
  constraint fk_sup_medico foreign key (id_medico) references medicos(id_medico),
  constraint chk_fechas_sup check (fecha_fin is null or fecha_fin >= fecha_inicio)
);

create table horario_consulta (
  id_horario int auto_increment primary key,
  id_medico int not null,
  dia_semana enum('lunes','martes','miercoles','jueves','viernes','sabado','domingo') not null,
  hora_inicio time not null,
  hora_fin time not null,
  horas_consulta decimal(4,2) generated always as (timestampdiff(minute, hora_inicio, hora_fin) / 60.0) stored,
  constraint fk_horario_medicos foreign key (id_medico) references medicos(id_medico),
  constraint chk_horas_validas check (hora_fin > hora_inicio)
);

create table sustituciones (
  id_sustitucion int auto_increment primary key,
  id_medico_sustituto int not null,
  id_medico_reemplazado int not null,
  fecha_inicio date not null,
  fecha_fin date not null,
  motivo varchar(150),
  constraint fk_sust_sustituto foreign key (id_medico_sustituto) references medicos(id_medico),
  constraint fk_sust_reemplazo foreign key (id_medico_reemplazado) references medicos(id_medico),
  constraint chk_fechas_sust check (fecha_fin >= fecha_inicio),
  constraint chk_distintos_medicos check (id_medico_sustituto <> id_medico_reemplazado)
);

create table pacientes (
  id_pacientes int auto_increment primary key,
  documento varchar(29) not null unique,
  nombre varchar(50) not null,
  apellido varchar(60) not null,
  fecha_nacimiento date not null,
  id_medico_asignado int not null,
  atendido boolean not null default false,
  fecha_ultima_atencion datetime null,
  constraint fk_paciente_medico foreign key (id_medico_asignado) references medicos(id_medico)
);

create table vacaciones (
  id_vacacion int auto_increment primary key,
  id_medico int null,
  id_empleado int null,
  fecha_inicio date not null,
  fecha_fin date not null,
  dias_planificados int not null,
  dias_disfrutados int not null default 0,
  estado enum('planificada','en curso','disfrutada','cancelada') not null default 'planificada',
  constraint fk_vac_medico foreign key (id_medico) references medicos(id_medico),
  constraint fk_vac_empleado foreign key (id_empleado) references empleados(id_empleados),
  constraint chk_vac_persona check (
    (id_medico is not null and id_empleado is null) or
    (id_medico is null and id_empleado is not null)
  ),
  constraint chk_fechas_vac check (fecha_fin >= fecha_inicio),
  constraint chk_vac_dias check (dias_planificados >= 0 and dias_disfrutados >= 0 and dias_disfrutados <= dias_planificados)
);