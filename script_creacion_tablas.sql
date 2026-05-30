-- ============================================================
-- MINI-PROYECTO: Sistema básico de biblioteca académica
-- Archivo: script_creacion_tablas.sql
-- Descripción: Creación de tablas, restricciones e índices
-- ============================================================

-- Eliminar tablas si existen (orden inverso de dependencias)
DROP TABLE IF EXISTS prestamos;
DROP TABLE IF EXISTS libros;
DROP TABLE IF EXISTS autores;
DROP TABLE IF EXISTS categorias;
DROP TABLE IF EXISTS usuarios;

-- ============================================================
-- TABLA: usuarios
-- Propósito: almacenar los datos de los usuarios de la biblioteca
-- ============================================================
CREATE TABLE usuarios (
    id_usuario   SERIAL PRIMARY KEY,           -- Clave primaria autoincremental
    nombre       VARCHAR(100) NOT NULL,         -- Nombre completo, obligatorio
    apellido     VARCHAR(100) NOT NULL,         -- Apellido, obligatorio
    correo       VARCHAR(150) NOT NULL UNIQUE,  -- Correo único por usuario (regla negocio)
    telefono     VARCHAR(20),                   -- Teléfono opcional
    fecha_registro DATE NOT NULL DEFAULT CURRENT_DATE  -- Fecha en que se registró
);

-- Índice en correo para búsquedas rápidas por correo
CREATE INDEX idx_usuarios_correo ON usuarios(correo);

-- ============================================================
-- TABLA: autores
-- Propósito: almacenar los autores de los libros
-- ============================================================
CREATE TABLE autores (
    id_autor     SERIAL PRIMARY KEY,           -- Clave primaria autoincremental
    nombre       VARCHAR(100) NOT NULL,         -- Nombre del autor, obligatorio
    apellido     VARCHAR(100) NOT NULL,         -- Apellido del autor, obligatorio
    nacionalidad VARCHAR(80)                    -- Nacionalidad, opcional
);

-- ============================================================
-- TABLA: categorias
-- Propósito: clasificación temática de los libros
-- ============================================================
CREATE TABLE categorias (
    id_categoria SERIAL PRIMARY KEY,           -- Clave primaria autoincremental
    nombre       VARCHAR(100) NOT NULL UNIQUE,  -- Nombre de categoría, único y obligatorio
    descripcion  TEXT                           -- Descripción opcional de la categoría
);

-- ============================================================
-- TABLA: libros
-- Propósito: almacenar los libros disponibles en la biblioteca
-- ============================================================
CREATE TABLE libros (
    id_libro     SERIAL PRIMARY KEY,                             -- Clave primaria autoincremental
    titulo       VARCHAR(200) NOT NULL,                          -- Título del libro, obligatorio
    isbn         VARCHAR(20) NOT NULL UNIQUE,                    -- ISBN único por libro (regla negocio)
    anio_pub     INT CHECK (anio_pub > 1400 AND anio_pub <= EXTRACT(YEAR FROM CURRENT_DATE)), -- Año de publicación con rango válido
    id_autor     INT NOT NULL REFERENCES autores(id_autor)       -- Clave foránea: autor principal del libro
                    ON DELETE RESTRICT ON UPDATE CASCADE,
    id_categoria INT NOT NULL REFERENCES categorias(id_categoria) -- Clave foránea: categoría del libro
                    ON DELETE RESTRICT ON UPDATE CASCADE
);

-- Índice en ISBN para búsquedas rápidas
CREATE INDEX idx_libros_isbn ON libros(isbn);
-- Índice en autor para JOINs frecuentes
CREATE INDEX idx_libros_autor ON libros(id_autor);

-- ============================================================
-- TABLA: prestamos
-- Propósito: registro de los préstamos realizados
-- ============================================================
CREATE TABLE prestamos (
    id_prestamo          SERIAL PRIMARY KEY,                           -- Clave primaria autoincremental
    id_usuario           INT NOT NULL REFERENCES usuarios(id_usuario)  -- Clave foránea: usuario que solicita
                            ON DELETE RESTRICT ON UPDATE CASCADE,
    id_libro             INT NOT NULL REFERENCES libros(id_libro)      -- Clave foránea: libro prestado
                            ON DELETE RESTRICT ON UPDATE CASCADE,
    fecha_prestamo       DATE NOT NULL DEFAULT CURRENT_DATE,           -- Fecha en que se realiza el préstamo
    fecha_esperada_dev   DATE NOT NULL,                                 -- Fecha en que se espera la devolución
    fecha_real_dev       DATE,                                          -- Fecha real de devolución (NULL si no devuelto)
    estado               VARCHAR(10) NOT NULL DEFAULT 'ACTIVO'         -- Estado del préstamo
                            CHECK (estado IN ('ACTIVO', 'DEVUELTO', 'VENCIDO')),
    -- Restricción: la fecha esperada de devolución debe ser >= fecha de préstamo
    CONSTRAINT chk_fechas CHECK (fecha_esperada_dev >= fecha_prestamo)
);

-- Índice en usuario para consultas de préstamos por usuario
CREATE INDEX idx_prestamos_usuario ON prestamos(id_usuario);
-- Índice en libro para consultas de libros prestados
CREATE INDEX idx_prestamos_libro ON prestamos(id_libro);
-- Índice en estado para filtrar préstamos activos/vencidos rápidamente
CREATE INDEX idx_prestamos_estado ON prestamos(estado);
