USE UrbanoHogar
GO

--COMANDOS DE INNER JOIN
--INMUEBLA PRIMARY KEY PROPIETARIO FOREIGN KEY
--REFERENCIA DE EL PROPIETARIO Y SU INMUEBLE

SELECT 
	P.idPropietarios,
	P.NombreComp,
	P.Nrotel,
	I.idInmueble,
	I.Direccion,
	I.TipoDePropiedad
FROM Inmuebles AS I
	INNER JOIN Propietarios AS P ON I.idPropietarios = P.idPropietarios


--MODIFICACIONES EN EL NOMBRE DE DE LAS COLUMNAS 

SELECT 
	P.NombreComp AS 'Propietario',
	I.Direccion AS 'Casa_Del_Propieratario',
	I.TipoDePropiedad,
	I.NroHabitacion AS 'Cantidad_de_Habitaciones',
	I.NroBaños AS 'Cantidad_de_Baños'

FROM Inmuebles AS I

INNER JOIN  Propietarios AS P ON I.idPropietarios = P.idPropietarios


select *
from ContratoDeArriendo

--inner join cuanto debe pagar un inquilino por apartamento

SELECT 
QUI.idInquilinos,
QUI.NombreComple,
I.idInmueble,
I.TipoDePropiedad,
C.ValorCanon
FROM ContratoDeArriendo AS C
INNER JOIN Inquilinos AS QUI ON C.idInquilinos = QUI.idInquilinos
INNER JOIN Inmuebles AS I ON C.idInmueble = I.idInmueble
ORDER BY idInquilinos ASC


--PROPIEDAD Y SUS SERVICIOS A PAGAR

SELECT *
FROM ServiContrato
SELECT*
FROM SERVICIOS

SELECT 
	I.TipoDePropiedad AS 'Propiedad',
	S.DescripcionSer AS 'Servicio_a_pagar',
	S.Nomserv AS 'Tipo_De_Servicio',
	SC.ValorExtra AS 'Valor_a_pagar_por_servicios' --EN VEZ DE CERO APARECERA NULL, EN CASO QUE NO DEBA PAGAR O QUE ESTE INCLUIDO EN EL CONTRATO
FROM ServiContrato AS SC

INNER JOIN Inmuebles AS I ON SC.idInmueble = I.idInmueble
INNER JOIN SERVICIOS AS S ON SC.idServicios = S.idServicios

SELECT *
FROM Inmuebles, ContratoDeArriendo, ServiContrato

--CONSULTAS >,<,>=,<=, ¡=,in, between, like, and, or 
--CONSULTAS ">"
SELECT 
	QUI.NombreComple AS 'NombreDelInquilino',
	I.TipoDePropiedad,
	CA.ValorCanon

FROM ContratoDeArriendo AS CA
INNER JOIN Inmuebles AS I ON CA.idInmueble = I.idInmueble
INNER JOIN Inquilinos AS QUI ON CA.idInquilinos = QUI.idInquilinos
WHERE ValorCanon > 2000000


SELECT
    I.Direccion,
    I.AreaMt2,
    P.NombreComp AS NombrePropietario
FROM Inmuebles AS I
INNER JOIN
Propietarios AS P ON I.idPropietarios = P.idPropietarios
WHERE I.AreaMt2 > 150

--CONSULTAS "<"

SELECT
    CA.idContratoArriendo,
    CA.ValorCanon,
    QUI.NombreComple AS 'NombreInquilino'
FROM ContratoDeArriendo AS CA
INNER JOIN Inquilinos AS QUI ON CA.idInquilinos = QUI.idInquilinos
WHERE CA.ValorCanon < 1000000



--CONSULTAS ">="

SELECT
    I.Direccion,
    I.NroHabitacion,
    P.NombreComp AS NombrePropietario
FROM Inmuebles AS I
INNER JOIN Propietarios AS P ON I.idPropietarios = P.idPropietarios
WHERE I.NroHabitacion >= 3

--CONSULTAS "<="

SELECT
    PA.FechaPago,
    PA.ValorPago,
    CA.idContratoArriendo
FROM PagoArrriendo AS PA
INNER JOIN ContratoDeArriendo AS CA ON PA.idContratoArriendo = CA.idContratoArriendo
WHERE PA.FechaPago <= '2023-06-01'

--CONSULTAS "¡="

SELECT
    I.Direccion,
    I.TipoDePropiedad,
    P.NombreComp AS NombrePropietario
FROM Inmuebles AS I
INNER JOIN Propietarios AS P ON I.idPropietarios = P.idPropietarios
WHERE  I.TipoDePropiedad != 'Casa'

--CONSULTAS "in"

SELECT
    I.Direccion,
    I.TipoDePropiedad,
    P.NombreComp AS NombrePropietario
FROM Inmuebles AS I
INNER JOIN  Propietarios AS P ON I.idPropietarios = P.idPropietarios
WHERE I.TipoDePropiedad IN ('Apartamento', 'Estudio')


--CONSULTAS "BETWEEN"

SELECT
    CA.idContratoArriendo,
    CA.ValorCanon,
    I.Direccion AS DireccionInmueble,
    QUI.NombreComple AS NombreInquilino
FROM ContratoDeArriendo AS CA
INNER JOIN Inmuebles AS I ON CA.idInmueble = I.idInmueble
INNER JOIN  Inquilinos AS QUI ON CA.idInquilinos = QUI.idInquilinos
WHERE  CA.ValorCanon BETWEEN 1000000 AND 1500000

--CONSULTAS "LIKE"

SELECT
    QUI.NombreComple,
    QUI.Nrotel,
    CA.idContratoArriendo
FROM  Inquilinos AS QUI
INNER JOIN ContratoDeArriendo AS CA ON QUI.idInquilinos = CA.idInquilinos
WHERE QUI.NombreComple LIKE 'J%'


--CONSULTAS "OR"

SELECT
    I.Direccion,
    I.NroHabitacion,
    I.NroBaños,
    P.NombreComp AS NombrePropietario
FROM Inmuebles AS I
INNER JOIN  Propietarios AS P ON I.idPropietarios = P.idPropietarios
WHERE I.NroHabitacion >= 5 OR I.NroBaños >= 4


--CONSULTAS "AND"

SELECT
    I.Direccion,
    I.TipoDePropiedad,
    I.NroHabitacion,
    P.NombreComp AS NombrePropietario
FROM  Inmuebles AS I
INNER JOIN  Propietarios AS P ON I.idPropietarios = P.idPropietarios
WHERE  I.TipoDePropiedad = 'Apartamento' AND I.NroHabitacion = 3


--CAMPOS CALCULADOS

SELECT
    I.Direccion AS DireccionInmueble,
	I.TipoDePropiedad,
    CA.ValorCanon AS CanonOriginal,
    (CA.ValorCanon * 12) AS PAGO_ANUAL
FROM ContratoDeArriendo AS CA
INNER JOIN  Inmuebles AS I ON CA.idInmueble = I.idInmueble

SELECT				--EL INQUILINO QUERIA SABER CUANTO PODIA GUARDAR DIARIO PARA COMPLETAR EL ARRIENDO AL MES
	QUI.NombreComple,
	CA.ValorCanon AS 'CANON_MENSUAL',
	(CA.ValorCanon/30) AS 'VALOR_DEL_CANON_DIARIO',
	I.Direccion,
	TipoDePropiedad
FROM ContratoDeArriendo AS CA
INNER JOIN Inquilinos AS QUI ON CA.idInquilinos = QUI.idInquilinos
INNER JOIN Inmuebles AS I ON CA.idInmueble = I.idInmueble


--GROUP BY
--COUNT
SELECT
    P.NombreComp AS NombrePropietario, -- Nombre del propietario (la columna por la que agrupamos)
    COUNT(I.idInmueble) AS CantidadDeInmuebles -- Cuenta cuántos inmuebles tiene cada propietario
FROM Propietarios AS P
INNER JOIN  Inmuebles AS I ON P.idPropietarios = I.idPropietarios
GROUP BY  P.NombreComp


--SUM()
SELECT
    I.TipoDePropiedad, 
    SUM(CA.ValorCanon) AS 'SumaTotalCanon'
FROM Inmuebles AS I
INNER JOIN ContratoDeArriendo AS CA ON I.idInmueble = CA.idInmueble
GROUP BY I.TipoDePropiedad

--AVG()
SELECT
	I.TipoDePropiedad,
	AVG(CA.ValorCanon) AS 'PromedioDelCanon'
FROM Inmuebles AS I
INNER JOIN ContratoDeArriendo AS CA ON I.idInmueble = CA.idInmueble
GROUP BY I.TipoDePropiedad


--MIN()

SELECT
    I.TipoDePropiedad,
    MIN(I.AreaMt2) AS AreaMinimaPorTipo 
FROM Inmuebles AS I
INNER JOIN Propietarios AS P ON I.idPropietarios = P.idPropietarios -- Unimos para cumplir las 2 tablas
GROUP BY  I.TipoDePropiedad

--MAX()
SELECT
    PA.MesArrriendo,
    MAX(PA.ValorPago) AS 'PagoMasAlto'
FROM PagoArrriendo AS PA
INNER JOIN ContratoDeArriendo AS CA ON PA.idContratoArriendo = CA.idContratoArriendo -- Unimos para cumplir las 2 tablas
GROUP BY  PA.MesArrriendo


SELECT
	I.TipoDePropiedad,
	AVG(SC.ValorExtra) AS 'Pago_Por_Servicios_No_Incluido'
FROM ServiContrato AS SC
INNER JOIN Inmuebles AS I ON SC.idInmueble = I.idInmueble
GROUP BY I.TipoDePropiedad

