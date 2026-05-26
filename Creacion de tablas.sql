-- Crear tabla libros
CREATE TABLE libros (
    codigo VARCHAR(5) PRIMARY KEY,
    titulo VARCHAR(50) NOT NULL,
    pagina INT NOT NULL
);

-- Crear tabla autores
CREATE TABLE autores (
    id INT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    pais VARCHAR(30) NOT NULL
);


--Parte 3
CREATE TABLE libro_autor (
    la_libro_codigo_fk VARCHAR(5) NOT NULL,
    la_autor_id_fk INT NOT NULL,
    anio_publicacion INT NOT NULL,
    
    -- Clave compuesta
    PRIMARY KEY (la_libro_codigo_fk, la_autor_id_fk),
    
    FOREIGN KEY (la_libro_codigo_fk) REFERENCES libros(codigo) ON DELETE CASCADE,
    FOREIGN KEY (la_autor_id_fk) REFERENCES autores(id) ON DELETE CASCADE
);


--parte 6 (modificar tabla ibros)
ALTER TABLE libros 
ADD COLUMN precio DOUBLE PRECISION;