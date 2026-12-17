-- ============================================================
-- Inicialización de la base de datos: tienda_deportiva
-- Práctica de Google Cloud SQL para MySQL 8.0 / 8.4

-- ============================================================

SET NAMES utf8mb4;

CREATE DATABASE IF NOT EXISTS tienda_deportiva
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

USE tienda_deportiva;

-- 1. Creación de la tabla de clientes.
CREATE TABLE IF NOT EXISTS clientes (
    id_cliente           VARCHAR(3)   NOT NULL,
    nombre               VARCHAR(80)  NOT NULL,
    telefono             VARCHAR(25)  NOT NULL,
    direccion            VARCHAR(120),
    ciudad               VARCHAR(60),
    departamento         VARCHAR(60),
    pais                 VARCHAR(50),
    codigo_postal        VARCHAR(15),
    calificacion_credito VARCHAR(12)  NOT NULL,
    id_vendedor          VARCHAR(3),
    id_region            VARCHAR(3),
    comentarios          VARCHAR(255),
    CONSTRAINT pk_clientes PRIMARY KEY (id_cliente),
    CONSTRAINT chk_calificacion_credito
        CHECK (calificacion_credito IN ('EXCELENTE', 'BUENA', 'DEFICIENTE'))
) ENGINE=InnoDB
  DEFAULT CHARACTER SET=utf8mb4
  COLLATE=utf8mb4_unicode_ci;

-- 2. Inserción de 25 clientes.
-- Si se vuelve a importar el archivo, los identificadores ya
-- existentes se conservan sin borrar ni modificar sus datos.
START TRANSACTION;

INSERT INTO clientes (
    id_cliente, nombre, telefono, direccion, ciudad,
    departamento, pais, codigo_postal, calificacion_credito,
    id_vendedor, id_region, comentarios
) VALUES
('201', 'Deportes del Santa', '+51 900 000 001', 'Av. Pacífico 125', 'Nuevo Chimbote', 'Áncash', 'Perú', '02711', 'EXCELENTE', '101', '001', 'Cliente frecuente'),
('202', 'Atletas del Norte', '+51 900 000 002', 'Av. Pardo 340', 'Chimbote', 'Áncash', 'Perú', '02801', 'BUENA', '102', '001', NULL),
('203', 'Mundo Deportivo', '+51 900 000 003', 'Jr. Los Cedros 215', 'Huaraz', 'Áncash', 'Perú', '02001', 'BUENA', '101', '001', 'Compra productos al por mayor'),
('204', 'Deportes Primavera', '+51 900 000 004', 'Av. América 520', 'Trujillo', 'La Libertad', 'Perú', '13001', 'EXCELENTE', '103', '002', NULL),
('205', 'Tienda del Corredor', '+51 900 000 005', 'Av. Balta 410', 'Chiclayo', 'Lambayeque', 'Perú', '14001', 'DEFICIENTE', '103', '002', 'Pago pendiente'),
('206', 'Deportes El Campeón', '+51 900 000 006', 'Av. Grau 180', 'Piura', 'Piura', 'Perú', '20001', 'BUENA', '104', '002', NULL),
('207', 'Equipamiento Andino', '+51 900 000 007', 'Av. El Sol 275', 'Cusco', 'Cusco', 'Perú', '08001', 'EXCELENTE', '105', '003', 'Distribuidor regional'),
('208', 'Atletas del Sur', '+51 900 000 008', 'Av. Ejército 620', 'Arequipa', 'Arequipa', 'Perú', '04001', 'BUENA', '105', '003', NULL),
('209', 'Deportes Altiplano', '+51 900 000 009', 'Jr. Lima 310', 'Puno', 'Puno', 'Perú', '21001', 'DEFICIENTE', '106', '003', 'Requiere revisión de crédito'),
('210', 'Tienda Deportivo Central', '+51 900 000 010', 'Av. Arequipa 845', 'Lima', 'Lima', 'Perú', '15001', 'EXCELENTE', '107', '004', NULL),
('211', 'Fútbol y Más', '+51 900 000 011', 'Av. Brasil 930', 'Lima', 'Lima', 'Perú', '15072', 'EXCELENTE', '107', '004', 'Cliente mayorista'),
('212', 'Accesorios del Atleta', '+51 900 000 012', 'Av. Colonial 425', 'Callao', 'Callao', 'Perú', '07001', 'BUENA', '108', '004', NULL),
('213', 'Deportes de la Selva', '+51 900 000 013', 'Jr. Próspero 160', 'Iquitos', 'Loreto', 'Perú', '16001', 'BUENA', '109', '005', NULL),
('214', 'Rendimiento Deportivo', '+51 900 000 014', 'Jr. Tarapacá 270', 'Tarapoto', 'San Martín', 'Perú', '22201', 'EXCELENTE', '109', '005', 'Solicita catálogo mensual'),
('215', 'Tienda Deportiva Oriente', '+51 900 000 015', 'Av. Centenario 340', 'Pucallpa', 'Ucayali', 'Perú', '25001', 'DEFICIENTE', '110', '005', NULL),
('216', 'Atletas de la Sierra', '+51 900 000 016', 'Jr. Real 520', 'Huancayo', 'Junín', 'Perú', '12001', 'BUENA', '111', '006', 'Compra por temporada'),
('217', 'Deportes Cajamarca', '+51 900 000 017', 'Jr. Amazonas 185', 'Cajamarca', 'Cajamarca', 'Perú', '06001', 'EXCELENTE', '104', '002', NULL),
('218', 'Pasión por el Deporte', '+51 900 000 018', 'Av. San Martín 410', 'Ica', 'Ica', 'Perú', '11001', 'BUENA', '112', '006', NULL),
('219', 'Deportes Frontera', '+51 900 000 019', 'Av. Bolognesi 290', 'Tacna', 'Tacna', 'Perú', '23001', 'DEFICIENTE', '106', '003', 'Venta solo al contado'),
('220', 'Competencia Deportiva', '+51 900 000 020', 'Av. Abancay 765', 'Lima', 'Lima', 'Perú', '15001', 'EXCELENTE', '108', '004', 'Cliente institucional'),
('221', 'Deportes Ecuador', '+593 00 000 0021', 'Av. Amazonas 315', 'Quito', 'Pichincha', 'Ecuador', '170150', 'BUENA', '113', '007', NULL),
('222', 'Atletas de Colombia', '+57 000 000 0022', 'Carrera 15 240', 'Bogotá', 'Bogotá D.C.', 'Colombia', '110111', 'EXCELENTE', '113', '007', 'Cliente internacional'),
('223', 'Deportes de Chile', '+56 0 0000 0023', 'Av. Providencia 580', 'Santiago', 'Región Metropolitana', 'Chile', NULL, 'BUENA', '114', '007', NULL),
('224', 'Mundo del Atletismo', '+54 00 0000 0024', 'Av. Corrientes 710', 'Buenos Aires', NULL, 'Argentina', NULL, 'DEFICIENTE', '114', '007', 'Pendiente de evaluación'),
('225', 'Deportes La Paz', '+591 0 000 0025', NULL, 'La Paz', 'La Paz', 'Bolivia', NULL, 'EXCELENTE', NULL, '007', NULL)
ON DUPLICATE KEY UPDATE id_cliente = clientes.id_cliente;

COMMIT;

-- Consultas de comprobación (ejecutarlas después de importar):
-- USE tienda_deportiva;
-- SHOW TABLES;
-- DESCRIBE clientes;
-- SELECT COUNT(*) AS total_clientes FROM clientes;
-- SELECT * FROM clientes ORDER BY id_cliente;
