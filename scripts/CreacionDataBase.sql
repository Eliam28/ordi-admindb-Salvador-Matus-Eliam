use Salvador_Matus_Eliam;

CREATE TABLE producto (
  id INT PRIMARY KEY AUTO_INCREMENT,
  nombre VARCHAR(50),
  codigo INT,
  descriptcion TEXT,
  precio INT,
  fecha_creacion DATE,
  fecha_actualizacion DATE,
  quien_creo VARCHAR(50),
  quien_actualizo VARCHAR(50),
  estado BOOLEAN
);

CREATE TABLE almacen (
  id INT PRIMARY KEY AUTO_INCREMENT,
  nombre VARCHAR(50),
  ciudad VARCHAR(50),
  fecha_creacion DATE,
  fecha_actualizacion DATE,
  quien_creo VARCHAR(50),
  quien_actualizo VARCHAR(50),
  estado BOOLEAN
);

CREATE TABLE empleado (
  id INT PRIMARY KEY AUTO_INCREMENT,
  nombre VARCHAR(50),
  apellido VARCHAR(50),
  correo VARCHAR(50),
  fecha_creacion DATE,
  fecha_actualizacion DATE,
  quien_creo VARCHAR(50),
  quien_actualizo VARCHAR(50),
  estado BOOLEAN
);

CREATE TABLE clinetes (
  id INT PRIMARY KEY AUTO_INCREMENT,
  numero INT,
  correo VARCHAR(50),
  fecha_creacion DATE,
  fecha_actualizacion DATE,
  quien_creo VARCHAR(50),
  quien_actualizo VARCHAR(50),
  estado BOOLEAN
);

CREATE TABLE provedores (
  id INT PRIMARY KEY AUTO_INCREMENT,
  numero INT,
  correo VARCHAR(50),
  fecha_creacion DATE,
  fecha_actualizacion DATE,
  quien_creo VARCHAR(50),
  quien_actualizo VARCHAR(50),
  estado BOOLEAN
);

CREATE TABLE compra (
  id INT PRIMARY KEY AUTO_INCREMENT,
  cantidad INT,
  fecha_pedido DATE,
  fecha_actualizacion DATE,
  total INT,
  id_empleado INT,
  id_provedores INT,
  fecha_creacion DATE,
  quien_actaulizo VARCHAR(50),
  estado BOOLEAN,
  FOREIGN KEY (id_empleado) REFERENCES empleado(id),
  FOREIGN KEY (id_provedores) REFERENCES provedores(id)
);

CREATE TABLE pedido (
  id INT PRIMARY KEY AUTO_INCREMENT,
  cantidad INT,
  fecha_pedido DATE,
  fecha_actualizacion DATE,
  total INT,
  id_empleado INT,
  id_cliente INT,
  fecha_creacion DATE,
  quien_actaulizo VARCHAR(50),
  estado BOOLEAN,
  FOREIGN KEY (id_empleado) REFERENCES empleado(id),
  FOREIGN KEY (id_cliente) REFERENCES clinetes(id)
);

CREATE TABLE producto_almacen (
  id INT PRIMARY KEY AUTO_INCREMENT,
  id_producto INT,
  id_alamacen INT,
  FOREIGN KEY (id_producto) REFERENCES producto(id),
  FOREIGN KEY (id_alamacen) REFERENCES almacen(id)
);

CREATE TABLE compra_producto (
  id INT PRIMARY KEY AUTO_INCREMENT,
  id_producto INT,
  id_compra INT,
  FOREIGN KEY (id_producto) REFERENCES producto(id),
  FOREIGN KEY (id_compra) REFERENCES compra(id)
);

CREATE TABLE pedido_producto (
  id INT PRIMARY KEY AUTO_INCREMENT,
  id_producto INT,
  id_pedido INT,
  FOREIGN KEY (id_producto) REFERENCES producto(id),
  FOREIGN KEY (id_pedido) REFERENCES pedido(id)
);
