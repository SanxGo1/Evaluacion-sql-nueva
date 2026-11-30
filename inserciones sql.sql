use medisistema;
insert into especialidades (nombre) values
("medicina general"),
("pediatra"),
("cardiologia"),
("ginecologia");

insert into tipos_medico (nombre) values
("titular"),
("interino"),
("sustituto");

insert into tipos_empleado (nombre) values
("ats"),
("auxiliar de enfermeria"),
("celador"),
("administrativo");


insert into medicos (documento,nombre,apellido,id_tipo_medico,id_especialidad,activo)values 
("1001","santiago","aza",1,1,true),
("1002","andres","aza",1,2,true),
("1003","julian","quintero",2,3,true),
("1004","esteban","carrillo",3,1,true),
("1005","sofia","perez",3,2,true),
("1006","valentina","gomez",1,4,true);

insert into empleados (documento,nombre,apellido,id_tipo_empleado,activo)values
("2001","diana","torres",4,true),
("2002","david","reyes",1,true),
("2003","erick","lopez",2,true),
("2004","stiven","barbosa",3,true),
("2005","tomas","figueroa",4,true);

insert into supervision_empleados_medicos (id_empleado,id_medico,fecha_inicio,fecha_fin)values 
(1,1,"2026-01-01",null),
(1,4,"2026-01-01",null),
(5,2,"2026-01-01",null),
(5,3,"2026-01-01",null),
(5,5,"2026-01-01",null);

insert into horarios_consulta (id_medico,dia_semana,hora_inicio,hora_fin)values
(1,"lunes","08:00:00","14:00:00"),
(1,"miercoles","08:00:00","13;00;00"),
(1,"viernes","09:00:00","13:00:00"),
(2,"martes","07:00:00","13:00:00"),
(2,"jueves","10:00:00","14:00:00"),
(3,"lunes","10:00:00","15:00:00"),
(4,"lunes","08:00:00","12:00:00"),
(4,"martes","08:00:00","13:00:00"),
(5,"jueves","08:00:00","15:00:00"),
(6,"viernes","09:00:00","12:00:00");

INSERT INTO sustituciones (id_medico_sustituto, id_medico_reemplazado, fecha_inicio, fecha_fin, motivo) VALUES
(4, 1, '2026-11-25', '2026-12-05', 'Vacaciones y capacitacion'),
(5, 2, '2026-11-28', '2026-12-03', 'Licencia medica'),
(4, 6, '2026-06-01', '2026-06-15', 'Sustitucion temporal');

INSERT INTO pacientes (documento, nombre, apellido, fecha_nacimiento, id_medico_asignado, atendido, fecha_ultima_atencion) VALUES
('3001', 'Juan', 'Diaz', '1990-05-12', 1, TRUE, '2026-11-20 09:30:00'),
('3002', 'Maria', 'Suarez', '1985-08-22', 1, TRUE, '2026-11-21 10:15:00'),
('3003', 'Pedro', 'Ramirez', '1978-03-10', 1, TRUE, '2026-11-22 11:00:00'),
('3004', 'Lucia', 'Navarro', '2018-01-14', 2, TRUE, '2026-11-18 08:45:00'),
('3005', 'Mateo', 'Reyes', '2020-07-04', 2, TRUE,
'2026-11-19 09:00:00'),
('3006', 'Sofia', 'Molina', '1965-11-30', 3, TRUE, '2026-11-23 14:20:00'),
('3007', 'Diego', 'Castro', '1995-02-19', 4, TRUE, '2026-11-26 10:00:00'),
('3008', 'Elena', 'Vega', '1988-09-09', 4, FALSE, NULL),
('3009', 'Tomas', 'Pardo', '2019-12-01', 5, TRUE, '2026-11-29 10:30:00'),
('3010', 'Valeria', 'Cruz', '1992-04-25', 6, TRUE, '2026-11-15 11:40:00'),
('3011', 'Samuel', 'Rios', '1982-06-17', 1, TRUE, '2026-11-24 12:00:00'),
('3012', 'Isabella', 'Leon', '2001-10-02', 1, FALSE, NULL);

INSERT INTO vacaciones (id_medico, id_empleado, fecha_inicio, fecha_fin, dias_planificados, dias_disfrutados, estado) VALUES
(NULL, 1, '2026-03-01', '2026-03-15', 15, 15, 'Disfrutada'),
(NULL, 1, '2026-12-15', '2026-12-24', 10, 0, 'Planificada'),
(NULL, 2, '2026-02-01', '2026-02-12', 12, 12, 'Disfrutada'),
(NULL, 3, '2026-04-01', '2026-04-07', 7, 7, 'Disfrutada'),
(NULL, 4, '2026-05-01', '2026-05-05', 5, 5, 'Disfrutada'),
(NULL, 5, '2026-01-10', '2026-01-25', 16, 16, 'Disfrutada'),
(NULL, 5, '2026-12-01', '2026-12-10', 10, 0, 'Planificada'),
(1, NULL, '2026-07-01', '2026-07-15', 15, 15, 'Disfrutada'),
(1, NULL, '2026-12-20', '2026-12-28', 9, 0, 'Planificada'),
(2, NULL, '2026-08-01', '2026-08-12', 12, 12, 'Disfrutada');

