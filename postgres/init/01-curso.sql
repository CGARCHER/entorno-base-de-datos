-- Solo se ejecuta al inicializar el volumen de PostgreSQL por primera vez.
-- La base curso ya existe por POSTGRES_DB. No se cargan tablas ni prácticas.
BEGIN;
CREATE ROLE alumno LOGIN CREATEDB PASSWORD 'Practica-SQL';
ALTER DATABASE curso OWNER TO alumno;
COMMIT;
