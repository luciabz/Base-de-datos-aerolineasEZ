-- Trabajo Practico 1 sentencias SQL
-- Nombre: Lucia Benitez
-- DNI: 46550441
-- Fecha: 5/09/2025

-- creo la base de datos
CREATE DATABASE aerolinea_ez;
-- uso la bd
USE aerolinea_ez;


-- creamos las tablas requeridas en las consignas
-- 1.2 tabla pasajero
CREATE TABLE IF NOT EXISTS pasajero (
    pasajero_id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    apellido VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    tipo_documento VARCHAR(20),
    nro_documento VARCHAR(20),
    fecha_alta TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 1.3 tabla vuelo

CREATE TABLE IF NOT EXISTS vuelo (
    vuelo_id INT AUTO_INCREMENT PRIMARY KEY,
    origen VARCHAR(50),
    destino VARCHAR(50),
    fecha_salida DATETIME,
    fecha_estimada_arribo DATETIME,
    combustible INT DEFAULT 100,
    capacidad INT DEFAULT 150
);

-- 1.4 tabla reserva

CREATE TABLE IF NOT EXISTS reserva (
    reserva_id INT AUTO_INCREMENT PRIMARY KEY,
    pasajero_id INT,
    vuelo_id INT,
    fecha_reserva TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    monto DECIMAL(10,2),
    forma_pago VARCHAR(20) DEFAULT 'Efectivo',
    FOREIGN KEY (pasajero_id) REFERENCES pasajero(pasajero_id),
    FOREIGN KEY (vuelo_id) REFERENCES vuelo(vuelo_id)
);

-- 1.5 Crear tabla avion
CREATE TABLE IF NOT EXISTS avion (
    avion_id INT AUTO_INCREMENT PRIMARY KEY,
    vuelo_id INT,
    marca VARCHAR(50) DEFAULT 'marquita',
    modelo VARCHAR(50) DEFAULT 'modelito',
    anio_contratacion INT,
    activo BOOLEAN DEFAULT TRUE,
    FOREIGN KEY (vuelo_id) REFERENCES vuelo(vuelo_id)
);


-- verifico tablas creadas
SHOW TABLES;



-- 2. Insertamos datos a las tablas creadas
-- 2.1 un solo registro en cada tabla
INSERT INTO pasajero (nombre, apellido, email, tipo_documento, nro_documento) VALUES ('lucia', 'benitez', 'lucia.465@email.com', 'DNI', '46550441');
INSERT INTO vuelo (origen, destino, fecha_salida, fecha_estimada_arribo) VALUES ('misiones', 'paraguay', '2025-09-10 08:00:00', '2025-09-10 09:30:00');
INSERT INTO reserva (pasajero_id, vuelo_id, monto) VALUES (1, 1, 15000.00);
INSERT INTO avion (vuelo_id, marca, modelo, anio_contratacion) VALUES (1, 'flaybondi', 'A460', 2020);

-- 2.2 multiples registros en una misma sentencia
INSERT INTO pasajero (nombre, apellido, email, tipo_documento, nro_documento) VALUES
    ('genaro', 'mazur', 'genaro.pistacho@email.com', 'DNI', '46550443'),
    ('nico', 'Martínez', 'nico.labubu@email.com', 'Pasaporte', 'A1234567');
INSERT INTO vuelo (origen, destino, fecha_salida, fecha_estimada_arribo) VALUES
    ('misiones', 'plumas verdes', '2025-09-11 10:00:00', '2025-09-11 11:45:00'),
    ('misiones', 'Salta', '2025-09-12 12:00:00', '2025-09-12 14:30:00');
INSERT INTO reserva (pasajero_id, vuelo_id, monto) VALUES
    (2, 2, 12000.00),
    (3, 3, 18000.00);
INSERT INTO avion (vuelo_id, marca, modelo, anio_contratacion) VALUES
    (2, 'mercedez', '737', 2021),
    (3, 'avioncito', 'E190', 2019);


-- Verifico datos ingresados

SELECT * FROM pasajero;

SELECT * FROM vuelo;

SELECT * FROM reserva;

SELECT * FROM avion;


-- 3. Modificacion de Tablas
-- 3.1 Agregar columna telefono a pasajero despues de nro_documento
ALTER TABLE pasajero ADD COLUMN telefono VARCHAR(20) AFTER nro_documento;

-- 3.2 Modificar tipo de dato de monto en reserva a FLOAT
ALTER TABLE reserva MODIFY COLUMN monto FLOAT;

-- 3.3 Eliminar columna telefono de pasajero
ALTER TABLE pasajero DROP COLUMN telefono;

-- 3.4 Cambiar nombre de fecha_alta a fecha_registro en pasajero
ALTER TABLE pasajero CHANGE fecha_alta fecha_registro TIMESTAMP DEFAULT CURRENT_TIMESTAMP;

-- 3.5 Agregar columna categoria a reserva despues de monto
ALTER TABLE reserva ADD COLUMN categoria VARCHAR(30) AFTER monto;

-- 3.6 Añadir columna "pais" a vuelo despues de destino
ALTER TABLE vuelo ADD COLUMN pais VARCHAR(50) AFTER destino;

-- 3.7 Modificar tipo de dato de "anio_contratacion" en avion a SMALLINT
ALTER TABLE avion MODIFY COLUMN anio_contratacion SMALLINT;

-- reviso las modificaciones

DESCRIBE pasajero;
DESCRIBE reserva;
DESCRIBE vuelo;
DESCRIBE avion;


-- 4. Gestion de Usuarios y Roles

-- 4.1 Crear usuario usuario_aerolinea con permisos de solo lectura
CREATE USER 'usuario_aerolinea'@'%' IDENTIFIED BY 'aerolineasArgentinas4!'; -- '%' con eso nos permite conectarnos desde cualquier host
GRANT SELECT ON aerolinea_ez.* TO 'usuario_aerolinea'@'%'; -- aplicamos permisos de solo lectura a todas las tablas * de la bd aerolinea_ez

-- 4.2 Crear rol rol_reserva con permisos de lectura, inserciOn y actualizacio sobre pasajero y reserva
CREATE ROLE 'rol_reserva';

GRANT SELECT, INSERT, UPDATE ON aerolinea_ez.pasajero TO 'rol_reserva';

GRANT SELECT, INSERT, UPDATE ON aerolinea_ez.reserva TO 'rol_reserva';

-- 4.3 Crear usuario y asignar rol_reserva
CREATE USER 'luci'@'%' IDENTIFIED BY 'pistachO$46'; -- contraseña con mayuscula, minuscula, numero y caracter especial

GRANT 'rol_reserva' TO 'luci'@'%';


-- 4.4 Modificar permisos del rol_reserva para incluir eliminacion
GRANT DELETE ON aerolinea_ez.pasajero TO 'rol_reserva';
GRANT DELETE ON aerolinea_ez.reserva TO 'rol_reserva';

-- 4.5 Revocar permisos de eliminación del rol_reserva
REVOKE DELETE ON aerolinea_ez.pasajero FROM 'rol_reserva'; 
REVOKE DELETE ON aerolinea_ez.reserva FROM 'rol_reserva';

-- 4.6 Asignar el rol rol_reserva al usuario usuario_aerolinea
GRANT rol_reserva TO 'usuario_aerolinea'@'%';

-- 4.7 Cambiar la contraseña del usuario usuario_aerolinea
ALTER USER 'usuario_aerolinea'@'%' IDENTIFIED BY 'nuevoPistacho%33';



-- 4.8 Eliminar el usuario usuario_aerolinea
DROP USER IF EXISTS 'usuario_aerolinea'@'%';  

-- 4.9 Eliminar el rol rol_reserva
DROP ROLE IF EXISTS rol_reserva;

-- 4.10 Crear usuario usuario_admin con permisos de administrador
CREATE USER 'usuario_admin'@'%' IDENTIFIED BY 'AdminPistacho!44';
GRANT ALL PRIVILEGES ON *.* TO 'usuario_admin'@'%' WITH GRANT OPTION; -- permisos totales en todas las bases de datos y tablas


-- Verificar usuarios 

SELECT User, Host FROM mysql.user WHERE User LIKE 'usuario_%' OR User = 'luci'; -- para ver los usuarios creados



-- 5. Consultas Condicionadas
-- ingreso algunos datos mas para las consultas siguientes
INSERT INTO pasajero (nombre, apellido, email, tipo_documento, nro_documento) VALUES ('luli', 'Gomez', 'luli.gomez@gmail.com', 'DNI', '12345679');
INSERT INTO pasajero (nombre, apellido, email, tipo_documento, nro_documento) VALUES ('andres', 'Gomez', 'andres.gomez@gmail.com', 'DNI', '98765432');

-- 5.1 Pasajeros cuyo apellido sea “Gomez” y email contenga “gmail.com”
SELECT * FROM pasajero WHERE apellido = 'Gomez' AND email LIKE '%gmail.com%';

-- 5.2 Aviones con capacidad >= 150 o <= 300
-- agrego vuelos con diferentes capacidades para la consulta
INSERT INTO vuelo (origen, destino, fecha_salida, fecha_estimada_arribo, combustible, capacidad, pais) VALUES
    ('misiones', 'corrientes', '2025-09-11 10:00:00', '2025-09-11 11:45:00', 1000, 200, 'Argentina'),
    ('misiones', 'santa fe', '2025-09-12 12:00:00', '2025-09-12 14:30:00', 1200, 150, 'Argentina'),
    ('misiones', 'santa fe', '2025-09-12 12:00:00', '2025-09-12 14:30:00', 1200, 120, 'Argentina'), -- vuelo con capacidad 120 para probar el limite
    ('misiones', 'santa fe', '2025-09-12 12:00:00', '2025-09-12 14:30:00', 1200, 400, 'Argentina'); -- vuelo con capacidad 400 para probar el limite

SELECT * FROM vuelo WHERE capacidad >= 150 AND capacidad <= 300; -- uso AND para definir un rango entre 150 y 300
-- OTRA FORMA DE HACERLO
SELECT * FROM vuelo WHERE capacidad >= 150 OR capacidad <= 300; -- uso OR para traer todos los vuelos que cumplan alguna de las dos condiciones



-- 5.3 Reservas con total > 100000 y forma de pago “Tarjeta”
-- agrego reservas con diferentes montos y formas de pago para la consulta
INSERT INTO reserva (pasajero_id, vuelo_id, monto, categoria, fecha_reserva, forma_pago) VALUES
    (2, 2, 120000.00, 'general', '2025-09-10', 'Tarjeta'),
    (3, 3, 18000.00, 'vip', '2025-09-11', 'Tarjeta'),
    (3, 3, 20000.00, 'semivip', '2025-09-11', 'Efectivo');
-- consulta

SELECT * FROM reserva WHERE monto > 100000 AND forma_pago = 'Tarjeta';

-- 5.4. consultas adicionales
-- 5.4 Consulta adicional 1: Pasajeros cuyo nombre comience con 'L' o 'A'
SELECT * FROM pasajero WHERE nombre LIKE 'L%' OR nombre LIKE 'A%'; -- usamos like con % para buscar nombres que comiencen con L o A

-- 5.4 Consulta adicional 2: Vuelos donde salgan de 'misiones' y el destino no sea 'Salta'
SELECT * FROM vuelo WHERE origen = 'misiones' AND destino <> 'Salta';

-- 6. Consultas Ordenadas

-- 6.1 Pasajeros ordenados por fecha_registro descendente y luego por apellido ascendente
SELECT * FROM pasajero ORDER BY fecha_registro DESC, apellido ASC;


-- 6.2 Reservas ordenadas por monto descendente y forma de pago ascendente
SELECT * FROM reserva ORDER BY monto DESC, forma_pago ASC;

-- 6.3 Vuelos ordenados por fecha_salida descendente y capacidad ascendente
SELECT * FROM vuelo ORDER BY fecha_salida DESC, capacidad ASC;

-- 7. Consultas Agrupadas
-- miro las tablas para las consultas y verifico datos
SELECT * FROM pasajero;
SELECT * FROM reserva;

-- 7.1 Total de reservas por pasajero
SELECT pasajero_id, COUNT(*) AS total_reservas FROM reserva GROUP BY pasajero_id; -- agrupo por pasajero y cuento la cantidad de reservas por cada pasajero

-- 7.2 Total de ventas por forma de pago
SELECT forma_pago, SUM(monto) AS total_ventas FROM reserva GROUP BY forma_pago; -- agrupo por forma de pago y sumo el monto total por cada forma de pago

-- 7.3 Cantidad de vuelos que parten de cada aeropuerto de origen
SELECT origen, COUNT(*) AS cantidad_vuelos FROM vuelo GROUP BY origen; 

SELECT * FROM vuelo; -- para ver los origenes disponibles

-- 7.4 Consulta agrupada adicional: cantidad de reservas por vuelo
SELECT vuelo_id, COUNT(*) AS cantidad_reservas FROM reserva GROUP BY vuelo_id; -- agrupo por vuelo y cuento la cantidad de reservas por cada vuelo


-- 8. Operaciones ABM de Datos

-- 8.1 Actualizar el email de un pasajero especifico
UPDATE pasajero SET email = 'luci@gmail.com' WHERE pasajero_id = 1;

-- 8.2 Actualizar una reserva de un vuelo
UPDATE reserva SET monto = 20000, forma_pago = 'Tarjeta' WHERE reserva_id = 1; -- actualizo la reserva con id 1 a un nuevo monto y forma de pago

-- 8.3 Eliminar una reserva especifica
DELETE FROM reserva WHERE reserva_id = 2; -- elimino la reserva del id 2

-- 8.4 Eliminar todos los aviones que no esten activos
SELECT * FROM avion; -- para ver los aviones y sus estados
DELETE FROM avion WHERE activo = FALSE; -- elimino los aviones que no estan activos

-- 8.5 Actualizacion adicional
UPDATE pasajero SET apellido = 'Fernandez' WHERE pasajero_id = 3; -- actualizo el apellido del pasajero 3


-- 8.6 Eliminacion adicional
-- primero elimino la reserva porque esta asociada al pasajero y la llave foranea impide que elimine el pasajero antes q la reserva

DELETE FROM reserva WHERE pasajero_id IN (SELECT pasajero_id FROM pasajero WHERE email LIKE '%email%'); -- elimino las reservas de los pasajeros cuyo email contenga 'email'
DELETE FROM pasajero WHERE email LIKE '%email%'; -- elimino los pasajeros cuyo email contenga 'email'
SELECT * FROM pasajero; -- verifico que se hayan eliminado


-- otra forma de hacerlo usando transacciones
--  por si alguna operacion falla, se puede revertir todo
START TRANSACTION;
DELETE FROM reserva WHERE pasajero_id = 3; -- elimino las reservas del pasajero con id 3 para asi poder eliminarlo sin problemas
DELETE FROM pasajero WHERE pasajero_id = 3;
COMMIT;
-- Si ocurre algun error, podria usar ROLLBACK en vez de COMMIT para deshacer los cambios

-- fin 
