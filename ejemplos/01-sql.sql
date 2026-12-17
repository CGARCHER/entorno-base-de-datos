-- Abre Query Tool en la base ejemplo. Selecciona una consulta y pulsa F5.
-- 1. ¿En qué base de datos estás y con qué usuario?
SELECT current_database(), current_user;

-- 2. ¿Qué títulos de PC están disponibles y cuestan hasta 30 euros?
SELECT titulo, precio
FROM videojuegos
WHERE plataforma = 'PC' AND precio <= 30 AND stock > 0
ORDER BY precio;

-- 3. ¿Cuántos juegos y copias hay en el catálogo?
SELECT COUNT(*) AS juegos, SUM(stock) AS copias
FROM videojuegos;
