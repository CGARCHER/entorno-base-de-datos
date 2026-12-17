# Bases de Datos · 1.º DAW

**¿Qué juego de PC puedo comprar hoy con 30 €?** En esta práctica consultarás el catálogo de una tienda ficticia. Hay ocho videojuegos, varias plataformas, descuentos y títulos agotados.

El proyecto prepara dos programas en tu ordenador. **PostgreSQL** guarda los datos y ejecuta SQL. **pgAdmin** te permite escribir consultas, ver los resultados y dibujar las relaciones entre tablas desde el navegador. Docker Desktop pone ambos en marcha. Cada estudiante trabaja con su propia copia.

## 1. Instala Docker Desktop una sola vez

1. [Descarga Docker Desktop para Windows](https://docs.docker.com/desktop/setup/install/windows-install/). En los equipos habituales con procesador Intel o AMD, elige **x86_64**.
2. Ejecuta el instalador. Si pregunta por WSL 2, deja esa opción activada. Reinicia el equipo si lo solicita.
3. Abre **Docker Desktop** desde Inicio. Espera a que indique que el motor está en marcha (*Engine running*). Déjalo abierto durante la práctica.

Con Docker Desktop y un navegador ya puedes empezar. No hace falta instalar PostgreSQL, pgAdmin ni Git por separado.

## 2. Descarga y abre la tienda

1. [Descarga el proyecto en ZIP](https://github.com/CGARCHER/entorno-base-de-datos/archive/refs/heads/main.zip).
2. Haz clic derecho en el ZIP → **Extraer todo**. Entra en la carpeta extraída hasta que veas `INICIAR.cmd` y `PARAR.cmd`.
3. Haz doble clic en **INICIAR.cmd**. Si Windows oculta las extensiones, verás **INICIAR**. La primera vez necesita Internet y puede tardar varios minutos.
4. Cuando esté listo se abrirá [pgAdmin en tu ordenador](http://127.0.0.1:5050). Puedes cerrar la ventana de comandos cuando aparezca «Todo listo».

## 3. Entra en pgAdmin

Hay dos accesos. El primero abre la herramienta y el segundo conecta con la base de datos.

| Dónde estás | Qué debes escribir |
| --- | --- |
| Pantalla de entrada de pgAdmin | Correo `alumno@example.com` y contraseña `Clase-RA3-2026` |
| Panel izquierdo → **Servers** → **Tienda 1 DAW** | Contraseña de PostgreSQL `Practica-RA3` para el usuario `alumno` |

Estas claves son de demostración para una práctica local. Usa solo datos ficticios.

## 4. Haz tu primera consulta

1. Despliega **Tienda 1 DAW → Databases**. Haz clic derecho sobre **tienda** y elige **Query Tool**.
2. Copia esta consulta en el editor y pulsa **F5** o el botón de ejecutar.

```sql
SELECT titulo, plataforma, precio, stock
FROM videojuegos
ORDER BY precio, titulo;
```

En **Data Output** deben aparecer **ocho filas**. Mira la primera. Nexo cuesta 15 €, pero quedan cero copias. ¿Qué condición añadirías para evitar que aparezca?

3. Abre [consultas.sql](consultas.sql) con el Bloc de notas y copia su contenido en el editor. **Selecciona una sola consulta hasta el punto y coma** antes de pulsar F5. Empieza por la 01. Al final encontrarás cuatro ejercicios.
4. Guarda tus respuestas en una copia llamada `mis-consultas.sql`. Evita modificar el archivo de partida.

| Consultas | Qué vas a practicar |
| --- | --- |
| 01–06 | Elegir columnas, cambiar encabezados, quitar duplicados, calcular precios y concatenar texto |
| 07–12 | Filtrar y ordenar, combinar condiciones con AND, OR y NOT |
| 12A–12D | Buscar por intervalos con BETWEEN y por patrones con LIKE |
| 13–15 | Funciones, fechas, valores desconocidos y decisiones con CASE |
| 16–18 | Contar, sumar, obtener extremos y calcular la media |

## 5. Termina la clase

Guarda tus consultas y haz doble clic en **PARAR.cmd**. La próxima vez solo tienes que abrir Docker Desktop y hacer doble clic en **INICIAR.cmd** en la misma carpeta. Los datos se conservan.

## Cómo ver el diagrama de la tienda

En pgAdmin, despliega **tienda → Schemas**. Haz clic derecho en **public** y elige **ERD For Schema**. También puedes generar el diagrama desde la base **tienda** con **ERD For Database**.

```mermaid
erDiagram
    videojuegos ||--o{ videojuego_genero : tiene
    generos ||--o{ videojuego_genero : clasifica
    videojuegos {
        int id PK
        text titulo
        text plataforma
        numeric precio
        int stock
        int descuento
    }
    videojuego_genero {
        int videojuego_id PK,FK
        int genero_id PK,FK
    }
    generos {
        int id PK
        text nombre
    }
```

Un juego puede tener varios géneros. El mismo género puede aparecer en muchos juegos. La tabla intermedia `videojuego_genero` guarda una fila por pareja de juego y género. Para las primeras consultas basta con `videojuegos`.

Para diseñar tus propias tablas, abre **ERD Tool**, añade una tabla y selecciona el esquema **taller**. Con **Generate SQL** podrás revisar el código antes de ejecutarlo. Las tablas originales del esquema `public` son de solo lectura para el usuario de clase.

## Si algo falla

| Problema | Qué hacer |
| --- | --- |
| El iniciador pide abrir Docker | Abre Docker Desktop, espera a que el motor esté en marcha y vuelve a iniciar. |
| Docker pide actualizar WSL | Sigue el mensaje de Docker Desktop. Si el equipo del centro requiere permisos de administrador, avisa al docente. |
| No aparece la tienda | Comprueba que has extraído toda la carpeta. Espera a que termine el arranque y abre [pgAdmin](http://127.0.0.1:5050). |
| Falla la contraseña | Comprueba si estás entrando en pgAdmin o en PostgreSQL. Las dos claves son distintas. |
| La tabla videojuegos no existe | Abre Query Tool desde la base `tienda` y prueba `SELECT * FROM public.videojuegos;`. |
| El puerto está ocupado | Comprueba si ya tienes otra copia de la práctica en marcha. Para esa copia desde su carpeta antes de iniciar la nueva. |

<details>
<summary>Para el docente · Docker Compose, puertos y DBeaver</summary>

El archivo [compose.yaml](compose.yaml) inicia PostgreSQL 17 y pgAdmin 4 en dos contenedores. Solo expone puertos en la interfaz local. [inicio.sql](inicio.sql) crea las tablas y carga el catálogo una vez, cuando el volumen de PostgreSQL está vacío. El archivo [servers.json](servers.json) registra la conexión en pgAdmin en el primer arranque.

Con Docker Compose v2 también puedes trabajar desde una terminal abierta en la carpeta del proyecto, en Windows, Linux o macOS.

```sh
docker compose up -d --wait --wait-timeout 330
docker compose ps
```

Abre http://127.0.0.1:5050. Para parar el proyecto usa `docker compose stop`. Para revisar un fallo usa `docker compose logs db pgadmin`.

DBeaver es opcional. Desde el equipo utiliza el servidor `127.0.0.1`, puerto `5433`, base `tienda`, usuario `alumno` y la clave de PostgreSQL de la sección 3. Dentro de Docker, pgAdmin usa `db` y el puerto `5432`.

Las claves que se incluyen en el repositorio son públicas. Mantén este entorno en local y úsalo exclusivamente con datos de prácticas.

</details>
