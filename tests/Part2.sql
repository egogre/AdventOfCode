
USE AdventOfCode

DECLARE @Expected int = 193050;

DECLARE @Input [261].Input;

INSERT @Input
SELECT *
FROM [261].test_input
DECLARE @Result TABLE (Result int)

INSERT @Result
EXEC [261].Part2 @Input;
SELECT
    @Expected AS Expected,
    Result AS Got,
    CASE WHEN Result = @Expected THEN 1 ELSE 0 END AS Passed
FROM @Result;