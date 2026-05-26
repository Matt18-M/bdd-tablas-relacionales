--insertar libros
INSERT INTO libros (codigo, titulo, pagina) VALUES
('L001', 'Cien años de soledad', 496),
('L002', 'La casa de los espíritus', 400),
('L003', 'La ciudad y los perros', 450),
('L004', 'El amor en los tiempos del cólera', 368),
('L005', 'Más allá del invierno', 344);

--insertar datos autores
INSERT INTO autores (id, nombre, pais) VALUES
(1, 'Gabriel García Márquez', 'Colombia'),
(2, 'Isabel Allende', 'Chile'),
(3, 'Mario Vargas Llosa', 'Perú');


--insertar libro autor
INSERT INTO libro_autor (la_libro_codigo_fk, la_autor_id_fk, anio_publicacion) VALUES
('L001', 1, 1967),   
('L004', 1, 1985),   

('L002', 2, 1982),
('L005', 2, 2017), 

('L003', 3, 1963);  


--Actualizar precios de tabla libros
UPDATE libros SET precio = 45.99 WHERE codigo = 'L001';  
UPDATE libros SET precio = 38.50 WHERE codigo = 'L002';  
UPDATE libros SET precio = 42.75 WHERE codigo = 'L003';  
UPDATE libros SET precio = 35.90 WHERE codigo = 'L004';  
UPDATE libros SET precio = 52.99 WHERE codigo = 'L005';

--inserts datos adicionales
--libros
INSERT INTO libros (codigo, titulo, pagina) VALUES
('L006', 'La chica del tren', 400),
('L007', 'Verity', 350);

--autores
INSERT INTO autores (id, nombre, pais) VALUES
(4, 'Paula Hawkins', 'Reino Unido'),
(5, 'Colleen Hoover', 'Estados Unidos');

--relacion entre tablas
INSERT INTO libro_autor (la_libro_codigo_fk, la_autor_id_fk, anio_publicacion) VALUES
('L005', 4, 2021),
('L006', 5, 2023);

--update precios
UPDATE libros SET precio = 28.99 WHERE codigo = 'L006';
UPDATE libros SET precio = 24.99 WHERE codigo = 'L007';