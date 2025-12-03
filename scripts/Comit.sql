use Salvador_Matus_Eliam;

START TRANSACTION;

INSERT INTO producto (nombre, codigo, descriptcion, precio, fecha_creacion, fecha_actualizacion, quien_creo, quien_actualizo, estado)
VALUES ('Teclado Mecánico', 1001, 'Teclado con retroiluminación RGB', 899, '2025-01-01', '2025-01-05', 'admin', 'admin', TRUE);

INSERT INTO producto (nombre, codigo, descriptcion, precio, fecha_creacion, fecha_actualizacion, quien_creo, quien_actualizo, estado)
VALUES ('Mouse Inalámbrico', 1002, 'Mouse ergonómico inalámbrico 1600 DPI', 350, '2025-01-02', '2025-01-05', 'admin', 'admin', TRUE);

INSERT INTO producto (nombre, codigo, descriptcion, precio, fecha_creacion, fecha_actualizacion, quien_creo, quien_actualizo, estado)
VALUES ('Monitor 24"', 1003, 'Monitor LED Full HD 24 pulgadas', 2400, '2025-01-03', '2025-01-06', 'admin', 'admin', TRUE);

INSERT INTO producto (nombre, codigo, descriptcion, precio, fecha_creacion, fecha_actualizacion, quien_creo, quien_actualizo, estado)
VALUES ('Laptop 14"', 1004, 'Laptop 8GB RAM, SSD 256GB', 9000, '2025-01-04', '2025-01-07', 'admin', 'admin', TRUE);

INSERT INTO producto (nombre, codigo, descriptcion, precio, fecha_creacion, fecha_actualizacion, quien_creo, quien_actualizo, estado)
VALUES ('Audífonos Bluetooth', 1005, 'Audífonos con cancelación de ruido', 1300, '2025-01-05', '2025-01-08', 'admin', 'admin', TRUE);


COMMIT;