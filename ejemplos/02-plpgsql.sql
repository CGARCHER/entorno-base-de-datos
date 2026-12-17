-- Funciona en curso y en ejemplo. Selecciona el bloque completo hasta el último ;
-- Ejecuta con F5 y abre la pestaña Messages / Mensajes para ver el aviso.
DO $$
DECLARE
    unidades integer := 3;
    precio numeric(6,2) := 12.50;
BEGIN
    IF unidades > 0 THEN
        RAISE NOTICE 'Total de la compra: % euros', unidades * precio;
    ELSE
        RAISE NOTICE 'La cesta está vacía.';
    END IF;
END;
$$ LANGUAGE plpgsql;

-- Prueba a cambiar unidades a 0 y ejecuta otra vez. El bloque no crea objetos.
