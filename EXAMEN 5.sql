  
----------------------------------
 --PUNTO 1: ArtistaCancion
----------------------------------


CREATE TABLE ArtistaCancion (
 IdInterprete INT,
 NombreInterprete NVARCHAR(50),
 IdPais INT,
 Pais NVARCHAR(50),
 IdCancion INT,
 TituloCancion NVARCHAR(50),
 Idiomas NVARCHAR(MAX), -- ejemplo: "Español, Inglés"
 Ritmo NVARCHAR(50),
);


/* A. FORMAS NORMALES QUE NO CUMPLE:

 1FN: Campo "Idiomas" contiene múltiples valores ("Español, Inglés")
        Viola atomicidad: cada celda debe tener un valor unico

 2FN: Dependencias parciales sobre clave (IdInterprete, IdCancion):
        - NombreInterprete, IdPais, Pais ? dependen solo de IdInterprete
        - TituloCancion, Idiomas, Ritmo ? dependen solo de IdCancion
        No dependen de TODA la clave.

 3FN:   Dependencias transitivas, el atributo Pais no depende directamente de la clave, sino de IdPais, 
        que también es un atributo no clave.*/


----------------------------------
-- b. TABLAS NORMALIZADAS (hasta 3FN):
----------------------------------


CREATE TABLE Interprete (
    Id INT IDENTITY(1,1) PRIMARY KEY, 
    Nombre NVARCHAR(50) NOT NULL,
    IdTipoInterprete INT NOT NULL,
    IdPais INT,
    Foto VARBINARY(MAX),
);

CREATE TABLE Pais (
    Id INT IDENTITY(1,1) PRIMARY KEY, 
    NombrePais NVARCHAR(50)
);

CREATE TABLE Ritmo (
    Id INT IDENTITY(1,1) PRIMARY KEY, 
    Nombre NVARCHAR(50) NOT NULL
);

CREATE TABLE Cancion (
    Id INT IDENTITY(1,1) PRIMARY KEY, 
    Titulo NVARCHAR(50) NOT NULL,
    IdIdioma INT NOT NULL,
    IdRitmo INT, 
);

CREATE TABLE Idioma (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    Idioma NVARCHAR(50)
);

 
----------------------------------
-- 2. Analice la tabla Grabacion del modelo entregado:
----------------------------------

CREATE TABLE Grabacion (
 IdInterpretacion INT IDENTITY(1,1) NOT NULL,
 IdAlbum INT NOT NULL,
 IdFormato INT NOT NULL,
 CONSTRAINT pkGrabacion PRIMARY KEY (IdInterpretacion, IdAlbum,
IdFormato)
);

CREATE TABLE Grabacion (
 IdInterpretacion INT NOT NULL,
 IdAlbum INT NOT NULL,
 IdFormato INT NOT NULL,
 CONSTRAINT pkGrabacion PRIMARY KEY (IdInterpretacion, IdAlbum, IdFormato)
);


/*  RESPUESTA:
    La tabla Grabacion SÍ está en BCNF, La única dependencia funcional es:
    (IdInterpretacion, IdAlbum, IdFormato), que son todos los atributos y son el conjunto es la clave primaria de la tabla, 
    No existe ningún otro determinante que no sean claves cantidatas, entonses,  los determinantes son claves */

CREATE TABLE Grabacion (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    IdInterpretacion INT NOT NULL,
    IdAlbum INT NOT NULL,
    IdFormato INT NOT NULL,
    FOREIGN KEY (IdInterpretacion) REFERENCES Interpretacion(Id),
    UNIQUE (IdInterpretacion, IdAlbum, IdFormato)
);


 
----------------------------------
-- 3. En la base de datos, un productor propone una nueva tabla para registrar campañas de promoción:
----------------------------------

CREATE TABLE Grabacion (
 IdInterpretacion INT IDENTITY(1,1) NOT NULL,
 IdAlbum INT NOT NULL,
 IdFormato INT NOT NULL,
 CONSTRAINT pkGrabacion PRIMARY KEY (IdInterpretacion, IdAlbum,
IdFormato)
)

/* RESPUESTAS: 
    A): Sí, la viola, dentro de la tabla hay dos listas independientes que dependen del mismo campo (IdInterpretacion):
 Una interpretación puede estar en varias plataformas
 Y también puede estar asociada a varios países.
 El problema es que estas dos listas no tienen relación, entonces, cuando se mezclan en una sola tabla, se generan combinaciones que no son necesarias */




  --B): NORMALIZACIÓN (4FN y 5FN):
----------------------------------

CREATE TABLE Formato (
    Id INT PRIMARY KEY,
    Nombre NVARCHAR(100) NOT NULL,
);

CREATE TABLE InterpretacionFormato (
    IdInterpretacion INT NOT NULL,
    IdFormato INT NOT NULL,
    PRIMARY KEY (IdInterpretacion, IdFormato),
    CONSTRAINT fkInterpretacionFormato_IdInterpretacion
        FOREIGN KEY (IdInterpretacion) REFERENCES Interpretacion(Id),
    CONSTRAINT fkInterpretacionFormato_IdFormato
        FOREIGN KEY (IdFormato) REFERENCES Formato(Id)
);

CREATE TABLE InterpretacionPais (
    IdInterpretacion INT NOT NULL,
    IdPais INT NOT NULL,
    PRIMARY KEY (IdInterpretacion, IdPais),
    CONSTRAINT FK_PromPais_Interpretacion 
        FOREIGN KEY (IdInterpretacion) REFERENCES Interpretacion(Id),
    CONSTRAINT FK_PromPais_Pais 
        FOREIGN KEY (IdPais) REFERENCES Pais(Id)
);

