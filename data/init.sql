-- Base de datos de ejemplo para TFG
-- Sistema de gestión de inventario simple

CREATE DATABASE IF NOT EXISTS inventario_tfg;
USE inventario_tfg;

-- Tabla de productos
CREATE TABLE productos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    descripcion TEXT,
    precio DECIMAL(10,2),
    stock INT DEFAULT 0,
    fecha_creacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Tabla de proveedores
CREATE TABLE proveedores (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    email VARCHAR(100),
    telefono VARCHAR(20),
    direccion TEXT
);

-- Datos de ejemplo
INSERT INTO productos (nombre, descripcion, precio, stock) VALUES
('Portátil Dell XPS 13', 'Ultrabook 13 pulgadas', 1299.99, 15),
('Monitor LG 27 4K', 'Monitor IPS 4K UHD', 399.99, 23),
('Teclado Mecánico Logitech', 'Teclado RGB switches blue', 89.99, 47),
('Ratón Logitech MX Master', 'Ratón inalámbrico profesional', 99.99, 31),
('Disco SSD Samsung 1TB', 'SSD NVMe M.2', 129.99, 56),
('Webcam Logitech C920', 'Webcam Full HD 1080p', 79.99, 12),
('Auriculares Sony WH-1000XM4', 'Cancelación de ruido', 349.99, 8),
('Cable HDMI 2.1', 'Cable HDMI 2m', 15.99, 120),
('Hub USB-C 7 puertos', 'Hub multipuerto', 45.99, 34),
('Adaptador USB-C a HDMI', 'Adaptador 4K 60Hz', 24.99, 67);

INSERT INTO proveedores (nombre, email, telefono, direccion) VALUES
('TechDistributor SA', 'ventas@techdist.com', '912345678', 'Calle Mayor 123, Madrid'),
('Informática Global', 'pedidos@infoglobal.com', '933456789', 'Av. Diagonal 456, Barcelona'),
('Suministros IT', 'info@sumit.com', '954567890', 'Calle Sierpes 789, Sevilla');

-- Vista de resumen
CREATE VIEW resumen_inventario AS
SELECT 
    COUNT(*) as total_productos,
    SUM(stock) as unidades_totales,
    SUM(precio * stock) as valor_total_inventario
FROM productos;
