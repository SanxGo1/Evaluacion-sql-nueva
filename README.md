MediSistema - Gestión de Centro de Salud (MySQL)
Descripción General del Proyecto
MediSistema es una base de datos relacional diseñada en MySQL para centralizar y optimizar la gestión operativa de un centro de salud. El sistema permite administrar de manera estructurada la información del personal médico (titulares, interinos y sustitutos), empleados no médicos (ATS, auxiliares de enfermería, celadores y administrativos), pacientes asignados, horarios semanales de consulta, períodos de sustitución y control de vacaciones planificadas y disfrutadas.

---

Estructura del Repositorio
schema.sql: Script DDL con la creación de la base de datos medisistema, tablas normalizadas, llaves primarias (PRIMARY KEY), llaves foráneas (FOREIGN KEY), restricciones de integridad (CHECK, UNIQUE) y columnas calculadas.
data.sql: Script DML con datos de prueba realistas para validar el funcionamiento de las relaciones y consultas.
consultas.sql: Archivo independiente con las 20 consultas SQL requeridas para el análisis y reporte de datos.
diagrama/: Carpeta con la evidencia gráfica del modelo lógico y físico (MySQL Workbench / drawSQL).
README.md: Documentación del proyecto, guía de ejecución y explicación de las consultas.

---

##
