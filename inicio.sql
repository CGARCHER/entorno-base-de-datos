-- Solo en el primer arranque, con el volumen de datos vacío.
BEGIN;
CREATE ROLE alumno LOGIN PASSWORD 'Practica-RA3';

-- Precio de catálogo en euros. Descuento en porcentaje, NULL si está pendiente.
CREATE TABLE public.videojuegos (
    id integer PRIMARY KEY,
    titulo text NOT NULL,
    plataforma text NOT NULL,
    precio numeric(6,2) NOT NULL CHECK (precio >= 0),
    stock integer NOT NULL CHECK (stock >= 0),
    descuento integer CHECK (descuento BETWEEN 0 AND 100)
);
INSERT INTO public.videojuegos VALUES
    (1, 'Ruta Solar',  'PC',     20, 5, 10),
    (2, 'Bosque Azul', 'PC',     30, 3,  0),
    (3, 'Nexo',        'PC',     15, 0, 20),
    (4, 'Pixel Norte', 'PC',     45, 4, NULL),
    (5, 'Isla de Sal', 'Switch', 25, 6,  0),
    (6, 'Bruma',       'Switch', 40, 0, 10),
    (7, 'Arena Lunar', 'PS5',    50, 2, 20),
    (8, 'Portal Azul', 'PS5',    15, 7,  0);

-- Un juego puede pertenecer a varios géneros y un género a varios juegos.
CREATE TABLE public.generos (
    id integer PRIMARY KEY,
    nombre text NOT NULL UNIQUE
);
CREATE TABLE public.videojuego_genero (
    videojuego_id integer REFERENCES public.videojuegos(id),
    genero_id integer REFERENCES public.generos(id),
    PRIMARY KEY (videojuego_id, genero_id)
);
INSERT INTO public.generos VALUES (1,'Aventura'), (2,'Puzles'), (3,'Acción');
INSERT INTO public.videojuego_genero VALUES
    (1,1), (1,2), (2,1), (3,2), (4,3), (5,1), (5,2), (6,1), (7,3), (8,2);

-- Las tablas de ejemplo se conservan. El alumno puede crear las suyas en taller.
REVOKE CREATE ON SCHEMA public FROM PUBLIC;
GRANT USAGE ON SCHEMA public TO alumno;
GRANT SELECT ON public.videojuegos, public.generos, public.videojuego_genero TO alumno;
CREATE SCHEMA taller AUTHORIZATION alumno;
COMMIT;
