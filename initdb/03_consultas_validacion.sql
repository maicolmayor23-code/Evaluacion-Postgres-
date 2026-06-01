-- ===================================
-- 1. Listar libros con autor y categoria
-- ===================================
SELECT
    libros.titulo,
    autores.nombre AS autor,
    categorias.nombre AS categoria
FROM biblioteca.libros
JOIN biblioteca.autores
    ON libros.id_autor = autores.id_autor
JOIN biblioteca.categorias
    ON libros.id_categoria = categorias.id_categoria;

-- ===================================
-- 2. Listar prestamos activos
-- ===================================
SELECT *
FROM biblioteca.prestamos
WHERE estado = 'ACTIVO';

-- ===================================
-- 3. Consultar prestamos de un usuario
-- ===================================
SELECT
    usuarios.nombre,
    libros.titulo,
    prestamos.estado
FROM biblioteca.prestamos
JOIN biblioteca.usuarios
    ON prestamos.id_usuario = usuarios.id_usuario
JOIN biblioteca.libros
    ON prestamos.id_libro = libros.id_libro
WHERE usuarios.nombre = 'Juan Perez';

-- ===================================
-- 4. Libros sin prestamos activos
-- ===================================
SELECT titulo
FROM biblioteca.libros
WHERE id_libro NOT IN (
    SELECT id_libro
    FROM biblioteca.prestamos
    WHERE estado = 'ACTIVO'
);

-- ===================================
-- 5. Contar prestamos por usuario
-- ===================================
SELECT
    usuarios.nombre,
    COUNT(prestamos.id_prestamo) AS cantidad_prestamos
FROM biblioteca.usuarios
LEFT JOIN biblioteca.prestamos
    ON usuarios.id_usuario = prestamos.id_usuario
GROUP BY usuarios.nombre;

-- ===================================
-- 6. Consultar prestamos vencidos
-- ===================================
SELECT *
FROM biblioteca.prestamos
WHERE fecha_esperada_devolucion < '2026-05-29'
AND estado = 'ACTIVO';

-- ===================================
-- 7. Mostrar libros prestados y fecha de devolucion
-- ===================================
SELECT
    libros.titulo,
    prestamos.fecha_esperada_devolucion
FROM biblioteca.prestamos
JOIN biblioteca.libros
    ON prestamos.id_libro = libros.id_libro;

-- ===================================
-- 8. Usuarios ordenados por prestamos
-- ===================================
SELECT
    usuarios.nombre,
    COUNT(prestamos.id_prestamo) AS cantidad_prestamos
FROM biblioteca.usuarios
LEFT JOIN biblioteca.prestamos
    ON usuarios.id_usuario = prestamos.id_usuario
GROUP BY usuarios.nombre
ORDER BY cantidad_prestamos DESC;