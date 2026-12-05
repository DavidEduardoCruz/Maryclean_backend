-- Mejora del cierre de caja (indice + filtro por rango). MariaDB.
-- Uso:  mysql -u USUARIO -p NOMBRE_BD < mejora_cierre_caja.sql
CREATE INDEX IF NOT EXISTS idx_pago_fechaPago ON Pago (fechaPago);

DROP PROCEDURE IF EXISTS sp_cierre_caja;
DELIMITER ;;
CREATE PROCEDURE sp_cierre_caja(IN p_fecha DATE)
BEGIN
    SELECT metodo,
           COUNT(idPago) AS cantidadTransacciones,
           SUM(monto)    AS total_ingresos,
           MIN(monto)    AS montoMinimo,
           MAX(monto)    AS montoMaximo
    FROM Pago
    WHERE fechaPago >= p_fecha AND fechaPago < p_fecha + INTERVAL 1 DAY
    GROUP BY metodo WITH ROLLUP;
END ;;
DELIMITER ;
