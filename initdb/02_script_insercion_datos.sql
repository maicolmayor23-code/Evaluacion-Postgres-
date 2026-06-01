-- =========================
-- INSERTAR USUARIOS
-- =========================
INSERT INTO biblioteca.usuarios (nombre, correo)
VALUES
('Juan Perez', 'juan@gmail.com'),
('Maria Lopez', 'maria@gmail.com'),
('Carlos Gomez', 'carlos@gmail.com'),
('Ana Torres', 'ana@gmail.com'),
('Laura Martinez', 'laura@gmail.com');

-- =========================
-- INSERTAR AUTORES
-- =========================
INSERT INTO biblioteca.autores (nombre, nacionalidad)
VALUES
('Gabriel Garcia Marquez', 'Colombia'),
('Paulo Coelho', 'Brasil'),
('George Orwell', 'Reino Unido'),
('J.K. Rowling', 'Reino Unido');

-- =========================
-- INSERTAR CATEGORIAS
-- =========================
INSERT INTO biblioteca.categorias (nombre)
VALUES
('Literatura'),
('Programacion'),
('Historia'),
('Ciencia Ficcion');

-- =========================
-- INSERTAR LIBROS
-- =========================
INSERT INTO biblioteca.libros (
    titulo,
    isbn,
    id_autor,
    id_categoria
)
VALUES
('Cien años de soledad', 'ISBN001', 1, 1),
('El alquimista', 'ISBN002', 2, 1),
('1984', 'ISBN003', 3, 4),
('Harry Potter', 'ISBN004', 4, 1);

-- =========================
-- INSERTAR PRESTAMOS
-- =========================
INSERT INTO biblioteca.prestamos (
    id_usuario,
    id_libro,
    fecha_prestamo,
    fecha_esperada_devolucion,
    fecha_real_devolucion,
    estado
)
VALUES
(1, 1, '2026-05-20', '2026-05-30', NULL, 'ACTIVO'),
(2, 2, '2026-05-10', '2026-05-20', '2026-05-18', 'DEVUELTO'),
(3, 3, '2026-05-01', '2026-05-10', NULL, 'VENCIDO'),
(1, 2, '2026-05-25', '2026-06-05', NULL, 'ACTIVO');