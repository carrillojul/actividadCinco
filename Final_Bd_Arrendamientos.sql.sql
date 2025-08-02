CREATE DATABASE UrbanoHogar
GO

USE UrbanoHogar
GO

CREATE TABLE Propietarios 
	(idPropietarios int primary key,
	NombreComp varchar(30),
	correo varchar(30),
	Nrotel varchar(15)
);


INSERT INTO Propietarios (idPropietarios, NombreComp, correo, Nrotel) 
VALUES
(1, 'JULIO CARRILLO', 'carrillojulio456@gmail.com', '3028630819'),
(2, 'JUAN GUIRAL', 'juanguiral2000@gmail.com', '3150002230'),
(3, 'JHONATAN CARDONA', 'jhoncar23@gmail.com', '3123450985'),
(4, 'LEONARD BELTRAN', 'leo_ber22@gmail.com', '3142456791'),
(5, 'JAVIER GALLEGO', 'javigalileo1@gmail.com', '3240985209'),
(6, 'EIDER RENTERIA', 'eiderr12@outlook.com', '3105504912'),
(7, 'JUAN ORTEGA', 'JORTEGA12@hotmail.com', '3505512323'),
(8, 'CARLOS PEREZ', 'carlos.perez.g@gmail.com', '3001234567'),
(9, 'ANA RESTREPO', 'ana.restrepo.v@gmail.com', '3157654321'),
(10, 'PAULA ORTIZ', 'pau.ort.15@outlook.com', '3151230552')


CREATE TABLE Inquilinos 
	(idInquilinos int PRIMARY KEY,
	NombreComple varchar(30),
	Correo varchar (30),
	Nrotel varchar (10)
	)

INSERT INTO Inquilinos (idInquilinos, NombreComple,Correo,Nrotel)
VALUES
(1, 'JUAN PEREZ', 'juan.perez@email.com', '3001234567'),
(2, 'MARIA GARCIA', 'maria.garcia@email.com', '3012345678'),
(3, 'CARLOS LOPEZ', 'carlos.lopez@email.com', '3023456789'),
(4, 'ANA MARTINEZ', 'ana.martinez@email.com', '3034567890'),
(5, 'PEDRO RODRIGUEZ', 'pedro.r@email.com', '3045678901'),
(6, 'LAURA HERNANDEZ', 'laura.h@email.com', '3056789012'),
(7, 'DIEGO LOPEZ', 'diego.l@email.com', '3067890123'),
(8, 'SOFIA SANCHEZ', 'sofia.s@email.com', '3078901234'),
(9, 'ANDRES ROMERO', 'andres.r@email.com', '3089012345'),
(10, 'VALERIA TORRES', 'valeria.t@email.com', '3090123456')
INSERT INTO Inquilinos (idInquilinos, NombreComple, Correo, Nrotel) VALUES
(11, 'Ana García', 'ana.garcia@email.com', '3001112233'),
(12, 'Luis Fernández', 'luis.f@email.com', '3012223344'),
(13, 'Sofía Pérez', 'sofia.perez@email.com', '3023334455'),
(14, 'Carlos López', 'carlos.lopez@email.com', '3034445566'),
(15, 'Elena Martínez', 'elena.m@email.com', '3045556677'),
(16, 'David Sánchez', 'david.s@email.com', '3056667788'),
(17, 'Laura Romero', 'laura.r@email.com', '3067778899'),
(18, 'Pablo González', 'pablo.g@email.com', '3078889900'),
(19, 'María Díaz', 'maria.diaz@email.com', '3089990011'),
(20, 'Jorge Ruiz', 'jorge.ruiz@email.com', '3090001122'),
(21, 'Isabel Torres', 'isabel.t@email.com', '3101112233'),
(22, 'Ricardo Flores', 'ricardo.f@email.com', '3112223344'),
(23, 'Carmen Vargas', 'carmen.v@email.com', '3123334455'),
(24, 'Miguel Serrano', 'miguel.s@email.com', '3134445566'),
(25, 'Natalia Herrera', 'natalia.h@email.com', '3145556677'),
(26, 'Javier Castro', 'javier.c@email.com', '3156667788'),
(27, 'Clara Ortega', 'clara.o@email.com', '3167778899'),
(28, 'Fernando Gil', 'fernando.g@email.com', '3178889900'),
(29, 'Andrea Ramos', 'andrea.r@email.com', '3189990011'),
(30, 'Sergio Morales', 'sergio.m@email.com', '3190001122');


CREATE TABLE Inmuebles 
	(idInmueble INT PRIMARY KEY,
	Direccion VARCHAR(30),
	TipoDePropiedad VARCHAR(20),
	NroHabitacion INT,
	NroBaños INT,
	AreaMt2 DECIMAL (10, 2),
	Descripcion VARCHAR(50) NOT NULL,
	idPropietarios INT NOT NULL,
	FOREIGN KEY (idPropietarios) REFERENCES Propietarios(idPropietarios)
	);

INSERT INTO Inmuebles (idInmueble, Direccion, TipoDePropiedad, NroHabitacion, NroBaños, AreaMt2, Descripcion, idPropietarios) 
VALUES
(1, 'Calle 10 # 5-12', 'Apartamento', 3, 2, 85.50, 'Amplio apartamento con vista a la ciudad', 1),
(2, 'Carrera 80 # 20-30', 'Casa', 4, 3, 150.00, 'Casa familiar con jardín grande', 2),
(3, 'Avenida 33 # 7-45', 'Apartamento', 2, 1, 60.25, 'Apartamento moderno en zona céntrica', 3),
(4, 'Transversal 78 # 15-60', 'Casa', 5, 4, 200.75, 'Lujosa casa con piscina privada', 4),
(5, 'Calle 50 # 10-22', 'Apartamento', 1, 1, 45.00, 'Estudio ideal para una persona', 5),
(6, 'Carrera 45 # 12-34', 'Casa', 3, 2, 120.00, 'Casa acogedora cerca de parques', 6),
(7, 'Diagonal 60 # 25-11', 'Apartamento', 4, 3, 100.00, 'Apartamento espacioso con balcón', 7),
(8, 'Calle 70 # 3-88', 'Casa', 3, 2, 130.50, 'Casa tradicional con patio interior', 8),
(9, 'Avenida El Poblado # 1-05', 'Apartamento', 2, 2, 70.00, 'Apartamento con excelentes acabados', 9),
(10, 'Carrera 20 # 55-99', 'Casa', 4, 3, 160.00, 'Casa con buena iluminación natural', 10)
INSERT INTO Inmuebles (idInmueble, Direccion, TipoDePropiedad, NroHabitacion, NroBaños, AreaMt2, Descripcion, idPropietarios) VALUES
(11, 'Calle 10 # 5-12', 'Apartamento', 3, 2, 85.50, 'Amplio apartamento con vista a la ciudad', 1),
(12, 'Carrera 80 # 20-30', 'Casa', 4, 3, 150.00, 'Casa familiar con jardín grande', 2),
(13, 'Avenida 33 # 7-45', 'Apartamento', 2, 1, 60.25, 'Apartamento moderno en zona céntrica', 3),
(14, 'Transversal 78 # 15-60', 'Casa', 5, 4, 200.75, 'Lujosa casa con piscina privada', 4),
(15, 'Calle 50 # 10-22', 'Estudio', 1, 1, 45.00, 'Estudio ideal para una persona', 5),
(16, 'Carrera 45 # 12-34', 'Casa', 3, 2, 120.00, 'Casa acogedora cerca de parques', 6),
(17, 'Diagonal 60 # 25-11', 'Apartamento', 4, 3, 100.00, 'Apartamento espacioso con balcón', 7),
(18, 'Calle 70 # 3-88', 'Casa', 3, 2, 130.50, 'Casa tradicional con patio interior', 8),
(19, 'Avenida El Poblado # 1-05', 'Apartamento', 2, 2, 70.00, 'Apartamento con excelentes acabados', 9),
(20, 'Carrera 20 # 55-99', 'Casa', 4, 3, 160.00, 'Casa con buena iluminación natural', 10);
INSERT INTO Inmuebles (idInmueble, Direccion, TipoDePropiedad, NroHabitacion, NroBaños, AreaMt2, Descripcion, idPropietarios) VALUES
(21, 'Calle 25 # 1-01', 'Apartamento', 2, 2, 75.00, 'Apartamento con balcón y buena iluminación', 7),
(22, 'Carrera 15 # 40-50', 'Casa', 3, 2, 110.20, 'Casa con patio trasero y garaje', 3),
(23, 'Avenida Las Palmas # 10-10', 'Local Comercial', 0, 1, 55.00, 'Local ideal para oficina o tienda', 1),
(24, 'Transversal 30 # 2-15', 'Apartamento', 1, 1, 38.75, 'Mini apartamento moderno', 9),
(25, 'Calle 80 # 6-20', 'Casa', 4, 3, 180.00, 'Casa amplia con acabados de lujo', 5),
(26, 'Carrera 50 # 18-30', 'Apartamento', 3, 2, 92.30, 'Apartamento cerca a centros comerciales', 2),
(27, 'Diagonal 75 # 11-44', 'Casa', 2, 1, 95.00, 'Casa pequeña con excelente ubicación', 8),
(28, 'Calle 90 # 14-05', 'Apartamento', 2, 2, 68.50, 'Apartamento reformado con cocina integral', 4),
(29, 'Avenida Oriental # 22-77', 'Oficina', 0, 1, 40.00, 'Oficina con vista panorámica', 10),
(30, 'Carrera 65 # 35-10', 'Casa', 5, 4, 220.50, 'Mansión con grandes zonas verdes', 6);


SELECT P.NombreComp, P.Nrotel, I.TipoDePropiedad, I.Direccion 
FROM Inmuebles AS I
INNER JOIN Propietarios AS P ON I.idPropietarios = P.idPropietarios
---WHERE P.NombreComp = 'JULIO CARRILLO'




CREATE TABLE ContratoDeArriendo 
	(idContratoArriendo INT PRIMARY KEY,
	FechaInicio DATE,
	FechaFin DATE,
	ValorCanon MONEY,
	idInmueble INT,
	idInquilinos INT,
	FOREIGN KEY (idInmueble) REFERENCES Inmuebles (idInmueble),
	FOREIGN KEY (idInquilinos) REFERENCES Inquilinos(idInquilinos)
	)


INSERT INTO ContratoDeArriendo (idContratoArriendo, FechaInicio, FechaFin, ValorCanon, idInmueble, idInquilinos)
VALUES
(1, '2023-01-01', '2024-01-01', 1250000.00, 5, 18),
(2, '2023-02-10', '2024-02-10', 980000.00, 23, 7),
(3, '2023-03-15', '2024-03-15', 1800000.00, 11, 29),
(4, '2023-04-20', '2024-04-20', 2100000.00, 2, 15),
(5, '2023-05-05', '2024-05-05', 750000.00, 19, 4),
(6, '2023-06-01', '2024-06-01', 1400000.00, 8, 21),
(7, '2023-07-08', '2024-07-08', 1100000.00, 27, 10),
(8, '2023-08-12', '2024-08-12', 2500000.00, 14, 3),
(9, '2023-09-01', '2024-09-01', 900000.00, 30, 26),
(10, '2023-10-10', '2024-10-10', 1600000.00, 6, 1),
(11, '2023-11-15', '2024-11-15', 1350000.00, 20, 13),
(12, '2023-12-01', '2024-12-01', 2000000.00, 9, 24),
(13, '2024-01-20', '2025-01-20', 850000.00, 25, 8),
(14, '2024-02-25', '2025-02-25', 1700000.00, 4, 17),
(15, '2024-03-01', '2025-03-01', 1050000.00, 16, 2),
(16, '2024-04-05', '2025-04-05', 2200000.00, 29, 20),
(17, '2024-05-10', '2025-05-10', 1180000.00, 1, 12),
(18, '2024-06-15', '2025-06-15', 1900000.00, 24, 5),
(19, '2024-07-01', '2025-07-01', 920000.00, 10, 27),
(20, '2024-08-08', '2025-08-08', 2600000.00, 18, 6),
(21, '2024-09-12', '2025-09-12', 1550000.00, 7, 22),
(22, '2024-10-18', '2025-10-18', 1200000.00, 26, 19),
(23, '2024-11-01', '2025-11-01', 1850000.00, 12, 9),
(24, '2024-12-05', '2025-12-05', 780000.00, 3, 28),
(25, '2025-01-01', '2026-01-01', 2300000.00, 17, 16),
(26, '2025-02-14', '2026-02-14', 1000000.00, 21, 14),
(27, '2025-03-20', '2026-03-20', 1650000.00, 13, 23),
(28, '2025-04-01', '2026-04-01', 2050000.00, 22, 11),
(29, '2025-05-07', '2026-05-07', 1100000.00, 28, 25),
(30, '2025-06-01', '2026-06-01', 2400000.00, 15, 30)



--ESTA ES UN PRUEBA
SELECT I.idInmueble,
	I.TipoDePropiedad, 
	I.NroHabitacion,
	I.NroBaños,
	I.Direccion, 
	C.idContratoArriendo,
	C.ValorCanon,
	QUI.idInquilinos,
	QUI.NombreComple,
	QUI.Nrotel 
FROM ContratoDeArriendo AS C
	INNER JOIN Inmuebles AS I ON C.idInmueble = I.idInmueble
	INNER JOIN Inquilinos AS QUI ON C.idInmueble = QUI.idInquilinos
WHERE Direccion = 'Avenida Las Palmas # 10-10'




CREATE TABLE PagoArrriendo (
    idPagoArrriendo INT PRIMARY KEY,
    idContratoArriendo INT,
    FechaPago DATE,
    MesArrriendo VARCHAR(10),
    ValorPago MONEY,
    FOREIGN KEY (idContratoArriendo) REFERENCES ContratoDeArriendo(idContratoArriendo)
)

INSERT INTO PagoArrriendo (idPagoArrriendo, idContratoArriendo, FechaPago, MesArrriendo, ValorPago)  
VALUES  
(1, 1, '2023-01-01', 'ENERO', 1250000.00),
(2, 2, '2023-02-10', 'FEBRERO', 980000.00),
(3, 3, '2023-03-15', 'MARZO', 1800000.00),
(4, 4, '2023-04-20', 'ABRIL', 2100000.00),
(5, 5, '2023-05-05', 'MAYO', 750000.00),
(6, 6, '2023-06-01', 'JUNIO', 1400000.00),
(7, 7, '2023-07-08', 'JULIO', 1100000.00),
(8, 8, '2023-08-12', 'AGOSTO', 2500000.00),
(9, 9, '2023-09-01', 'SEPTIEMBRE', 900000.00),
(10, 10, '2023-10-10', 'OCTUBRE', 1600000.00),
(11, 11, '2023-11-15', 'NOVIEMBRE', 1350000.00),
(12, 12, '2023-12-01', 'DICIEMBRE', 2000000.00),
(13, 13, '2024-01-20', 'ENERO', 850000.00),
(14, 14, '2024-02-25', 'FEBRERO', 1700000.00),
(15, 15, '2024-03-01', 'MARZO', 1050000.00),
(16, 16, '2024-04-05', 'ABRIL', 2200000.00),
(17, 17, '2024-05-10', 'MAYO', 1180000.00),
(18, 18, '2024-06-15', 'JUNIO', 1900000.00),
(19, 19,'2024-07-01', 'JULIO', 920000.00),
(20, 20, '2024-08-08', 'AGOSTO', 2600000.00),
(21, 21, '2024-09-12', 'SEPTIEMBRE', 1550000.00),
(22, 22, '2024-10-18', 'OCTUBRE', 1200000.00),
(23, 23, '2024-11-01', 'NOVIEMBRE', 1850000.00),
(24, 24, '2024-12-05', 'DICIEMBRE', 780000.00),
(25, 25, '2025-01-01', 'ENERO', 2300000.00),
(26, 26, '2025-02-14', 'FEBRERO', 1000000.00),
(27, 27, '2025-03-20', 'MARZO', 1650000.00),
(28, 28,'2025-04-01', 'ABRIL', 2050000.00),
(29, 29, '2025-05-07', 'MAYO', 1100000.00),
(30, 30, '2025-06-01', 'JUNIO', 2400000.00)



--PRUEBA
SELECT 
    CA.idContratoArriendo,
    CA.FechaInicio,
    CA.FechaFin,
    CA.ValorCanon,
    CA.idInmueble,
    CA.idInquilinos,
    PA.idPagoArrriendo,
    PA.FechaPago,
    PA.MesArrriendo,
    PA.ValorPago
FROM 
    ContratoDeArriendo AS CA
INNER JOIN 
    PagoArrriendo AS PA
ON 
    CA.idContratoArriendo = PA.idContratoArriendo

	

CREATE TABLE SERVICIOS 
	(idServicios INT PRIMARY KEY,
	 Nomserv varchar(30),
	 DescripcionSer varchar(100),	 
)

INSERT INTO SERVICIOS (idServicios, Nomserv, DescripcionSer) VALUES
(1, 'Administración', 'Cubre el mantenimiento, seguridad y gestión general del inmueble.'),
(2, 'Servicio de Agua', 'Suministro de agua potable para el inmueble.'),
(3, 'Servicio de Energía', 'Suministro de energía eléctrica mensual.'),
(4, 'Servicio de Gas', 'Suministro de gas natural para el inmueble.'),
(5, 'Internet', 'Conexión a internet de alta velocidad.'),
(6, 'Televisión por Cable', 'Acceso a canales de televisión por suscripción.'),
(7, 'Mantenimiento Zonas Comunes', 'Limpieza y cuidado de áreas verdes, pasillos y salones comunales.'),
(8, 'Seguridad 24/7', 'Vigilancia y monitoreo constante del inmueble.'),
(9, 'Recolección de Basura', 'Servicio de gestión y recolección de residuos sólidos.'),
(10, 'Parqueadero', 'Uso de un espacio de estacionamiento asignado.')


CREATE TABLE ServiContrato 
	(idServiContrato INT PRIMARY KEY,
	extraServ BIT NOT NULL, --RESULTADO DE 1 Y 0, DONE 1 ES QUE ESTA INCLUIDO EN EL VALOR DEL CANON Y 0 TIENE COSTO ADICIONAL
	ValorExtra MONEY,
	idInmueble INT,
	idServicios INT,  --EL INMUEBLE PUEDE TENER MAS DE UN SERVICIO
	FOREIGN KEY (idInmueble) REFERENCES Inmuebles(idInmueble),
	FOREIGN KEY (idServicios) REFERENCES SERVICIOS(idServicios)
	)

INSERT INTO ServiContrato (idServiContrato, idInmueble, idServicios, extraServ, ValorExtra)
VALUES
--APARTAMENTO
(1, 1, 1, 1, NULL),   -- INCLUIDA EN EL CANON
(2, 1, 5, 1, NULL),   --INTERNET INCLUIDO EN EL CANON
(3, 1, 3, 0, 80000.00), -- ENERGIA COSTO ADICIONAL
--CASA
(4, 2, 2, 1, NULL),   -- AGUA INCLUIDA EN EL VALOR DEL CANON
(5, 2, 4, 0, 50000.00), --GAS COSTO ADICIONAL
(6, 2, 9, 1, NULL),   --BASURA INCLUIDA
--APARTAMENTE
(7, 3, 1, 1, NULL),   -- ADMINISTRACION INCLUIDA
(8, 3, 5, 0, 60000.00), -- INTERNET COSTO ADICIONAL
-- CASA
(9, 4, 9, 1, 50000.00 ), --RECOLECCION DE BASURA ADICIONAL
(10, 4, 5, 1, NULL), --INTERNET INCLUIDO
(11, 4, 2, 0, 100000.00),--AGUA COSTE ADICIONAL
(12, 4, 3, 0, 60000.00), --ENERGIA COSTE ADICIONAL
(13, 4, 4, 0, 80000.00), --GAS COSTO ADICIONAL
--APARTAMENTO
(14, 5, 1, 1, NULL),   -- ADMINISTRACION INCLUIDA
(15, 5, 5, 1, NULL),   -- INTERNET INCLUIDO
--CASA
(16, 6, 2, 1, NULL),   -- AGUA INCLUIDA
(17, 6, 9, 1, NULL),   --RECOLECCION DE BASURA INCLUIDA
(18, 6, 3, 0, 90000.00), -- ENERGIA COSTE ADICIONAL
--APARTAMENTO
(19, 7, 1, 1, NULL),   -- ADMINISTRACION INCLUIDA
(20, 7, 6, 0, 45000.00), -- TELEVISION POR CABLE COSTE ADICIONAL
-- CASSA
(21, 8, 9, 0, 15000),   --COLECCION DE BASURA COSTE ADICIONAL
(22, 8, 4, 1, NULL),   -- SERVICIO DE GAS INCLUIDO
--APARTAMENTO
(23, 9, 9, 1, NULL),   --RECOLECCION DE BASURA
(24, 9, 3, 1, NULL), -- ENERGIA INCLUIDA
(25, 9, 1, 1, NULL), --ADMINISTRACION INCLUIDA
-- Inmueble 10 (Casa)
(26, 10, 9, 0, 80000.00),  --RECOLECCION DE BASURA COSTO ADICIONAL
(27, 10, 3, 0, 120000.00),  --ENERGIA COSTO ADICIONAL
(28, 10, 4, 0, 40000.00), --GAS COSTO ADICIONAL
-- APARTAMENTO
(29, 11, 1, 1, NULL), --ADMINISTRACION INCLUIDA
(30, 11, 5, 1, NULL), --INTERNET INCLUIDO
-- CASA
(31, 12, 2, 1, NULL), --SERVICIO DE AGUA INCLUIDO
(32, 12, 4, 0, 55000.00), --SERVICIO DE GAS COSTE ADICIONAL
--APARTAMENTO
(33, 13, 1, 1, NULL), --ADMINISTRACION INCLUIDA
(34, 13, 7, 0, 80000.00), --MANTENIMIENTO DE ZONAS COMUNES COSTO ADICIONAL
--CASA
(35, 14, 2, 1, NULL), --SERVICIO DE AGUA INCLUIDO
(36, 14, 3, 0, 70000.00), --SERVICIO DE ENERGIA COSTO EXTRA
--ESTUDIO
(37, 15, 8, 1, NULL), --VIGILANCIA INCLUIDA EN EL CANON
(38, 15, 10, 1, NULL), --PARQUEADERO INCLUIDO EN EL CANON
--CASA
(39, 16, 9, 1, NULL), --RECOLECCION DE BASURA INCLUIDA EN EL CANON
(40, 16, 7, 0, 50000.00), --MANTENIMIENTO DE ZONAS COMUNES
-- APARTAMENTO
(41, 17, 7, 1, NULL), --INCLUIDA EN EL VALOR DEL CANON
(42, 17, 8, 1, NULL), --SEGURIDAD INCLUIDA EN EL VALOR DEL CANON
--CASA
(43, 18, 2, 1, NULL), --NO TIENE NINGUN SERVICIO INCLUIDO EN EL CONTRATO
(44, 18, 5, 1, NULL), 
-- APARTAMENTO
(45, 19, 5, 1, NULL),
(46, 19, 3, 0, 65000.00), --ENERGIA TIENE UN COSTO ADICIONAL
--CASA
(47, 20, 2, 1, NULL), --SERVICIO DE AGUA INCLUIDO
(48, 20, 4, 0, 45000.00), --SERVICIO DE GAS COSTO ADICIONAL
--APARTAMENTO
(49, 21, 1, 1, NULL), --ADMINISTRACION INCLUIDA
(50, 21, 5, 1, NULL), --INTERNET INCLUIDO
-- CASA
(51, 22, 2, 1, NULL), --SERVICIO DE AGUA INCLUIDO
(52, 22, 4, 0, 52000.00), --SERVICIO DE GAS COSTO ADICIONAL
-- LOCAL COMERCIAL
(53, 23, 10, 1, NULL), --PARQUEADERO
(54, 23, 8, 0, 72000.00), --SEGURIDAD DEL LOCAL 
--APARTAMENTO
(55, 24, 1, 1, NULL), --ADMINISTRACION INCLUIDA
(56, 24, 5, 0, 78000.00), --INTERNET COSTO ADICIONAL
-- CASA
(57, 25, 4, 1, NULL), --SERVICIO GAS INCLUIDO
(58, 25, 5, 1, NULL), --SERVICIO DE INTERNET INCLUIDO
--APARTAMENTO
(59, 26, 1, 1, NULL), --TODOS LOS SERVICIOS INCLUIDO
(60, 26, 7, 1, NULL),
-- CASA
(61, 27, 4, 1, NULL), --GAS INCLUIDO EN EL CANON
(62, 27, 3, 0, 48000.00), --ENERGIA VALOR ADICIONAL AL CANON
-- Inmueble 28 (Casa)
(63, 28, 7, 1, NULL), --TODO INCLUIDO
(64, 28, 8, 1, NULL),
-- OFICINA
(65, 29, 9, 1, NULL), --RECOLECCION DE BASURA INCLUIDA
(66, 29, 8, 0, 110000.00), --SEGURIDAD COSTO ADICIONAL
--CASA
(67, 30, 6, 1, NULL), -- TODO INCLUIDO EN EL CONTRATO
(68, 30, 5, 1, NULL),
(69, 30, 4, 1, NULL)