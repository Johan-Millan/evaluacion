-- ============================================================
-- CONSULTA 1: Listar todos los libros con su autor y categoría
-- ============================================================
SELECT
    l.id_libro,
    l.titulo,
    l.isbn,
    l.anio_pub,
    CONCAT(a.nombre, ' ', a.apellido) AS autor,
    c.nombre AS categoria
FROM libros l
    INNER JOIN autores    a ON l.id_autor     = a.id_autor
    INNER JOIN categorias c ON l.id_categoria = c.id_categoria
ORDER BY l.titulo;

-- ============================================================
-- CONSULTA 2: Listar todos los préstamos activos
-- ============================================================
SELECT
    p.id_prestamo,
    CONCAT(u.nombre, ' ', u.apellido) AS usuario,
    l.titulo                           AS libro,
    p.fecha_prestamo,
    p.fecha_esperada_dev
FROM prestamos p
    INNER JOIN usuarios u ON p.id_usuario = u.id_usuario
    INNER JOIN libros   l ON p.id_libro   = l.id_libro
WHERE p.estado = 'ACTIVO'
ORDER BY p.fecha_esperada_dev;

-- ============================================================
-- CONSULTA 3: Consultar los préstamos de un usuario específico
-- (ejemplo: id_usuario = 1, reemplazar con el id deseado)
-- ============================================================
SELECT
    p.id_prestamo,
    l.titulo           AS libro,
    p.fecha_prestamo,
    p.fecha_esperada_dev,
    p.fecha_real_dev,
    p.estado
FROM prestamos p
    INNER JOIN libros l ON p.id_libro = l.id_libro
WHERE p.id_usuario = 1
ORDER BY p.fecha_prestamo DESC;

-- ============================================================
-- CONSULTA 4: Libros que NO tienen préstamos activos
-- ============================================================
SELECT
    l.id_libro,
    l.titulo,
    l.isbn,
    CONCAT(a.nombre, ' ', a.apellido) AS autor
FROM libros l
    INNER JOIN autores a ON l.id_autor = a.id_autor
WHERE l.id_libro NOT IN (
    SELECT id_libro
    FROM prestamos
    WHERE estado = 'ACTIVO'
)
ORDER BY l.titulo;

-- ============================================================
-- CONSULTA 5: Contar cuántos préstamos tiene cada usuario
-- ============================================================
SELECT
    u.id_usuario,
    CONCAT(u.nombre, ' ', u.apellido) AS usuario,
    COUNT(p.id_prestamo)               AS total_prestamos
FROM usuarios u
    LEFT JOIN prestamos p ON u.id_usuario = p.id_usuario
GROUP BY u.id_usuario, u.nombre, u.apellido
ORDER BY total_prestamos DESC;

-- ============================================================
-- CONSULTA 6: Préstamos vencidos según fecha de referencia
-- (se usa CURRENT_DATE como fecha de referencia)
-- ============================================================
SELECT
    p.id_prestamo,
    CONCAT(u.nombre, ' ', u.apellido) AS usuario,
    u.correo,
    l.titulo                           AS libro,
    p.fecha_prestamo,
    p.fecha_esperada_dev,
    (CURRENT_DATE - p.fecha_esperada_dev) AS dias_vencido
FROM prestamos p
    INNER JOIN usuarios u ON p.id_usuario = u.id_usuario
    INNER JOIN libros   l ON p.id_libro   = l.id_libro
WHERE p.estado = 'VENCIDO'
OR (p.estado = 'ACTIVO' AND p.fecha_esperada_dev < CURRENT_DATE)
ORDER BY dias_vencido DESC;

-- ============================================================
-- CONSULTA 7: Libros prestados con fecha esperada de devolución
-- ============================================================
SELECT
    l.titulo                           AS libro,
    CONCAT(u.nombre, ' ', u.apellido) AS prestado_a,
    p.fecha_prestamo,
    p.fecha_esperada_dev,
    p.estado
FROM prestamos p
    INNER JOIN libros   l ON p.id_libro   = l.id_libro
    INNER JOIN usuarios u ON p.id_usuario = u.id_usuario
WHERE p.estado IN ('ACTIVO', 'VENCIDO')
ORDER BY p.fecha_esperada_dev;

-- ============================================================
-- CONSULTA 8: Usuarios ordenados por cantidad de préstamos
-- (de mayor a menor)
-- ============================================================
SELECT
    CONCAT(u.nombre, ' ', u.apellido) AS usuario,
    u.correo,
    COUNT(p.id_prestamo)               AS total_prestamos,
    SUM(CASE WHEN p.estado = 'ACTIVO'   THEN 1 ELSE 0 END) AS activos,
    SUM(CASE WHEN p.estado = 'DEVUELTO' THEN 1 ELSE 0 END) AS devueltos,
    SUM(CASE WHEN p.estado = 'VENCIDO'  THEN 1 ELSE 0 END) AS vencidos
FROM usuarios u
    LEFT JOIN prestamos p ON u.id_usuario = p.id_usuario
GROUP BY u.id_usuario, u.nombre, u.apellido, u.correo
ORDER BY total_prestamos DESC;
