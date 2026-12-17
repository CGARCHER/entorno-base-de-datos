# Guía del entorno para el docente

[Volver a la guía de inicio](../README.md)

## Estructura

```text
entorno-base-de-datos/
├── INICIAR.cmd              Arranca y abre pgAdmin en Windows
├── PARAR.cmd                Detiene los servicios sin borrar datos
├── compose.yaml             Servicios, red, puertos y volúmenes
├── postgres/init/           SQL automático del primer arranque
│   ├── 01-curso.sql         Crea el rol alumno y le asigna curso
│   └── 02-ejemplo.sql       Crea ejemplo y carga el catálogo
├── pgadmin/servers.json     Conexión preconfigurada
├── ejemplos/                SQL y PL/pgSQL para ejecutar a mano
├── docs/docente.md          Referencia técnica
└── README.md                Guía para el alumnado
```

## Decisiones de configuración

PostgreSQL 17 incluye [PL/pgSQL](https://www.postgresql.org/docs/17/plpgsql-overview.html). El rol de prácticas tiene CREATEDB y puede crear tablas, vistas, funciones, procedimientos y disparadores en sus bases. No es superusuario. Para una práctica de administración de roles, usa una conexión local separada con la cuenta administrativa definida en Compose.

El proyecto usa un nombre fijo, `entorno-bd-curso`. Descomprimir otra copia en el mismo perfil de Docker reutiliza sus volúmenes. Para separar prácticas crea bases distintas. En un equipo compartido, quienes tengan acceso al mismo motor de Docker podrán acceder a los mismos datos.

## Arranque manual con Docker Compose v2

Desde la carpeta del proyecto, en Windows, Linux o macOS, ejecuta lo siguiente.

```sh
docker compose up -d --wait --wait-timeout 330
docker compose ps
```

Abre [pgAdmin](http://127.0.0.1:5050). Para detener los servicios usa `docker compose stop`. Para diagnosticar un fallo usa `docker compose logs db pgadmin`.

## Cómo preparar datos para una unidad

La imagen de PostgreSQL procesa [los scripts de inicialización](https://hub.docker.com/_/postgres) por nombre al crear el volumen de datos por primera vez. Para preparar equipos nuevos se puede añadir un archivo numerado a `postgres/init/`. El archivo 02 usa la orden de psql `\connect` para cambiar de base durante la inicialización.

Para una clase ya iniciada, reparte los archivos SQL de la unidad por separado. Crea una base desde pgAdmin o elige una existente y ejecuta allí las sentencias de la práctica. Reiniciar los contenedores conserva los cambios y no vuelve a importar los scripts. Las credenciales y la conexión inicial de pgAdmin también se conservan en su volumen.

## Conexión desde DBeaver o un editor local

| Campo | Desde el ordenador | Desde pgAdmin en Docker |
| --- | --- | --- |
| Servidor | `127.0.0.1` | `db` |
| Puerto | `5433` | `5432` |
| Base | `curso` o `ejemplo` | `curso` o `ejemplo` |
| Usuario | `alumno` | `alumno` |
| Contraseña | `Practica-SQL` | `Practica-SQL` |

Si hay un conflicto de puertos, ajusta el puerto del equipo en `compose.yaml`. Si cambias el 5050, actualiza también la dirección que abre INICIAR.cmd. Mantén la vinculación a 127.0.0.1. Este proyecto está pensado para uso local con claves públicas de demostración.
