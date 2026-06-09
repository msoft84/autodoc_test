
CREATE PROCEDURE [dbo].[GenerateOrderStatistics]
AS
BEGIN
    SET NOCOUNT ON
    
    DECLARE @StartTime DATETIME = GETDATE()
    DECLARE @Message NVARCHAR(500)
    
    BEGIN TRY
        IF OBJECT_ID('tempdb..#clients') IS NOT NULL
            DROP TABLE #clients
            
        IF OBJECT_ID('tempdb..#goods') IS NOT NULL
            DROP TABLE #goods
            
        IF OBJECT_ID('tempdb..#orders') IS NOT NULL
            DROP TABLE #orders
        
        SET @Message = 'Создание временных таблиц...'
        RAISERROR(@Message, 0, 1) WITH NOWAIT
        
        CREATE TABLE #clients (
            id_clients INT IDENTITY(1,1) PRIMARY KEY CLUSTERED,
            name NVARCHAR(50) NOT NULL
        )
        
        SET @Message = 'Заполнение таблицы клиентов...'
        RAISERROR(@Message, 0, 1) WITH NOWAIT
        
        INSERT INTO #clients (name)
        VALUES 
            ('Иван'), ('Федор'), ('Степан'), ('Марья'), ('Антон'),
            ('Николай'), ('Петр'), ('Анна'), ('Мария'), ('Дмитрий')
        
        CREATE TABLE #goods (
            id_goods INT IDENTITY(1,1) PRIMARY KEY CLUSTERED,
            name NVARCHAR(100) NOT NULL
        )
        
        SET @Message = 'Заполнение таблицы товаров...'
        RAISERROR(@Message, 0, 1) WITH NOWAIT
        
        INSERT INTO #goods (name)
        VALUES 
            ('Масло моторное'),
            ('Масло трансмиссионное'),
            ('Антифриз'),
            ('Жидкость тормозная'),
            ('Стекло лобовое'),
            ('Колодки тормозные'),
            ('Бампер'),
            ('Свеча зажигания'),
            ('Аккумулятор'),
            ('Фильтр масляный'),
            ('Фильтр воздушный')
        
        CREATE TABLE #orders (
            id_orders INT IDENTITY(1,1) PRIMARY KEY CLUSTERED,
            id_clients INT NOT NULL,
            id_goods INT NOT NULL
        )
        
        CREATE NONCLUSTERED INDEX IX_orders_id_clients ON #orders (id_clients)
        
        DECLARE @ClientsCount INT
        DECLARE @GoodsCount INT
        
        SELECT @ClientsCount = COUNT(*) FROM #clients
        SELECT @GoodsCount = COUNT(*) FROM #goods
        
        SET @Message = 'Генерация 1000000 заказов...'
        RAISERROR(@Message, 0, 1) WITH NOWAIT
        
        ;WITH Numbers AS (
            SELECT TOP 1000000 
                ROW_NUMBER() OVER (ORDER BY (SELECT NULL)) AS n
            FROM sys.all_columns a
            CROSS JOIN sys.all_columns b
            CROSS JOIN sys.all_columns c
        )
        INSERT INTO #orders (id_clients, id_goods)
        SELECT 
            1 + (ABS(CHECKSUM(NEWID())) % @ClientsCount) AS id_clients,
            1 + (ABS(CHECKSUM(NEWID())) % @GoodsCount) AS id_goods
        FROM Numbers
        
        SET @Message = 'Генерация заказов завершена. Всего записей: ' + CAST(@@ROWCOUNT AS VARCHAR(10))
        RAISERROR(@Message, 0, 1) WITH NOWAIT
        
        SET @Message = 'Расчет статистики...'
        RAISERROR(@Message, 0, 1) WITH NOWAIT
        
        SELECT TOP 5
            c.name AS ClientName,
            COUNT(o.id_orders) AS OrderCount
        FROM #clients c
        JOIN #orders o ON c.id_clients = o.id_clients
        GROUP BY c.id_clients, c.name
        ORDER BY COUNT(o.id_orders) DESC, c.name
        
        DECLARE @ExecutionTime INT = DATEDIFF(SECOND, @StartTime, GETDATE())
        SET @Message = 'Хранимая процедура выполнена за ' + CAST(@ExecutionTime AS VARCHAR(10)) + ' секунд'
        RAISERROR(@Message, 0, 1) WITH NOWAIT
        
    END TRY
    BEGIN CATCH

        DECLARE @ErrorMessage NVARCHAR(4000) = ERROR_MESSAGE()
        DECLARE @ErrorSeverity INT = ERROR_SEVERITY()
        DECLARE @ErrorState INT = ERROR_STATE()
        
        RAISERROR('Ошибка: %s', @ErrorSeverity, @ErrorState, @ErrorMessage)
        
        SELECT 
            ERROR_NUMBER() AS ErrorNumber,
            ERROR_SEVERITY() AS ErrorSeverity,
            ERROR_STATE() AS ErrorState,
            ERROR_PROCEDURE() AS ErrorProcedure,
            ERROR_LINE() AS ErrorLine,
            ERROR_MESSAGE() AS ErrorMessage
    END CATCH
END
GO

