# MediSistema - Base de Datos en MySQL

## ¿De qué trata el proyecto?
Este proyecto es una base de datos en MySQL para organizar la información de un centro de salud. Sirve para llevar el registro de médicos (titulares, interinos y sustitutos), empleados (ATS, auxiliares de enfermería, celadores y administrativos), pacientes con su médico asignado, horarios de consulta, sustituciones y vacaciones planificadas o disfrutadas[cite: 1, 4, 6].

La idea es tener todo centralizado para saber rápido quién está activo, quién está en sustitución o de vacaciones, cuántos pacientes tiene cada médico y cuántas horas de consulta se cumplen en la semana[cite: 1, 4, 5].

---

## Archivos del proyecto
* **Creación de tablas (`evaluacion mysql.sql`):** crea la base `medisistema`, las tablas, llaves primarias, llaves foráneas, tipos `ENUM` y validaciones `CHECK`[cite: 1, 4].
* **Inserciones (`inserciones sql.sql`):** carga datos de ejemplo para probar las tablas y consultas[cite: 4].
* **Consultas (`consultas evaluacion.sql`):** tiene las consultas SQL para revisar los datos del sistema[cite: 5].
* **Diagrama:** captura o enlace del modelo en MySQL Workbench o drawSQL[cite: 1, 6].
* **README.md:** explicación general, cómo correr los scripts y qué hace cada consulta[cite: 6].

---

## Cómo ejecutarlo en MySQL
1. Abre el script de creación de tablas en MySQL Workbench (o consola) y ejecútalo completo para crear `medisistema` y sus tablas[cite: 1, 6].
2. Ejecuta el script de inserciones para llenar los datos de prueba[cite: 4, 6].
3. Corre el archivo de consultas para ver los resultados[cite: 5, 6].
4. Si necesitas el diagrama, en MySQL Workbench puedes ir a **Database > Reverse Engineer...** y seleccionar `medisistema`[cite: 1, 6].

---

## Explicación de las consultas

1. **Pacientes atendidos por médico:** une `medicos` con `pacientes` usando `LEFT JOIN` para que salgan todos los médicos y cuenta cuántos pacientes tienen asignados[cite: 1, 5].
2. **Días de vacaciones por empleado:** une `empleados` con `vacaciones` y suma `dias_planificados` y `dias_disfrutados` por cada empleado (usando `COALESCE` para que salga `0` si no tiene)[cite: 1, 4, 5].
3. **Horas de consulta en la semana por médico:** une `medicos` con `horario_consulta`, calcula las horas entre `hora_inicio` y `hora_fin` con `TIMESTAMPDIFF` y las suma por médico[cite: 1, 5].
4. **Sustituciones por médico sustituto:** filtra los médicos de tipo `'sustituto'` y cuenta cuántas sustituciones ha hecho cada uno[cite: 1, 4, 5].
5. **Médicos en sustitución hoy:** revisa `sustituciones` donde la fecha actual (`CURDATE()`) esté entre `fecha_inicio` y `fecha_fin`, y cuenta los médicos reemplazados sin repetir[cite: 1, 5].
6. **Horas por médico y día de la semana:** agrupa `horario_consulta` por médico y `dia_semana`, suma las horas y ordena los días con `FIELD`[cite: 1, 5].
7. **Médico con más pacientes asignados:** cuenta los pacientes por médico, ordena de mayor a menor y deja solo el primero con `LIMIT 1`[cite: 1, 5].
8. **Empleados con más de 10 días disfrutados:** agrupa las vacaciones por empleado y usa `HAVING SUM(dias_disfrutados) > 10` para filtrar[cite: 1, 5].
9. **Médicos haciendo una sustitución hoy:** busca las sustituciones activas con `CURDATE()` y muestra quién es el médico sustituto[cite: 1, 5].
10. **Promedio de horas por médico y día:** usa `AVG` sobre las horas de `horario_consulta` agrupando por médico y día de la semana[cite: 1, 5].
11. **Pacientes según supervisión (si aplica):** conecta empleados, supervisión y pacientes si usas esa tabla; si se quitó en el esquema simplificado, se omite o ajusta[cite: 1, 5].
12. **Médicos con más de 5 pacientes y sus horas semanales:** junta el conteo de pacientes y la suma de horas semanales por médico y filtra los que tienen más de 5 pacientes[cite: 1, 5].
13. **Vacaciones por tipo de empleado:** une `tipo_empleado`, `empleados` y `vacaciones` para sumar días planificados y disfrutados por cada cargo[cite: 1, 4, 5].
14. **Pacientes por tipo de médico:** une `tipo_medicos`, `medicos` y `pacientes` para ver cuántos pacientes hay por titular, interino o sustituto[cite: 1, 4, 5].
15. **Total de horas por médico y día:** suma las horas de `horario_consulta` por médico y día de la semana[cite: 1, 5].
16. **Sustituciones por tipo de médico:** cuenta cuántas sustituciones se registran según el tipo de médico[cite: 1, 5].
17. **Pacientes por médico y especialidad:** une `especialidades`, `medicos` y `pacientes` para agrupar el conteo por especialidad y médico[cite: 1, 5].
18. **Personas con más de 20 días planificados:** une (`UNION ALL`) empleados y médicos que sumen más de 20 días en `dias_planificados`[cite: 1, 5].
19. **Pacientes cubiertos en sustituciones actuales:** toma las sustituciones vigentes hoy (`CURDATE()`) y cuenta los pacientes del médico reemplazado[cite: 1, 5].
20. **Horas de consulta por especialidad y día:** une `horario_consulta`, `medicos` y `especialidades` para sumar horas por especialidad y día de la semana[cite: 1, 5].
