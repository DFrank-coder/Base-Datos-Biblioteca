# Base de Datos de Biblioteca — SQL Server

Base de datos relacional para gestión de biblioteca desarrollada en SQL Server.

## Descripción

Modelo relacional con 3 tablas normalizadas que permite registrar autores, libros y préstamos. Incluye inserción de datos de ejemplo, consultas con JOIN, actualización y eliminación de registros.

## Estructura de tablas

- **Autores** — ID, nombre y apellido de cada autor
- **Libros** — título, año de publicación y relación con su autor
- **Préstamos** — fecha de préstamo y devolución de cada libro

## Consultas incluidas

- Libros publicados después del año 2000
- Préstamos sin devolver
- Libros con sus autores usando INNER JOIN
- Cantidad de libros por autor con GROUP BY
- Libros que nunca fueron prestados con LEFT JOIN
- Préstamos activos con título, autor y fecha
- Días que lleva prestado cada libro usando DATEDIFF

## Operaciones

- INSERT de autores, libros y préstamos
- UPDATE para registrar devolución de un libro
- DELETE para eliminar autores sin libros asociados usando subconsulta

## Tecnologías

- SQL Server
- T-SQL

## Autor

Franco Alejandro Gallegillo  
[GitHub](https://github.com/DFrank-coder)
