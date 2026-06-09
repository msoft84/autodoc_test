
CREATE FUNCTION [dbo].[IsFibonacciNumber]
(
    @Number INT
)
RETURNS BIT
AS
BEGIN
    DECLARE @IsFibonacci BIT = 0
    DECLARE @Square1 INT
    DECLARE @Square2 INT
    DECLARE @Sqrt1 FLOAT
    DECLARE @Sqrt2 FLOAT
       
    -- Число n является числом Фибоначчи тогда, когда хотя бы одно из чисел 5n^2 + 4 или 5n^2 - 4 является полным квадратом
    
    SET @Square1 = 5 * @Number * @Number + 4
    SET @Square2 = 5 * @Number * @Number - 4
    
    SET @Sqrt1 = SQRT(@Square1)
    SET @Sqrt2 = SQRT(@Square2)
    
    -- Проверка, является ли число полным квадратом
    IF (@Sqrt1 = FLOOR(@Sqrt1)) OR (@Sqrt2 = FLOOR(@Sqrt2))
        SET @IsFibonacci = 1
    
    RETURN @IsFibonacci
END
GO

