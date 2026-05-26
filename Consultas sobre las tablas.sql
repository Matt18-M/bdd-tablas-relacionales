--consultas
SELECT * FROM libros;
SELECT * FROM autores;

SELECT * FROM libro_autor;


--consulta 1
SELECT 
    l.titulo AS "Título del Libro",
    a.nombre AS "Nombre del Autor",
    a.pais AS "País",
    la.anio_publicacion AS "Año de Publicación"
FROM libros l
INNER JOIN libro_autor la ON l.codigo = la.la_libro_codigo_fk
INNER JOIN autores a ON la.la_autor_id_fk = a.id
ORDER BY l.titulo;

--consulta 2
SELECT 
    l.titulo AS "Título del Libro",
    la.anio_publicacion AS "Año de Publicación"
FROM libros l
INNER JOIN libro_autor la ON l.codigo = la.la_libro_codigo_fk
WHERE la.anio_publicacion > 2020
ORDER BY la.anio_publicacion;

--consulta 3
SELECT 
    a.nombre AS "Nombre del Autor",
    a.pais AS "País"
FROM autores a
WHERE a.pais = 'Colombia';

--consulta 4
SELECT 
    l.titulo AS "Título del Libro",
    a.nombre AS "Autor",
    la.anio_publicacion AS "Año de Publicación"
FROM libros l
INNER JOIN libro_autor la ON l.codigo = la.la_libro_codigo_fk
INNER JOIN autores a ON la.la_autor_id_fk = a.id
ORDER BY la.anio_publicacion DESC;

--consulta 5
SELECT 
    a.id AS "ID Autor",
    a.nombre AS "Nombre del Autor",
    COUNT(la.la_libro_codigo_fk) AS "Número de Libros"
FROM autores a
LEFT JOIN libro_autor la ON a.id = la.la_autor_id_fk
GROUP BY a.id, a.nombre
ORDER BY COUNT(la.la_libro_codigo_fk) DESC;

--consulta 6
SELECT 
    titulo AS "Título del Libro",
    precio AS "Precio (USD)"
FROM libros
WHERE precio IS NOT NULL
ORDER BY precio DESC;