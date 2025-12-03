-- Seleccionar la base de datos
USE Salvador_Matus_Eliam;

-- ===========================
-- ELIMINAR ROLES SI YA EXISTEN
-- ===========================
DROP ROLE IF EXISTS AdminBase;
DROP ROLE IF EXISTS Almacenista;
DROP ROLE IF EXISTS Aux_de_almacen;

-- ===========================
-- CREAR ROLES
-- ===========================
CREATE ROLE AdminBase;
CREATE ROLE Almacenista;
CREATE ROLE Aux_de_almacen;

-- ===========================
-- ASIGNAR PRIVILEGIOS A LOS ROLES
-- ===========================
GRANT CREATE, ALTER, SELECT ON Salvador_Matus_Eliam.* TO AdminBase;
GRANT CREATE, SELECT ON Salvador_Matus_Eliam.* TO Almacenista;
GRANT SELECT ON Salvador_Matus_Eliam.* TO Aux_de_almacen;

-- ===========================
-- ELIMINAR USUARIOS SI YA EXISTEN
-- ===========================
DROP USER IF EXISTS 'Juan'@'%';
DROP USER IF EXISTS 'Eliam'@'%';
DROP USER IF EXISTS 'Kevin'@'%';

-- ===========================
-- CREAR USUARIOS
-- ===========================
CREATE USER 'Juan'@'%' IDENTIFIED BY 'J123';
CREATE USER 'Eliam'@'%' IDENTIFIED BY 'E123';
CREATE USER 'Kevin'@'%' IDENTIFIED BY 'K123';

-- ===========================
-- ASIGNAR ROLES A LOS USUARIOS
-- ===========================
GRANT AdminBase TO 'Juan'@'%';
GRANT Almacenista TO 'Eliam'@'%';
GRANT Aux_de_almacen TO 'Kevin'@'%';

-- ===========================
-- ASIGNAR ROL POR DEFECTO
-- ===========================
SET DEFAULT ROLE AdminBase TO 'Juan'@'%';
SET DEFAULT ROLE Almacenista TO 'Eliam'@'%';
SET DEFAULT ROLE Aux_de_almacen TO 'Kevin'@'%';



