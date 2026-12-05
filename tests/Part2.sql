
USE AdventOfCode2025

DECLARE @Expected int = 14;

DECLARE @Ranges day5.Ranges;

INSERT @Ranges
SELECT *
FROM day5.test_ranges

DECLARE @Result TABLE (Result int)

--INSERT @Result
EXEC day5.Part2 @Ranges

SELECT
    @Expected AS Expected,
    Result AS Got,
    CASE WHEN Result = @Expected THEN 1 ELSE 0 END AS Passed
FROM @Result;