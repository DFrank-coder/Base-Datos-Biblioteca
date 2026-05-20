
-- CREACION DE LA BASE DE DATOS SOLICITADA --

CREATE DATABASE Biblioteca;
GO

-- USO DE LA BASE DE DATOS CREADA --
USE Biblioteca
GO

-- TABLA DE AUTORES --
-- Guarda informacion de loa autores de los lilbros --

CREATE TABLE Autores (
ID_Autor INT PRIMARY KEY NOT NULL,
Nombre VARCHAR(100) NOT NULL,
Apellido VARCHAR(100) NOT NULL
);
GO

-- TABLA DE LIBROS --
-- Asociacion de un autor a cada libro --

CREATE TABLE Libros (
ID_Libro INT PRIMARY KEY,
Titulo VARCHAR(100),
ID_Autor INT,
Año_Publicacion INT,
FOREIGN KEY (ID_Autor) REFERENCES Autores(ID_Autor)
);
GO

-- TABLA DE PRESTAMOS --
-- Guarda los prestamos que se realizaron de cada libro --

CREATE TABLE Prestamos (
ID_Prestamo INT PRIMARY KEY,
ID_Libro INT,
Fecha_Prestamo DATE,
Fecha_Devolucion DATE NULL,
FOREIGN KEY (ID_Libro) REFERENCES Libros(ID_Libro)
);
GO

-- INSERCION DE DATOS DE AUTORES --

INSERT INTO Autores VALUES
(1,'Gabriel','Garcia Marquez');
INSERT INTO Autores VALUES
(2,'Jorge Luis','Borges');
INSERT INTO Autores VALUES
(3,'Julio','Cortazar');

-- INSERCION DE DATOS DE LIBROS --

INSERT INTO Libros VALUES
(1,'Cien años de soledad',1,1967);
INSERT INTO Libros VALUES
(2,'El Aleph',2,1949);
INSERT INTO Libros VALUES
(3,'Rayuela',3,1963);
INSERT INTO Libros VALUES
(4,'Libro Moderno',1,2005);

-- INSERCION DE DATOS DE PRESTAMOS --

INSERT INTO Prestamos VALUES
(1,1,'2024-01-10',NULL);
INSERT INTO Prestamos VALUES
(2,2,'2024-02-15','2024-02-20');
INSERT INTO Prestamos VALUES
(3,4,'2024-03-01',NULL);
GO


-- CONSULTAS --

-- Cantidad de libros por autor
SELECT Autores.Nombre, Autores.Apellido, COUNT(Libros.ID_Libro) AS Cantidad_Libros
FROM Autores
LEFT JOIN Libros ON Autores.ID_Autor = Libros.ID_Autor
GROUP BY Autores.Nombre, Autores.Apellido;

-- Libros que nunca fueron prestados
SELECT Libros.Titulo
FROM Libros
LEFT JOIN Prestamos ON Libros.ID_Libro = Prestamos.ID_Libro
WHERE Prestamos.ID_Prestamo IS NULL;

-- Préstamos activos con título del libro y autor
SELECT Libros.Titulo, Autores.Nombre, Autores.Apellido, Prestamos.Fecha_Prestamo
FROM Prestamos
INNER JOIN Libros ON Prestamos.ID_Libro = Libros.ID_Libro
INNER JOIN Autores ON Libros.ID_Autor = Autores.ID_Autor
WHERE Prestamos.Fecha_Devolucion IS NULL;

-- Días que lleva prestado cada libro sin devolver
SELECT Libros.Titulo, 
       Prestamos.Fecha_Prestamo,
       DATEDIFF(DAY, Prestamos.Fecha_Prestamo, GETDATE()) AS Dias_Prestado
FROM Prestamos
INNER JOIN Libros ON Prestamos.ID_Libro = Libros.ID_Libro
WHERE Prestamos.Fecha_Devolucion IS NULL;

-- Filtrar los libros segun solicitan --
SELECT *
FROM Libros
WHERE Año_Publicacion > 2000;

-- Mostrar prestamos que no se han devuelto --
SELECT *
FROM Prestamos
WHERE Fecha_Devolucion IS NULL;

-- Mostrar libros junto a sus autores --
SELECT Libros.Titulo, Autores.Nombre, Autores.Apellido
FROM Libros
INNER JOIN Autores
ON Libros.ID_Autor = Autores.ID_Autor;


-- ACTUALIZAR DATOS --

-- Actualizacion de fecha de devolucion de un libro --
UPDATE Prestamos
SET Fecha_Devolucion = '2024-03-10'
WHERE ID_Prestamo = 1;

-- ELIMINAR REGISTROS --

-- Eliminar autor que no tiene libro asociado --
DELETE 
FROM Autores
WHERE ID_Autor = 3
AND ID_Autor NOT IN (SELECT ID_Autor FROM Libros);


-- Visualizar la tabla Autores luego de eliminar --
SELECT *
FROM Autores

