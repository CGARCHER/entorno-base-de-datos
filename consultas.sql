-- 1.º DAW · RA3 · La tienda de videojuegos
-- En pgAdmin, abre Query Tool sobre la base tienda.
-- Selecciona una sola consulta, incluido el punto y coma, y pulsa F5.
-- precio = euros antes de descuentos. stock = copias disponibles.
-- descuento = porcentaje. Un 0 indica que no hay rebaja y NULL que falta confirmarla.
-- Las actividades A y B son para el cierre. C y D son de ampliación.

-- 01 · ¿Qué representa cada fila? ¿Y cada columna?
SELECT * FROM videojuegos;

-- 02 · ¿Cómo cambia el resultado si solo mostramos el título y el precio?
SELECT titulo AS "Videojuego", precio AS "Precio en euros"
FROM videojuegos;

-- 03 · ¿Para qué plataformas hay títulos en el catálogo? Prueba sin DISTINCT.
SELECT DISTINCT plataforma
FROM videojuegos
ORDER BY plataforma;

-- 04 · Predice los resultados antes de ejecutar.
SELECT 2 + 3 * 4 AS "Sin paréntesis",
       (2 + 3) * 4 AS "Con paréntesis";

-- 05 · ¿Cuánto cuesta cada juego al aplicar su descuento?
SELECT titulo, precio, descuento,
       ROUND(precio * (1 - descuento / 100.0), 2) AS "Precio final"
FROM videojuegos;

-- 06 · Prepara una etiqueta con el título y la plataforma.
SELECT titulo || ' (' || plataforma || ')' AS "Etiqueta"
FROM videojuegos
ORDER BY plataforma, titulo;

-- 07 · ¿Qué títulos cuestan 30 € o menos antes de descuentos? Prueba con <.
SELECT titulo, precio FROM videojuegos
WHERE precio <= 30
ORDER BY precio DESC, titulo;

-- 08 · Tengo 30 € y un PC. ¿Qué puedo comprar hoy a precio de catálogo?
SELECT titulo, precio FROM videojuegos
WHERE plataforma = 'PC' AND precio <= 30 AND stock > 0
ORDER BY precio;

-- 09 · ¿Qué juegos son de PC o de Switch?
SELECT titulo, plataforma FROM videojuegos
WHERE plataforma = 'PC' OR plataforma = 'Switch';

-- 10 · ¿Qué juegos no son de PC? Prueba también con <>.
SELECT titulo FROM videojuegos
WHERE NOT (plataforma = 'PC');

-- 11 · ¿Aparecerá Nexo aunque esté agotado?
SELECT titulo, stock FROM videojuegos
WHERE plataforma = 'PC' OR plataforma = 'Switch'
      AND stock > 0;

-- 12 · ¿Qué cambia al colocar los paréntesis?
SELECT titulo, stock FROM videojuegos
WHERE (plataforma = 'PC' OR plataforma = 'Switch')
      AND stock > 0;

-- 12A · ¿Qué juegos cuestan entre 20 y 30 €? ¿Se incluyen los extremos?
SELECT titulo, precio FROM videojuegos
WHERE precio BETWEEN 20 AND 30
ORDER BY precio;

-- 12B · ¿Qué títulos terminan en Azul?
SELECT titulo FROM videojuegos
WHERE titulo LIKE '%Azul'
ORDER BY titulo;

-- 12C · ¿En qué títulos la segunda letra es r?
SELECT titulo FROM videojuegos
WHERE titulo LIKE '_r%'
ORDER BY titulo;

-- 12D · Busca títulos que empiecen por B y cuesten entre 20 y 30 €.
SELECT titulo, precio FROM videojuegos
WHERE titulo LIKE 'B%' AND precio BETWEEN 20 AND 30;

-- 13 · Aplica una rebaja de prueba del 15 % a todos los precios de catálogo.
SELECT UPPER(titulo) AS "Título",
       ROUND(precio * 0.85, 2) AS "Oferta"
FROM videojuegos;

-- 14 · Ampliación · Convierte la fecha de hoy a texto para la oferta.
SELECT CURRENT_DATE AS "Hoy",
       TO_CHAR(CURRENT_DATE, 'DD/MM/YYYY') AS "Fecha de oferta";

-- 15 · Ampliación · Distingue si la rebaja es conocida y si hay existencias.
SELECT titulo, COALESCE(descuento || ' %', 'Pendiente') AS "Rebaja",
       CASE WHEN stock = 0 THEN 'Agotado'
            ELSE 'Disponible' END AS "Estado"
FROM videojuegos;

-- 16 · ¿Cuántos juegos y descuentos conocidos hay? ¿Cuántas copias quedan?
SELECT COUNT(*) AS "Juegos", COUNT(descuento) AS "Confirmados",
       SUM(stock) AS "Copias", MIN(precio) AS "Mínimo",
       MAX(precio) AS "Máximo", ROUND(AVG(precio), 2) AS "Media"
FROM videojuegos;

-- 17 · ¿Cuántos juegos de PC puedo comprar con 30 € y cuánto cuestan de media?
SELECT COUNT(*) AS "Opciones", ROUND(AVG(precio), 2) AS "Media"
FROM videojuegos
WHERE plataforma = 'PC' AND precio <= 30 AND stock > 0;

-- 18 · Ampliación · Varianza y desviación típica muestrales del precio.
SELECT ROUND(VARIANCE(precio), 2) AS "Varianza",
       ROUND(STDDEV(precio), 2) AS "Desviación típica"
FROM videojuegos;

-- PRÁCTICA INDIVIDUAL · Guarda una copia de tus respuestas.

-- A. Localiza el juego con descuento pendiente. Une título y plataforma con
--    un guion y llama «Pendiente» a la columna.


-- B. ¿Cuántos juegos están agotados? Devuelve también su precio medio de
--    catálogo con dos decimales.


-- C. Muestra los títulos terminados en Azul que cuestan entre 15 y 30 €,
--    ambos incluidos. Ordénalos del más barato al más caro.


-- D. Para los títulos de PC o PS5 con existencias, muestra el título y el
--    valor de todas sus copias a precio de catálogo. Ordena el valor de
--    mayor a menor.
