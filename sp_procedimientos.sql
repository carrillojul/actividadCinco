USE UrbanoHogar
GO

--PRCEDIMIENTOS ALMACENADOS

CREATE PROCEDURE sp_CREATEINQUILINO
	@idInquilinos INT,
	@NombreComple VARCHAR (30),
	@Correo VARCHAR (30),
	@Nrotel VARCHAR(10)

AS
BEGIN
	
	INSERT INTO Inquilinos (idInquilinos, NombreComple, Correo, Nrotel)
	VALUES (@idInquilinos ,@NombreComple, @Correo, @Nrotel)
	
END
GO

EXECUTE sp_CREATEINQUILINO 200, 'CESAR CORDABA', 'CECOR123@GMAIL.COM', '3119804444'




CREATE PROCEDURE sp_READINQUILINOS
	
	@idInquilinos INT

AS
BEGIN
  SELECT
        idInquilinos,
        NombreComple,
        Correo,
        Nrotel
    FROM
        Inquilinos
    WHERE
        idInquilinos = @idInquilinos
END
GO


EXECUTE sp_READINQUILINOS @idInquilinos = 2



CREATE PROCEDURE sp_UPDATEINQUILINOS
    @idInquilinos INT,
    @NombreComple VARCHAR(30) = NULL,
    @Correo VARCHAR(30) = NULL,
    @Nrotel VARCHAR(10) = NULL
AS
BEGIN
   
    UPDATE Inquilinos
    SET
        NombreComple = ISNULL(@NombreComple, NombreComple),
		Correo = ISNULL(@Correo, Correo),
		Nrotel = ISNULL(@Nrotel, Nrotel)

	WHERE idInquilinos = @idInquilinos

END
GO

EXECUTE sp_UPDATEINQUILINOS @idInquilinos = 10, @NombreComple = 'Jhoan', @Correo = NULL, @Nrotel = NULL






--elimininacion simple
CREATE PROCEDURE sp_DELETEINQUILINOS

    @idInquilinos INT
AS
BEGIN
    DELETE FROM Inquilinos
    WHERE idInquilinos = @idInquilinos;
END
GO


execute sp_DELETEINQUILINOS @idInquilinos = 31



CREATE PROCEDURE sp_DELETEINQUILINOSS

    @idInquilinos INT
AS
BEGIN
    IF NOT EXISTS (SELECT 1 FROM Inquilinos WHERE idInquilinos = @idInquilinos)
    BEGIN
        PRINT 'Error: El inquilino con ID ' + CAST(@idInquilinos AS VARCHAR) + ' no existe. No se pudo eliminar el registro.'
        RETURN
    END

    IF EXISTS (SELECT 1 FROM ContratoDeArriendo WHERE idInquilinos = @idInquilinos)
    BEGIN
        PRINT 'Error: No se puede eliminar el inquilino con ID ' + CAST(@idInquilinos AS VARCHAR) + ' porque tiene contratos de arriendo asociados. Elimine los contratos primero.'
        RETURN;
    END

    DELETE FROM Inquilinos
    WHERE idInquilinos = @idInquilinos;

    PRINT 'Inquilino con ID ' + CAST(@idInquilinos AS VARCHAR) + ' eliminado correctamente.'
END
GO


EXECUTE sp_DELETEINQUILINOSS @idInquilinos = 1


--PROCEDIMIENTOS ALMACENADOS PARA INMUEBLE

CREATE PROCEDURE sp_CREATEINMUEBLE
	@idInmueble INT,
	@Direccion VARCHAR(30),
	@TipoDePropiedad VARCHAR(20),
	@NroHabitacion INT,
	@NroBaños INT,
	@AreaMt2 DECIMAL (10, 2),
	@Descripcion VARCHAR(50),
	@idPropietarios INT

AS
	INSERT INTO Inmuebles (idInmueble, Direccion, TipoDePropiedad, NroHabitacion, NroBaños, AreaMt2, Descripcion, idPropietarios)
	VALUES (@idInmueble, @Direccion, @TipoDePropiedad, @NroHabitacion, @NroBaños, @AreaMt2, @Descripcion, @idPropietarios)	
GO


EXECUTE sp_CrearInmueble @idInmueble = 33, @Direccion = 'CRA 38B #82A-126', @TipoDePropiedad = 'Estudio', @NroHabitacion = 1, @NroBaños = 1, @AreaMt2 = 20, @Descripcion = 'ESPACIOSO ESTUDIO', @idPropietarios = 1



--PODEMOS VER TODOS LOS DATOS DEL INMUEBLE Y SU INQUILINO O VER CADA INMUEBLE CON SU PROPIETARIO

CREATE PROCEDURE sp_READINMUEBLE
	@idInmueble INT = NULL

AS
BEGIN
	IF @idInmueble IS NULL
	BEGIN
		SELECT 
			I.idInmueble,
            I.Direccion,
            I.TipoDePropiedad,
            I.NroHabitacion,
            I.NroBaños,
            I.AreaMt2,
            I.Descripcion,
            P.NombreComp AS NombrePropietario,
            P.correo AS CorreoPropietario,
            P.Nrotel AS TelefonoPropietario
		FROM 
			Inmuebles AS I
		INNER JOIN Propietarios AS P ON I.idPropietarios = P.idPropietarios
			PRINT 'TODOS LOS INMUEBLES'
	END
	ELSE
	BEGIN
		IF EXISTS (SELECT 1 FROM Inmuebles WHERE idInmueble = @idInmueble)
		BEGIN
		SELECT     
			I.idInmueble,
            I.Direccion,
            I.TipoDePropiedad,
            I.NroHabitacion,
            I.NroBaños,
            I.AreaMt2,
            I.Descripcion,
            P.NombreComp AS NombrePropietario,
            P.correo AS CorreoPropietario,
            P.Nrotel AS TelefonoPropietario
		FROM 
			Inmuebles AS I 
		INNER JOIN Propietarios AS P ON I.idPropietarios = P.idPropietarios
		WHERE 
			I.idInmueble = @idInmueble
		PRINT 'MOSTRANDO DETALLES DE INMUEBLE CON ID: ' + CAST(@idInmueble AS VARCHAR) + '.'
		END
		ELSE
		BEGIN
		PRINT 'ERROR: ID DEL INMUEBLE: ' + CAST(@idInmueble AS VARCHAR) + ' NO EXISTE.'
		END
	END
END
GO

EXECUTE sp_READINMUEBLE @idInmueble = 1


CREATE PROCEDURE sp_UPDATEINMUEBLE
		@idInmueble INT,
		@Direccion VARCHAR(30) = NULL,
		@TipoDePropiedad VARCHAR(20) = NULL,
		@NroHabitacion INT = NULL,
		@NroBaños INT = NULL,
		@AreaMt2 DECIMAL(10, 2) = NULL,
		@Descripcion VARCHAR(50) = NULL ,
		@idPropietarios INT = NULL
	AS
	BEGIN
		IF NOT EXISTS (SELECT 1 FROM Inmuebles WHERE idInmueble = @idInmueble)
		BEGIN
			PRINT 'ERROR: EL INMUEBLE CON ID ' + CAST(@idInmueble AS VARCHAR) + 'NO EXISTE. NO SE PUDO ACTUALIZAR EL REGISTRO'
			RETURN
		END

		IF @idPropietarios IS NOT NULL AND NOT EXISTS (SELECT 1 FROM Propietarios WHERE idPropietarios = @idPropietarios)
		BEGIN
			PRINT 'ERROR: EL NUEVO PROPIETARIO CON ID' + CAST(@idPropietarios AS VARCHAR) + 'NO EXISTE. NO SE PUEDE ACTUALIZAR'
			RETURN
		END
	
		UPDATE Inmuebles
		SET
			Direccion = ISNULL(@Direccion, Direccion),
			TipoDePropiedad = ISNULL(@TipoDePropiedad, TipoDePropiedad),
			NroHabitacion = ISNULL(@NroHabitacion, NroHabitacion),
			NroBaños = ISNULL(@NroBaños, NroBaños),
			AreaMt2 = ISNULL(@AreaMt2, AreaMt2),
			Descripcion = ISNULL(@Descripcion, Descripcion),
			idPropietarios = ISNULL(@idPropietarios, idPropietarios)
		WHERE
			idInmueble = @idInmueble
			PRINT 'Inmueble con ID ' + CAST(@idInmueble AS VARCHAR) + ' actualizado correctamente.'
	END
	GO


	
EXECUTE sp_UPDATEINMUEBLE @idInmueble = 11, @NroBaños = 2


EXECUTE sp_ActualizarInmueble @idInmueble = 9,  @AreaMt2 = 222 



CREATE PROCEDURE sp_DELETEINMUEBLE

    @idInmueble INT
AS
BEGIN
  
    IF NOT EXISTS (SELECT 1 FROM Inmuebles WHERE idInmueble = @idInmueble)
    BEGIN
        PRINT 'Error: El inmueble con ID ' + CAST(@idInmueble AS VARCHAR) + ' no existe. No se pudo eliminar el registro.'
        RETURN
    END

    IF EXISTS (SELECT 1 FROM ContratoDeArriendo WHERE idInmueble = @idInmueble)
    BEGIN
        PRINT 'Error: No se puede eliminar el inmueble con ID ' + CAST(@idInmueble AS VARCHAR) + ' porque tiene contratos de arriendo asociados. Elimine los contratos primero.'
        RETURN
    END

    IF EXISTS (SELECT 1 FROM ServiContrato WHERE idInmueble = @idInmueble)
    BEGIN
        PRINT 'Error: No se puede eliminar el inmueble con ID ' + CAST(@idInmueble AS VARCHAR) + ' porque tiene servicios asociados. Elimine los servicios asociados primero.'
        RETURN;
    END

    DELETE FROM Inmuebles
    WHERE idInmueble = @idInmueble

    PRINT 'Inmueble con ID ' + CAST(@idInmueble AS VARCHAR) + ' eliminado correctamente.'
END
GO

EXECUTE sp_DELETEINMUEBLE @idInmueble = 30 --fue una prueba que hice

SELECT *
FROM Inmuebles




CREATE PROCEDURE sp_GOTDATES
	
	@idInmueble int

AS
BEGIN
	IF NOT EXISTS (SELECT 1 FROM Inmuebles WHERE idInmueble = @idInmueble)
	BEGIN
		PRINT 'ERROR: EL ID ' + CAST(@idInmueble AS VARCHAR) + 'NO EXISTE.'
		RETURN	
		END

	 PRINT '--- Detalles del Inmueble (ID: ' + CAST(@idInmueble AS VARCHAR) + ') ---'

	SELECT 
	I.idInmueble,
	I.Direccion,
	I.TipoDePropiedad,
	I.NroHabitacion,
	I.NroBaños,
	I.AreaMt2,
	I.Descripcion,
	P.idPropietarios,
	P.NombreComp AS NombrePropietario,
	P.Correo AS CorreoPropietario,
	P.Nrotel AS TelefonoPropietario
	FROM Inmuebles AS I
	INNER JOIN Propietarios AS P ON I.idPropietarios = P.idPropietarios
	WHERE I.idInmueble = @idInmueble

	IF EXISTS (SELECT 1 FROM ContratoDeArriendo WHERE idContratoArriendo = @idInmueble)
	BEGIN
	PRINT 'EL INMUEBLE CON ID: ' + CAST(@idInmueble AS VARCHAR) + ' YA TIENE CONTRATO'
	SELECT
		 CA.idContratoArriendo,
         CA.FechaInicio,
         CA.FechaFin,
         CA.ValorCanon,
         QUI.NombreComple AS NombreInquilino,
         QUI.Correo AS CorreoInquilino,
         QUI.Nrotel AS TelefonoInquilino
	FROM ContratoDeArriendo AS CA
	INNER JOIN Inquilinos AS QUI ON CA.idInquilinos = QUI.idInquilinos
	WHERE CA.idInmueble = @idInmueble
	END
	ELSE
	BEGIN
		PRINT 'ESTE INMUEBLE NO TIENE CONTRATO DE ARRIENDO ASOCIADO'
	END
END
GO

execute sp_GOTDATES @idInmueble = 2