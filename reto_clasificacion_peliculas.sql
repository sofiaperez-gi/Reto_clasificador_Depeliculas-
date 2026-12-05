
-- 1. Creación de la función definida por el usuario (UDF)
DELIMITER //

CREATE FUNCTION clasificar_pelicula(edad INT)
RETURNS VARCHAR(20)
DETERMINISTIC
BEGIN
    DECLARE categoria VARCHAR(20);

    IF edad < 13 THEN
        SET categoria = 'Para niños';
    ELSEIF edad >= 13 AND edad < 18 THEN
        SET categoria = 'Para adolescentes';
    ELSE
        SET categoria = 'Para adultos';
    END IF;

    RETURN categoria;
END //

DELIMITER ;

-- 2. Consulta SELECT aplicando la función y ordenando alfabéticamente
SELECT 
    titulo,
    clasificar_pelicula(edad_recomendada) AS clasificacion
FROM peliculas
ORDER BY titulo ASC;