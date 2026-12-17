# Entorno de Bases de Datos · SQL y PL/pgSQL

Un único entorno para todo el curso. **PostgreSQL 17** guarda los datos y ejecuta el código. **pgAdmin 4** es la aplicación que abrirás en el navegador para escribir SQL, programar con PL/pgSQL y dibujar diagramas. **Docker Desktop** pone los dos en marcha en tu ordenador.

| Si quieres… | Elige esta base |
| --- | --- |
| Crear tus propias tablas, funciones y procedimientos | `curso` · Empieza vacía |
| Practicar consultas desde el primer día | `ejemplo` · Incluye un catálogo de 8 videojuegos |
| Empezar una práctica independiente | Crea una base nueva con el nombre que indique el docente |

## 1. Instala Docker Desktop una vez

En Windows necesitas **[descargar e instalar Docker Desktop](https://docs.docker.com/desktop/setup/install/windows-install/)**. Para los equipos habituales con procesador Intel o AMD, elige la versión x86_64.

1. Abre el instalador. Si pregunta por WSL 2, deja esa opción activada. Reinicia el equipo si lo solicita.
2. Abre Docker Desktop desde Inicio y espera a que el motor esté en marcha (*Engine running*).
3. [Descarga este proyecto en ZIP](https://github.com/CGARCHER/entorno-base-de-datos/archive/refs/heads/main.zip). Haz clic derecho en el ZIP → **Extraer todo**.

Ya tienes lo necesario. PostgreSQL y pgAdmin se descargan automáticamente al iniciar el proyecto. Puedes trabajar sin instalar Git ni escribir comandos.

## 2. Abre el entorno

1. Entra en la carpeta extraída y haz doble clic en **INICIAR.cmd**. Si Windows oculta las extensiones, verás **INICIAR**.
2. Espera al mensaje «Todo listo». La primera descarga necesita Internet y puede tardar varios minutos. Se abrirá [pgAdmin en el navegador](http://127.0.0.1:5050).
3. Escribe el correo y la contraseña de pgAdmin. Después, en el panel izquierdo, despliega **Servers → PostgreSQL del curso**.

| Pantalla | Usuario | Contraseña de prácticas |
| --- | --- | --- |
| Entrada a pgAdmin | `alumno@example.com` | `Clase-SQL-2026` |
| Conexión a PostgreSQL | `alumno` | `Practica-SQL` |

Cada estudiante trabaja en su ordenador. Estas claves son públicas y solo sirven para el entorno local con datos ficticios.

## 3. Comprueba que funciona

Despliega **Databases**. Haz clic derecho en **ejemplo** y elige **Query Tool**. Pega esta consulta en el editor y pulsa **F5** o el botón de ejecutar.

```sql
SELECT COUNT(*) AS juegos, SUM(stock) AS copias
FROM videojuegos;
```

En **Data Output** deben aparecer **8 juegos y 27 copias**. El catálogo se carga automáticamente. Puedes empezar directamente por las consultas.

## 4. Practica durante el curso

Abre el archivo que necesites, copia el código en Query Tool y ejecútalo. En un bloque PL/pgSQL selecciona el bloque completo, incluidos los delimitadores `$$`.

| Archivo | Base | Qué comprobar |
| --- | --- | --- |
| [01 · Primeras consultas](ejemplos/01-sql.sql) | `ejemplo` | Consulta el catálogo y aplica filtros. |
| [02 · Bloque PL/pgSQL](ejemplos/02-plpgsql.sql) | Cualquiera de las dos | En **Messages** verás un total de 37,50 euros. |
| [03 · Crear una función](ejemplos/03-funcion.sql) | `curso` | Crea una función y úsala con SELECT. |

**Para crear otra base**, haz clic derecho en **Databases → Create → Database**. Escribe un nombre sencillo, por ejemplo `biblioteca`, y pulsa **Save**. Abre Query Tool desde esa base. El usuario `alumno` puede crear bases y es propietario de las dos de prácticas.

**Para ver un diagrama**, despliega **ejemplo → Schemas**, haz clic derecho en **public** y elige **ERD For Schema**. Verás cómo la tabla intermedia relaciona videojuegos y géneros. Para diseñar tablas desde cero, usa **ERD Tool** sobre `curso`.

## 5. Al terminar

Guarda tus archivos SQL en tu carpeta de trabajo y haz doble clic en **PARAR.cmd**. La próxima vez abre Docker Desktop y pulsa **INICIAR.cmd**. Las tablas y los cambios se conservan en este equipo.

> Borrar los volúmenes de Docker elimina los datos que contienen. Para cambiar de ordenador, lleva tus archivos SQL o una copia de seguridad de las bases de datos.

## Ayuda rápida

| Problema | Solución |
| --- | --- |
| El iniciador pide abrir Docker | Espera a que Docker Desktop indique que el motor está en marcha y vuelve a iniciar. |
| Docker pide actualizar WSL | Sigue el aviso de Docker Desktop. Si necesitas permisos de administrador en el centro, avisa al docente. |
| No aparece el navegador | Espera a que termine el arranque y abre [pgAdmin](http://127.0.0.1:5050). |
| Falla la contraseña | Comprueba cuál de los dos accesos te está pidiendo la clave. |
| La tabla videojuegos no existe | Ejecuta `SELECT current_database();`. Si devuelve otra base, abre Query Tool sobre `ejemplo`. |
| Usabas la versión anterior de la tienda | Ejecuta PARAR.cmd en la carpeta anterior antes de arrancar la nueva. Ambas usan los mismos puertos. Los volúmenes anteriores quedan separados. |

[Guía del proyecto para el docente](docs/docente.md) · Estructura, arranque manual, preparación de datos y conexión con DBeaver.
