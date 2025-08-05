-- Crear base de datos
CREATE DATABASE asignaciontres;
GO

-- Usar la base de datos creada
USE asignaciontres;
GO

-- Crear tabla Conversiones
CREATE TABLE dbo.Conversiones (
    ID INT IDENTITY(1,1) PRIMARY KEY,
    NumeroIngresado NVARCHAR(100) NULL,
    BaseEntrada NVARCHAR(20) NULL,
    BaseSalida NVARCHAR(20) NULL,
    Resultado NVARCHAR(100) NULL,
    FechaConversion DATETIME NULL DEFAULT GETDATE()
);
GO

-- Procedimiento para insertar una conversión
CREATE PROCEDURE dbo.sp_insertarConversion
    @NumeroIngresado NVARCHAR(100),
    @BaseEntrada NVARCHAR(20),
    @BaseSalida NVARCHAR(20),
    @Resultado NVARCHAR(100),
    @FechaConversion DATETIME
AS
BEGIN
    INSERT INTO dbo.Conversiones (NumeroIngresado, BaseEntrada, BaseSalida, Resultado, FechaConversion)
    VALUES (@NumeroIngresado, @BaseEntrada, @BaseSalida, @Resultado, @FechaConversion);
END;
GO

-- Procedimiento para actualizar una conversión
CREATE PROCEDURE dbo.sp_actualizarConversion
    @ID INT,
    @NumeroIngresado NVARCHAR(100),
    @BaseEntrada NVARCHAR(20),
    @BaseSalida NVARCHAR(20),
    @Resultado NVARCHAR(100),
    @FechaConversion DATETIME
AS
BEGIN
    UPDATE dbo.Conversiones
    SET 
        NumeroIngresado = @NumeroIngresado,
        BaseEntrada = @BaseEntrada,
        BaseSalida = @BaseSalida,
        Resultado = @Resultado,
        FechaConversion = @FechaConversion
    WHERE ID = @ID;
END;
GO

-- Procedimiento para eliminar una conversión
CREATE PROCEDURE dbo.sp_eliminarConversion
    @ID INT
AS
BEGIN
    DELETE FROM dbo.Conversiones WHERE ID = @ID;
END;
GO

-- Procedimiento para buscar conversiones según filtros opcionales
CREATE PROCEDURE dbo.sp_buscarConversion
    @ID INT = NULL,
    @NumeroIngresado NVARCHAR(100) = NULL,
    @BaseEntrada NVARCHAR(20) = NULL,
    @BaseSalida NVARCHAR(20) = NULL,
    @FechaConversion DATETIME = NULL
AS
BEGIN
    SELECT ID, NumeroIngresado, BaseEntrada, BaseSalida, Resultado, FechaConversion
    FROM dbo.Conversiones
    WHERE (@ID IS NULL OR ID = @ID)
      AND (@NumeroIngresado IS NULL OR NumeroIngresado = @NumeroIngresado)
      AND (@BaseEntrada IS NULL OR BaseEntrada = @BaseEntrada)
      AND (@BaseSalida IS NULL OR BaseSalida = @BaseSalida)
      AND (@FechaConversion IS NULL OR FechaConversion = @FechaConversion)
    ORDER BY FechaConversion DESC;
END;
GO

-- Procedimiento para obtener todas las conversiones
CREATE PROCEDURE dbo.sp_obtenerConversiones
AS
BEGIN
    SELECT ID, NumeroIngresado, BaseEntrada, BaseSalida, Resultado, FechaConversion
    FROM dbo.Conversiones
    ORDER BY FechaConversion DESC;
END;
GO