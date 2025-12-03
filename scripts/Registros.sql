use Salvador_Matus_Eliam;

INSERT INTO producto (nombre, codigo, descriptcion, precio, fecha_creacion, fecha_actualizacion, quien_creo, quien_actualizo, estado)
VALUES
('Laptop', 1010, 'Laptop de oficina', 12000, '2024-01-01', '2024-01-02', 'admin', 'admin', TRUE),
('Mouse', 1011, 'Mouse inalámbrico', 300, '2024-01-03', '2024-01-04', 'admin', 'admin', TRUE),
('Teclado', 1012, 'Teclado mecánico', 900, '2024-01-05', '2024-01-06', 'admin', 'admin', TRUE),
('Monitor', 1013, 'Monitor 24 pulgadas', 2500, '2024-01-07', '2024-01-08', 'admin', 'admin', TRUE),
('USB 32GB', 1014, 'Memoria USB', 150, '2024-01-09', '2024-01-10', 'admin', 'admin', TRUE);


INSERT INTO almacen (nombre, ciudad, fecha_creacion, fecha_actualizacion, quien_creo, quien_actualizo, estado)
VALUES
('Almacen Norte', 'Monterrey', '2024-01-01', '2024-01-02', 'admin', 'admin', TRUE),
('Almacen Sur', 'CDMX', '2024-01-03', '2024-01-04', 'admin', 'admin', TRUE),
('Almacen Centro', 'Guadalajara', '2024-01-05', '2024-01-06', 'admin', 'admin', TRUE),
('Bodega 1', 'Puebla', '2024-01-07', '2024-01-08', 'admin', 'admin', TRUE),
('Bodega 2', 'Toluca', '2024-01-09', '2024-01-10', 'admin', 'admin', TRUE);


INSERT INTO empleado (nombre, apellido, correo, fecha_creacion, fecha_actualizacion, quien_creo, quien_actualizo, estado)
VALUES
('Carlos', 'Gomez', 'carlos@correo.com', '2024-01-01', '2024-01-02', 'admin', 'admin', TRUE),
('Ana', 'Lopez', 'ana@correo.com', '2024-01-03', '2024-01-04', 'admin', 'admin', TRUE),
('Luis', 'Martinez', 'luis@correo.com', '2024-01-05', '2024-01-06', 'admin', 'admin', TRUE),
('Maria', 'Perez', 'maria@correo.com', '2024-01-07', '2024-01-08', 'admin', 'admin', TRUE),
('Jorge', 'Hernandez', 'jorge@correo.com', '2024-01-09', '2024-01-10', 'admin', 'admin', TRUE);


INSERT INTO clinetes (numero, correo, fecha_creacion, fecha_actualizacion, quien_creo, quien_actualizo, estado)
VALUES
(1, 'cliente1@mail.com', '2024-01-01', '2024-01-02', 'admin', 'admin', TRUE),
(2, 'cliente2@mail.com', '2024-01-03', '2024-01-04', 'admin', 'admin', TRUE),
(3, 'cliente3@mail.com', '2024-01-05', '2024-01-06', 'admin', 'admin', TRUE),
(4, 'cliente4@mail.com', '2024-01-07', '2024-01-08', 'admin', 'admin', TRUE),
(5, 'cliente5@mail.com', '2024-01-09', '2024-01-10', 'admin', 'admin', TRUE);


INSERT INTO provedores (numero, correo, fecha_creacion, fecha_actualizacion, quien_creo, quien_actualizo, estado)
VALUES
(101, 'prov1@mail.com', '2024-01-01', '2024-01-02', 'admin', 'admin', TRUE),
(102, 'prov2@mail.com', '2024-01-03', '2024-01-04', 'admin', 'admin', TRUE),
(103, 'prov3@mail.com', '2024-01-05', '2024-01-06', 'admin', 'admin', TRUE),
(104, 'prov4@mail.com', '2024-01-07', '2024-01-08', 'admin', 'admin', TRUE),
(105, 'prov5@mail.com', '2024-01-09', '2024-01-10', 'admin', 'admin', TRUE);


INSERT INTO compra (cantidad, fecha_pedido, fecha_actualizacion, total, id_empleado, id_provedores, fecha_creacion, quien_actaulizo, estado)
VALUES
(10, '2024-02-01', '2024-02-02', 5000, 1, 1, '2024-02-01', 'admin', TRUE),
(20, '2024-02-03', '2024-02-04', 9000, 2, 2, '2024-02-03', 'admin', TRUE),
(15, '2024-02-05', '2024-02-06', 7500, 3, 3, '2024-02-05', 'admin', TRUE),
(8,  '2024-02-07', '2024-02-08', 3000, 4, 4, '2024-02-07', 'admin', TRUE),
(5,  '2024-02-09', '2024-02-10', 1500, 5, 5, '2024-02-09', 'admin', TRUE);


INSERT INTO pedido (cantidad, fecha_pedido, fecha_actualizacion, total, id_empleado, id_cliente, fecha_creacion, quien_actaulizo, estado)
VALUES
(2, '2024-03-01', '2024-03-02', 24000, 1, 1, '2024-03-01', 'admin', TRUE),
(1, '2024-03-03', '2024-03-04', 300,    2, 2, '2024-03-03', 'admin', TRUE),
(3, '2024-03-05', '2024-03-06', 2700,   3, 3, '2024-03-05', 'admin', TRUE),
(4, '2024-03-07', '2024-03-08', 10000,  4, 4, '2024-03-07', 'admin', TRUE),
(2, '2024-03-09', '2024-03-10', 500,    5, 5, '2024-03-09', 'admin', TRUE);


INSERT INTO producto_almacen (id_producto, id_alamacen)
VALUES
(1, 1),
(2, 1),
(3, 2),
(4, 3),
(5, 4);


INSERT INTO compra_producto (id_producto, id_compra)
VALUES
(1, 1),
(2, 2),
(3, 3),
(4, 4),
(5, 5);


INSERT INTO pedido_producto (id_producto, id_pedido)
VALUES
(1, 1),
(2, 2),
(3, 3),
(4, 4),
(5, 5);
