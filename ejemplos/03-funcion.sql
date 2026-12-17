-- Ejecuta en la base curso. La función permanece disponible para futuras consultas.
CREATE OR REPLACE FUNCTION public.calcular_total(unidades integer, precio numeric)
RETURNS numeric
LANGUAGE plpgsql
AS $$
BEGIN
    RETURN ROUND(unidades * precio, 2);
END;
$$;

SELECT public.calcular_total(3, 12.50) AS total;  -- 37.50
