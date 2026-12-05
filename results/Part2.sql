
USE AdventOfCode2025

DECLARE @Ranges day5.Ranges;

INSERT @Ranges
SELECT *
FROM day5.Ranges

EXEC day5.Part2 @Ranges