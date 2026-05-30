-- ============================================================
-- MINI-PROYECTO: Sistema básico de biblioteca académica
-- Archivo: script_insercion_datos.sql
-- Descripción: Inserción de datos de prueba
-- ============================================================

-- ============================================================
-- INSERCIÓN: usuarios
-- ============================================================
INSERT INTO usuarios (nombre, apellido, correo, telefono, fecha_registro) VALUES
('Johan',    'Millan',   'johan.millan@gmail.com',   '3241234567', '2025-01-10'),
('Mariana',     'Zapata',  'mariana.zapata@gmail.com',   '3019876543', '2025-02-15'),
('Michell',    'Combita',    'michell.combita@gmail.com',    '3024567890', '2025-03-01'),
('Juan',     'Carlos',   'juan.carlos@gmail.com',    '3031122334', '2025-03-20'),
('Oscar',      'Ruiz',  'oscar.ruiz@gmail.com',    NULL,         '2025-04-05');

-- ============================================================
-- INSERCIÓN: autores
-- ============================================================
INSERT INTO autores (nombre, apellido, nacionalidad) VALUES
('Gabriel',   'García Márquez',  'Colombiano'),
('Isabel',    'Allende',         'Chilena'),
('Jorge','Isaacs',          'Colombiano'),
('Laura',     'Restrepo',            'Colombiano'),
('Date',      'C.J.',            'Británico');

-- ============================================================
-- INSERCIÓN: categorias
-- ============================================================
INSERT INTO categorias (nombre, descripcion) VALUES
('Literatura',         'Obras literarias, novelas y cuentos'),
('Ciencia Ficción',    'Narrativa especulativa y futurista'),
('Bases de Datos',     'Libros técnicos sobre diseño y gestión de BD'),
('Programación',       'Lenguajes de programación y desarrollo de software'),
('Historia',           'Libros sobre historia universal y regional');

-- ============================================================
-- INSERCIÓN: libros
-- ============================================================
INSERT INTO libros (titulo, isbn, anio_pub, id_autor, id_categoria) VALUES
('Cien años de soledad',               '978-0-06-088328-7', 1967, 1, 1),
('El amor en los tiempos del cólera',  '978-0-14-028639-4', 1985, 1, 1),
('La casa de los espíritus',           '978-0-553-38368-4', 1982, 2, 1),
('María',                          '978-0-8021-3030-0', 1867, 3, 1),
('An Introduction to Database Systems','978-0-321-19784-9', 2004, 5, 3),
('Delirio', '978-0-020-16907-8', 2004, 4, 3),
('Poesía',        '978-0-451-45799-5', 1864, 3, 2),
('Historia de Colombia',               '978-958-30-0001-1', 2001, 2, 5);

-- ============================================================
-- INSERCIÓN: prestamos
-- ============================================================
INSERT INTO prestamos (id_usuario, id_libro, fecha_prestamo, fecha_esperada_dev, fecha_real_dev, estado) VALUES
-- Préstamos activos
(1, 1, '2025-05-01', '2025-05-15', NULL,         'ACTIVO'),
(2, 3, '2025-05-10', '2025-05-24', NULL,         'ACTIVO'),
(3, 5, '2025-05-20', '2025-06-03', NULL,         'ACTIVO'),
(4, 7, '2025-05-22', '2025-06-05', NULL,         'ACTIVO'),
-- Préstamos devueltos
(1, 2, '2025-03-01', '2025-03-15', '2025-03-14', 'DEVUELTO'),
(2, 4, '2025-03-10', '2025-03-24', '2025-03-25', 'DEVUELTO'),
(5, 6, '2025-04-01', '2025-04-15', '2025-04-15', 'DEVUELTO'),
-- Préstamos vencidos 
(3, 8, '2025-04-01', '2025-04-15', NULL,         'VENCIDO'),
(4, 2, '2025-04-05', '2025-04-19', NULL,         'VENCIDO'),
(5, 1, '2025-04-10', '2025-04-24', NULL,         'VENCIDO');
