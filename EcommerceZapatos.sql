-- Crear base de datos
CREATE DATABASE IF NOT EXISTS `ecommerce_zapatos`
  DEFAULT CHARACTER SET utf8mb4
  COLLATE utf8mb4_general_ci;

USE `ecommerce_zapatos`;


-- 1) CREAR USUARIOS Y PRIVILEGIOS

-- USUARIO ADMIN
CREATE USER IF NOT EXISTS 'admin'@'%' IDENTIFIED BY 'contr4s3n4';
GRANT ALL PRIVILEGES ON *.* TO 'admin'@'%' WITH GRANT OPTION;

-- USUARIO CAJERO
CREATE USER IF NOT EXISTS 'cajero'@'%' IDENTIFIED BY 'contr4s3n4';
GRANT SELECT, INSERT, UPDATE ON `ecommerce_zapatos`.`pedido` TO 'cajero'@'%';
GRANT SELECT, INSERT, UPDATE ON `ecommerce_zapatos`.`detalle_pedido` TO 'cajero'@'%';
GRANT SELECT, INSERT, UPDATE ON `ecommerce_zapatos`.`factura` TO 'cajero'@'%';
GRANT SELECT ON `ecommerce_zapatos`.`cliente` TO 'cajero'@'%';
GRANT SELECT ON `ecommerce_zapatos`.`producto` TO 'cajero'@'%';
GRANT SELECT ON `ecommerce_zapatos`.`presentacion` TO 'cajero'@'%';
GRANT SELECT ON `ecommerce_zapatos`.`combo` TO 'cajero'@'%';

-- USUARIO ANALISTA
CREATE USER IF NOT EXISTS 'analista'@'%' IDENTIFIED BY 'contr4s3n4';
-- Acceso de solo lectura y ejecución de rutinas en la BD
GRANT SELECT, SHOW VIEW, SHOW TABLES ON `ecommerce_zapatos`.* TO 'analista'@'%';
GRANT EXECUTE ON `ecommerce_zapatos`.* TO 'analista'@'%';  -- permite ejecutar funciones/procedimientos de la BD

-- USUARIO DESARROLLADOR
CREATE USER IF NOT EXISTS 'desarrollador'@'%' IDENTIFIED BY 'contr4s3n4';
GRANT CREATE TEMPORARY TABLES, LOCK TABLES, ALTER, DROP, INDEX ON `ecommerce_zapatos`.* TO 'desarrollador'@'%';

-- 2) LIMITAR MAX_QUERIES_PER_HOUR = 50 para todos excepto desarrollador (desarrollador = sin límite)
ALTER USER 'admin'@'%' WITH MAX_QUERIES_PER_HOUR 50;
ALTER USER 'cajero'@'%' WITH MAX_QUERIES_PER_HOUR 50;
ALTER USER 'analista'@'%' WITH MAX_QUERIES_PER_HOUR 50;
-- 0 = sin límite
ALTER USER 'desarrollador'@'%' WITH MAX_QUERIES_PER_HOUR 0;

-- 3) PROCEDIMIENTO: Ver mis pedidos (por cliente)
DELIMITER $$
CREATE PROCEDURE `ecommerce_zapatos`.`VerMisPedidos`(IN p_id_cliente INT)
BEGIN
  SELECT * FROM `ecommerce_zapatos`.`pedido` WHERE id_cliente = p_id_cliente;
END $$
DELIMITER ;

-- Conceder ejecución del procedimiento (si no diste EXECUTE a todo el esquema antes)
GRANT EXECUTE ON PROCEDURE `ecommerce_zapatos`.`VerMisPedidos` TO 'cajero'@'%';
GRANT EXECUTE ON PROCEDURE `ecommerce_zapatos`.`VerMisPedidos` TO 'analista'@'%';

-- 4) FUNCIÓN: Calcular total mensual
DELIMITER $$
CREATE FUNCTION `ecommerce_zapatos`.`CalcularTotalMensual`(p_mes INT, p_anio INT)
RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN
  DECLARE total_mes DECIMAL(10,2);
  SELECT SUM(total) INTO total_mes
  FROM `ecommerce_zapatos`.`factura`
  WHERE MONTH(fecha) = p_mes AND YEAR(fecha) = p_anio;
  RETURN IFNULL(total_mes, 0);
END $$
DELIMITER ;

-- Conceder ejecución de la función
GRANT EXECUTE ON FUNCTION `ecommerce_zapatos`.`CalcularTotalMensual` TO 'analista'@'%';
GRANT EXECUTE ON FUNCTION `ecommerce_zapatos`.`CalcularTotalMensual` TO 'cajero'@'%';


FLUSH PRIVILEGES;
