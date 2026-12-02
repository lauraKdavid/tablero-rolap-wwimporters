CREATE TABLE Fecha_E1 (
ID_Fecha SMALLINT,
Fecha DATETIME, 
Dia TINYINT, 
Mes VARCHAR(20), 
Anioa SMALLINT,
Numero_semana_ISO TINYINT,
PRIMARY KEY(ID_Fecha));

CREATE TABLE Producto_E1 (
ID_Producto_DWH SMALLINT,
ID_Producto_T SMALLINT, 
Nombre VARCHAR(100),
Marca VARCHAR(30), 
Color VARCHAR(10), 
Necesitarefrigeracion BOOLEAN, 
Dias_tiempo_entrega SMALLINT, 
cantidad_por_salida INT, 
Precio_minorista_recomendado FLOAT, 
Impuesto FLOAT,
Precio_unitario FLOAT,
PRIMARY KEY(ID_Producto_DWH));

CREATE TABLE Proveedor_E1 (
ID_Proveedor_DWH SMALLINT,
ID_Proveedor_T SMALLINT, 
Nombre VARCHAR(100),
Categoria VARCHAR(30), 
Contacto_principal VARCHAR (10), 
Dias_pago SMALLINT, 
Codigo_postal VARCHAR(15), 
PRIMARY KEY(ID_Proveedor_DWH));

CREATE TABLE Cliente_E1 (
ID_Cliente_DWH SMALLINT,
ID_Cliente_T SMALLINT,
Nombre VARCHAR(100),
ClienteFactura INT,
ID_CiudadEntrega_DWH SMALLINT,
LimiteCredito FLOAT,
FechaAperturaCuenta DATETIME,
Diaspago SMALLINT,
NombreGrupoCompra VARCHAR(30),
NombreCategoria VARCHAR(15),
PRIMARY KEY(ID_Cliente_DWH));

CREATE TABLE Tipo_Transaccion_E1 (
ID_Tipo_transaccion_DWH SMALLINT,
ID_Tipo_transaccion_T SMALLINT,
Tipo VARCHAR(15),
PRIMARY KEY(ID_Tipo_transaccion_DWH));


CREATE TABLE Hecho_Movimiento_E1 (
ID_Fecha SMALLINT,
ID_Producto_DWH SMALLINT,
ID_Proveedor_DWH SMALLINT,
ID_Cliente_DWH SMALLINT,
ID_Tipo_transaccion_DWH SMALLINT,
Cantidad INT,
PRIMARY KEY(ID_Fecha, ID_Producto_DWH, ID_Proveedor_DWH, ID_Cliente_DWH, ID_Tipo_transaccion_DWH));

INSERT INTO Fecha_E1 
    ( ID_Fecha, Fecha, Dia, Mes, Anioa, Numero_semana_ISO )
VALUES 
    ( 1,'1998-01-23 12:45:56', 23, 'Jan', 1998, 5),
    ( 2,'1993-02-12 07:45:56', 12, 'Feb', 1993, 2);


INSERT INTO Producto_E1
    ( ID_Producto_DWH, ID_Producto_T, Nombre, Marca, Color, Necesitarefrigeracion , Dias_tiempo_entrega, cantidad_por_salida , Precio_minorista_recomendado, Impuesto , Precio_unitario  )
VALUES 
    ( 1, 12, 'florpapel', 'dd','rojo', True , 12, 8, 4850.00 , 19.00, 3850.00 ),
    ( 2, 23,'carroplastico', 'tt', 'azul', False, 12, 4 , 3200.00 , 19.00, 2700.00);

INSERT INTO Proveedor_E1
    ( ID_Proveedor_DWH, ID_Proveedor_T, Nombre, Categoria, Contacto_principal, Dias_pago, Codigo_postal )
VALUES 
    (1, 3, 'floresyb', 'perecederos', '3142688937', 15 , '0011821'),
    (2, 4, 'juguetitos' , 'jugueteria', '3115833525', 22, '0018242');

INSERT INTO Cliente_E1
    ( ID_Cliente_DWH, ID_Cliente_T, Nombre, ClienteFactura,  ID_CiudadEntrega_DWH, LimiteCredito, FechaAperturaCuenta, Diaspago, NombreGrupoCompra, NombreCategoria )
VALUES 
    (1, 3, 'laura', '001', 010203, 550000.00 , '2026-01-23 12:45:56',  10 , 'adec', 'minorista' ),
    (2, 4, 'juan' , '002', 010603, 1000000.00, '2026-01-24 10:34:15', 10 , 'fed' , 'mayorista' );


INSERT INTO Tipo_Transaccion_E1
    (ID_Tipo_transaccion_DWH, ID_Tipo_transaccion_T, Tipo )
VALUES 
    (1, 3, 'credito' ),
    (2, 4, 'decontado');
    
INSERT INTO Hecho_Movimiento_E1 
    ( ID_Fecha, ID_Producto_DWH, ID_Proveedor_DWH, ID_Cliente_DWH, ID_Tipo_transaccion_DWH, Cantidad )
VALUES 
    ( 1, 1, 1, 1, 1, 50 ),
    ( 2, 2, 2, 2, 2, 120 );
    
SELECT 
    c.Nombre AS Nombre_Cliente,
    p.Nombre AS Nombre_Proveedor,
    t.Tipo AS Tipo_Transaccion,
    SUM(h.Cantidad) AS Total_Productos_Movidos
FROM 
    Hecho_Movimiento_E1 h
JOIN 
    Fecha_E1 f ON h.ID_Fecha = f.ID_Fecha
JOIN 
    Cliente_E1 c ON h.ID_Cliente_DWH = c.ID_Cliente_DWH
JOIN 
    Proveedor_E1 p ON h.ID_Proveedor_DWH = p.ID_Proveedor_DWH
JOIN 
    Tipo_Transaccion_E1 t ON h.ID_Tipo_transaccion_DWH = t.ID_Tipo_transaccion_DWH
WHERE 
    f.Fecha BETWEEN '1990-01-01 00:00:00' AND '1999-12-31 23:59:59'
GROUP BY 
    c.Nombre, 
    p.Nombre, 
    t.Tipo;










