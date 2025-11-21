bx3f4yiddrzdcbjkeals


-- ------------------------------------------------------
-- 0. Eliminar tablas en orden para no romper FK
-- ------------------------------------------------------
DROP TABLE IF EXISTS pagos;
DROP TABLE IF EXISTS orden_detalle;
DROP TABLE IF EXISTS ordenes;
DROP TABLE IF EXISTS carrito;
DROP TABLE IF EXISTS productos;
DROP TABLE IF EXISTS categorias;
DROP TABLE IF EXISTS usuarios;

-- ------------------------------------------------------
-- 1. TABLA USUARIOS
-- ------------------------------------------------------
CREATE TABLE usuarios (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(150) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    password VARCHAR(200) NOT NULL,
    fecha_registro TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO usuarios (nombre, email, password) VALUES
('Carlos López', 'carlos@gmail.com', '12345'),
('Ana Torres', 'ana@gmail.com', '12345'),
('Javier Ruiz', 'javier@gmail.com', '12345'),
('Yamali Gonzalez', 'byamali@gmail.com', '12345');
-- ------------------------------------------------------
-- 2. TABLA CATEGORIAS
-- ------------------------------------------------------
CREATE TABLE categorias (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(150) NOT NULL,
    descripcion TEXT
);

INSERT INTO categorias (nombre, descripcion) VALUES
('Tecnología', 'Artículos electrónicos'),
('Ropa', 'Moda para hombres y mujeres'),
('Hogar', 'Artículos para el hogar'),
('Juguetes', 'Juegos y accesorios para niños');

-- ------------------------------------------------------
-- 3. TABLA PRODUCTOS
-- ------------------------------------------------------
CREATE TABLE productos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(200) NOT NULL,
    descripcion TEXT,
    precio DECIMAL(10,2) NOT NULL,
    stock INT NOT NULL,
    imagen VARCHAR(255),
    categoria_id INT,
    FOREIGN KEY (categoria_id) REFERENCES categorias(id)
);

INSERT INTO productos (nombre, descripcion, precio, stock, imagen, categoria_id) VALUES
('Laptop HP', 'Laptop para oficina', 650.50, 10, 'laptop.jpg', 1),
('Smartphone Samsung', 'Gama media', 350.00, 25, 'samsung.jpg', 1),
('Camisa Azul', 'Talla M', 15.99, 50, 'camisa.jpg', 2),
('Sartén Antiadherente', 'Marca T-Fal', 22.90, 30, 'sarten.jpg', 3),
('Muñeca Barbie', 'Edición Clásica', 18.50, 20, 'barbie.jpg', 4);

-- ------------------------------------------------------
-- 4. TABLA CARRITO
-- ------------------------------------------------------
CREATE TABLE carrito (
    id INT AUTO_INCREMENT PRIMARY KEY,
    usuario_id INT NOT NULL,
    producto_id INT NOT NULL,
    cantidad INT DEFAULT 1,
    fecha_agregado TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id),
    FOREIGN KEY (producto_id) REFERENCES productos(id)
);

INSERT INTO carrito (usuario_id, producto_id, cantidad) VALUES
(1, 1, 1),
(1, 3, 2),
(2, 2, 1);

-- ------------------------------------------------------
-- 5. TABLA ORDENES
-- ------------------------------------------------------
CREATE TABLE ordenes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    usuario_id INT NOT NULL,
    fecha TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    total DECIMAL(10,2) NOT NULL,
    estado VARCHAR(50) DEFAULT 'pendiente',
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id)
);

INSERT INTO ordenes (usuario_id, total, estado) VALUES
(1, 680.50, 'pagada'),
(2, 350.00, 'pendiente');

-- ------------------------------------------------------
-- 6. TABLA ORDEN DETALLE
-- ------------------------------------------------------
CREATE TABLE orden_detalle (
    id INT AUTO_INCREMENT PRIMARY KEY,
    orden_id INT NOT NULL,
    producto_id INT NOT NULL,
    cantidad INT NOT NULL,
    precio DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (orden_id) REFERENCES ordenes(id),
    FOREIGN KEY (producto_id) REFERENCES productos(id)
);

INSERT INTO orden_detalle (orden_id, producto_id, cantidad, precio) VALUES
(1, 1, 1, 650.50),
(1, 3, 2, 15.99),
(2, 2, 1, 350.00);

-- ------------------------------------------------------
-- 7. TABLA PAGOS
-- ------------------------------------------------------
CREATE TABLE pagos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    orden_id INT NOT NULL,
    metodo VARCHAR(50) NOT NULL,
    monto DECIMAL(10,2) NOT NULL,
    fecha TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    estado VARCHAR(50) DEFAULT 'completado',
    FOREIGN KEY (orden_id) REFERENCES ordenes(id)
);

INSERT INTO pagos (orden_id, metodo, monto, estado) VALUES
(1, 'tarjeta', 680.50, 'completado');
