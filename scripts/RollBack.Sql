use Salvador_Matus_Eliam;

CREATE UNIQUE INDEX idx_usuario_email_unique ON producto(codigo);

START TRANSACTION;

INSERT INTO producto (nombre, codigo, descriptcion, precio, fecha_creacion, fecha_actualizacion, quien_creo, quien_actualizo, estado)
VALUES ('USB 64GB', 1006, 'USB 3.0 de 64GB', 200, '2025-01-06', '2025-01-09', 'admin', 'admin', TRUE);

INSERT INTO producto (nombre, codigo, descriptcion, precio, fecha_creacion, fecha_actualizacion, quien_creo, quien_actualizo, estado)
VALUES ('Disco Duro 1TB', 1007, 'Disco duro externo de 1TB', 1200, '2025-01-07', '2025-01-10', 'admin', 'admin', TRUE);

INSERT INTO producto (nombre, codigo, descriptcion, precio, fecha_creacion, fecha_actualizacion, quien_creo, quien_actualizo, estado)
VALUES ('Silla Gamer', 1008, 'Silla ergonómica con soporte lumbar', 2500, '2025-01-08', '2025-01-11', 'admin', 'admin', TRUE);

INSERT INTO producto (nombre, codigo, descriptcion, precio, fecha_creacion, fecha_actualizacion, quien_creo, quien_actualizo, estado)
VALUES ('Webcam HD', 1008, 'Cámara web 1080p alta definición', 500, '2025-01-09', '2025-01-12', 'admin', 'admin', TRUE); -- Al ser un indice unico no se puede repetir y se repite con lo anterior

INSERT INTO producto (nombre, codigo, descriptcion, precio, fecha_creacion, fecha_actualizacion, quien_creo, quien_actualizo, estado)
VALUES ('Impresora Multifuncional', 1010, 'Impresora con escáner y WiFi', 1600, '2025-01-10', '2025-01-13', 'admin', 'admin', TRUE);

COMMIT;