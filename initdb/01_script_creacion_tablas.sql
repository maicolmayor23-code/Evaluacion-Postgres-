CREATE SCHEMA IF NOT EXISTS biblioteca;

-- =========================
-- TABLA: usuarios
-- =========================
CREATE TABLE IF NOT EXISTS biblioteca.usuarios (
    id_usuario SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    correo VARCHAR(150) NOT NULL UNIQUE,
    fecha_registro DATE DEFAULT CURRENT_DATE
);

-- =========================
-- TABLA: autores
-- =========================
CREATE TABLE IF NOT EXISTS biblioteca.autores (
    id_autor SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    nacionalidad VARCHAR(100)
);

-- =========================
-- TABLA: categorias
-- =========================
CREATE TABLE IF NOT EXISTS biblioteca.categorias (
    id_categoria SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL UNIQUE
);

-- =========================
-- TABLA: libros
-- =========================
CREATE TABLE IF NOT EXISTS biblioteca.libros (
    id_libro SERIAL PRIMARY KEY,
    titulo VARCHAR(150) NOT NULL,
    isbn VARCHAR(20) NOT NULL UNIQUE,
    id_autor INT NOT NULL,
    id_categoria INT NOT NULL,

    CONSTRAINT fk_autor
        FOREIGN KEY (id_autor)
        REFERENCES biblioteca.autores(id_autor)
        ON DELETE CASCADE
        ON UPDATE CASCADE,

    CONSTRAINT fk_categoria
        FOREIGN KEY (id_categoria)
        REFERENCES biblioteca.categorias(id_categoria)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

-- =========================
-- TABLA: prestamos
-- =========================
CREATE TABLE IF NOT EXISTS biblioteca.prestamos (
    id_prestamo SERIAL PRIMARY KEY,
    id_usuario INT NOT NULL,
    id_libro INT NOT NULL,
    fecha_prestamo DATE DEFAULT CURRENT_DATE,
    fecha_esperada_devolucion DATE NOT NULL,
    fecha_real_devolucion DATE,
    estado VARCHAR(20) NOT NULL
        CHECK (estado IN ('ACTIVO', 'DEVUELTO', 'VENCIDO')),

    CONSTRAINT fk_usuario
        FOREIGN KEY (id_usuario)
        REFERENCES biblioteca.usuarios(id_usuario)
        ON DELETE CASCADE
        ON UPDATE CASCADE,

    CONSTRAINT fk_libro
        FOREIGN KEY (id_libro)
        REFERENCES biblioteca.libros(id_libro)
        ON DELETE CASCADE
        ON UPDATE CASCADE,

    -- Validar fechas
    CONSTRAINT chk_fechas
        CHECK (
            fecha_esperada_devolucion >= fecha_prestamo
        )
);

-- =========================
-- ÍNDICES
-- =========================
CREATE INDEX IF NOT EXISTS idx_usuarios_correo
ON biblioteca.usuarios (correo);

CREATE INDEX IF NOT EXISTS idx_libros_isbn
ON biblioteca.libros (isbn);

CREATE INDEX IF NOT EXISTS idx_prestamos_usuario
ON biblioteca.prestamos (id_usuario);

CREATE INDEX IF NOT EXISTS idx_prestamos_libro
ON biblioteca.prestamos (id_libro);