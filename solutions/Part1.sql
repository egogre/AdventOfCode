
USE AdventOfCode
GO

CREATE OR ALTER PROC [261].Part1
    @IDs [261].Input READONLY
AS
    DECLARE @Result bigint = 1;

    SELECT TOP 3 @Result *= id
    FROM @IDs
    GROUP BY id
    ORDER BY COUNT(*) DESC

    SELECT @Result AS Result;
GO