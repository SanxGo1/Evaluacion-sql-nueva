/*Numero de pacientes atendido por cada medico*/

SELECT
    m.id_medico,
    CONCAT(m.nombre, ' ', m.apellido) AS medico,
    COUNT(p.id_paciente) AS pacientes_atendidos
FROM medicos m
LEFT JOIN pacientes p
    ON p.id_medico_asignado = m.id_medico
   AND p.atendido = TRUE
GROUP BY m.id_medico, m.nombre, m.apellido
ORDER BY pacientes_atendidos DESC;
/*Total de dias de vacaciones planificadas y disfrutadas por cada empleado*/
SELECT
    e.id_empleado,
    CONCAT(e.nombre, ' ', e.apellido) AS empleado,
    COALESCE(SUM(v.dias_planificados), 0) AS total_dias_planificados,
    COALESCE(SUM(v.dias_disfrutados), 0) AS total_dias_disfrutados
FROM empleados e
LEFT JOIN vacaciones v ON v.id_empleado = e.id_empleado
GROUP BY e.id_empleado, e.nombre, e.apellido
ORDER BY total_dias_disfrutados DESC;
/*medico con mayor cantidad de horas de consulta en la semana*/
SELECT
    m.id_medico,
    CONCAT(m.nombre, ' ', m.apellido) AS medico,
    COALESCE(SUM(h.horas_consulta), 0) AS horas_semanales
FROM medicos m
LEFT JOIN horarios_consulta h ON h.id_medico = m.id_medico
GROUP BY m.id_medico, m.nombre, m.apellido
ORDER BY horas_semanales DESC;
/*numero de sustituciones por cada medico del instituto*/
SELECT
    m.id_medico,
    CONCAT(m.nombre, ' ', m.apellido) AS medico_sustituto,
    COUNT(s.id_sustitucion) AS total_sustituciones
FROM medicos m
JOIN tipos_medico tm ON tm.id_tipo_medico = m.id_tipo_medico
LEFT JOIN sustituciones s ON s.id_medico_sustituto = m.id_medico
WHERE tm.nombre = 'Sustituto'
GROUP BY m.id_medico, m.nombre, m.apellido
ORDER BY total_sustituciones DESC;

-- 5. Número de médicos que están actualmente en sustitución
SELECT
    COUNT(DISTINCT id_medico_reemplazado) AS medicos_actualmente_en_sustitucion
FROM sustituciones
WHERE CURDATE() BETWEEN fecha_inicio AND fecha_fin;

-- 6. Horas totales de consulta por médico por día de la semana
SELECT
    m.id_medico,
    CONCAT(m.nombre, ' ', m.apellido) AS medico,
    h.dia_semana,
    SUM(h.horas_consulta) AS total_horas
FROM medicos m
JOIN horarios_consulta h ON h.id_medico = m.id_medico
GROUP BY m.id_medico, m.nombre, m.apellido, h.dia_semana
ORDER BY m.id_medico, FIELD(h.dia_semana, 'Lunes', 'Martes', 'Miercoles', 'Jueves', 'Viernes', 'Sabado', 'Domingo');

-- 7. Médico con mayor cantidad de pacientes asignados
SELECT
    m.id_medico,
    CONCAT(m.nombre, ' ', m.apellido) AS medico,
    COUNT(p.id_paciente) AS pacientes_asignados
FROM medicos m
LEFT JOIN pacientes p ON p.id_medico_asignado = m.id_medico
GROUP BY m.id_medico, m.nombre, m.apellido
ORDER BY pacientes_asignados DESC
LIMIT 1;

-- 8. Empleados con más de 10 días de vacaciones disfrutadas
SELECT
    e.id_empleado,
    CONCAT(e.nombre, ' ', e.apellido) AS empleado,
    SUM(v.dias_disfrutados) AS dias_disfrutados
FROM empleados e
JOIN vacaciones v ON v.id_empleado = e.id_empleado
GROUP BY e.id_empleado, e.nombre, e.apellido
HAVING SUM(v.dias_disfrutados) > 10
ORDER BY dias_disfrutados DESC;

-- 9. Médicos que actualmente están realizando una sustitución
SELECT DISTINCT
    m.id_medico,
    CONCAT(m.nombre, ' ', m.apellido) AS medico_sustituto,
    s.id_medico_reemplazado,
    s.fecha_inicio,
    s.fecha_fin
FROM medicos m
JOIN sustituciones s ON s.id_medico_sustituto = m.id_medico
WHERE CURDATE() BETWEEN s.fecha_inicio AND s.fecha_fin;

-- 10. Promedio de horas de consulta por médico por día de la semana
SELECT
    m.id_medico,
    CONCAT(m.nombre, ' ', m.apellido) AS medico,
    h.dia_semana,
    AVG(h.horas_consulta) AS promedio_horas
FROM medicos m
JOIN horarios_consulta h ON h.id_medico = m.id_medico
GROUP BY m.id_medico, m.nombre, m.apellido, h.dia_semana
ORDER BY m.id_medico, FIELD(h.dia_semana, 'Lunes', 'Martes', 'Miercoles', 'Jueves', 'Viernes', 'Sabado', 'Domingo');


-- 11. Empleados con mayor número de pacientes atendidos por los médicos bajo su supervisión
SELECT
    e.id_empleado,
    CONCAT(e.nombre, ' ', e.apellido) AS empleado,
    COUNT(p.id_paciente) AS pacientes_atendidos_supervisados
FROM empleados e
JOIN supervision_empleados_medicos sem ON sem.id_empleado = e.id_empleado
JOIN pacientes p
    ON p.id_medico_asignado = sem.id_medico
   AND p.atendido = TRUE
GROUP BY e.id_empleado, e.nombre, e.apellido
ORDER BY pacientes_atendidos_supervisados DESC;

-- 12. Médicos con más de 5 pacientes y total de horas de consulta en la semana
SELECT
    m.id_medico,
    CONCAT(m.nombre, ' ', m.apellido) AS medico,
    COALESCE(pac.total_pacientes, 0) AS total_pacientes,
    COALESCE(hor.horas_semanales, 0) AS horas_semanales
FROM medicos m
LEFT JOIN (
    SELECT id_medico_asignado, COUNT(*) AS total_pacientes
    FROM pacientes
    GROUP BY id_medico_asignado
) pac ON pac.id_medico_asignado = m.id_medico
LEFT JOIN (
    SELECT id_medico, SUM(horas_consulta) AS horas_semanales
    FROM horarios_consulta
    GROUP BY id_medico
) hor ON hor.id_medico = m.id_medico
WHERE COALESCE(pac.total_pacientes, 0) > 5;

-- 13. Total de días de vacaciones planificadas y disfrutadas por cada tipo de empleado
SELECT
    te.id_tipo_empleado,
    te.nombre AS tipo_empleado,
    COALESCE(SUM(v.dias_planificados), 0) AS total_dias_planificados,
    COALESCE(SUM(v.dias_disfrutados), 0) AS total_dias_disfrutados
FROM tipos_empleado te
LEFT JOIN empleados e ON e.id_tipo_empleado = te.id_tipo_empleado
LEFT JOIN vacaciones v ON v.id_empleado = e.id_empleado
GROUP BY te.id_tipo_empleado, te.nombre
ORDER BY total_dias_disfrutados DESC;


-- 14. Total de pacientes por cada tipo de médico
SELECT
    tm.id_tipo_medico,
    tm.nombre AS tipo_medico,
    COUNT(p.id_paciente) AS total_pacientes
FROM tipos_medico tm
LEFT JOIN medicos m ON m.id_tipo_medico = tm.id_tipo_medico
LEFT JOIN pacientes p ON p.id_medico_asignado = m.id_medico
GROUP BY tm.id_tipo_medico, tm.nombre
ORDER BY total_pacientes DESC;

-- 15. Total de horas de consulta por médico y día de la semana
SELECT
    CONCAT(m.nombre, ' ', m.apellido) AS medico,
    h.dia_semana,
    SUM(h.horas_consulta) AS total_horas
FROM horarios_consulta h
JOIN medicos m ON m.id_medico = h.id_medico
GROUP BY m.id_medico, m.nombre, m.apellido, h.dia_semana
ORDER BY medico, FIELD(h.dia_semana, 'Lunes', 'Martes', 'Miercoles', 'Jueves', 'Viernes', 'Sabado', 'Domingo');

-- 16. Número de sustituciones por tipo de médico
SELECT
    tm.id_tipo_medico,
    tm.nombre AS tipo_medico,
    COUNT(s.id_sustitucion) AS total_sustituciones
FROM tipos_medico tm
LEFT JOIN medicos m ON m.id_tipo_medico = tm.id_tipo_medico
LEFT JOIN sustituciones s ON s.id_medico_sustituto = m.id_medico
GROUP BY tm.id_tipo_medico, tm.nombre
ORDER BY total_sustituciones DESC;

-- 17. Total de pacientes por médico y por especialidad
SELECT
    e.nombre AS especialidad,
    CONCAT(m.nombre, ' ', m.apellido) AS medico,
    COUNT(p.id_paciente) AS total_pacientes
FROM medicos m
JOIN especialidades e ON e.id_especialidad = m.id_especialidad
LEFT JOIN pacientes p ON p.id_medico_asignado = m.id_medico
GROUP BY e.id_especialidad, e.nombre, m.id_medico, m.nombre, m.apellido
ORDER BY e.nombre, total_pacientes DESC;

-- 18. Empleados y médicos con más de 20 días de vacaciones planificadas
SELECT
    'Empleado' AS rol,
    e.id_empleado AS id_persona,
    CONCAT(e.nombre, ' ', e.apellido) AS nombre_completo,
    SUM(v.dias_planificados) AS dias_planificados
FROM empleados e
JOIN vacaciones v ON v.id_empleado = e.id_empleado
GROUP BY e.id_empleado, e.nombre, e.apellido
HAVING SUM(v.dias_planificados) > 20;
-- 19. Médicos con el mayor número de pacientes actualmente en sustitución
SELECT
    m.id_medico,
    CONCAT(m.nombre, ' ', m.apellido) AS medico_sustituto,
    COUNT(p.id_paciente) AS pacientes_en_sustitucion
FROM sustituciones s
JOIN medicos m ON m.id_medico = s.id_medico_sustituto
JOIN pacientes p ON p.id_medico_asignado = s.id_medico_reemplazado
WHERE CURDATE() BETWEEN s.fecha_inicio AND s.fecha_fin
GROUP BY m.id_medico, m.nombre, m.apellido
ORDER BY pacientes_en_sustitucion DESC;

-- 20. Total de horas de consulta por especialidad y día de la semana
SELECT
    e.nombre AS especialidad,
    h.dia_semana,
    SUM(h.horas_consulta) AS total_horas
FROM horarios_consulta h
JOIN medicos m ON m.id_medico = h.id_medico
JOIN especialidades e ON e.id_especialidad = m.id_especialidad
GROUP BY e.id_especialidad, e.nombre, h.dia_semana
ORDER BY e.nombre, FIELD(h.dia_semana, 'Lunes', 'Martes', 'Miercoles', 'Jueves', 'Viernes', 'Sabado', 'Domingo');