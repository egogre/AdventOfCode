
USE AdventOfCode2025
GO

CREATE OR ALTER PROC day5.Part2
    @Ranges day5.Ranges READONLY
AS
    CREATE TABLE #Ranges
    (
        id int IDENTITY PRIMARY KEY,
        [start] int,
        [end] int
    );

    -- CREATE INDEX IX_RANGES ON #Ranges([start], [end])

    -- SELECT *
    -- INTO #Ranges
    -- FROM @Ranges


    -- SELECT innerRange.*, outerRange.*
    -- FROM #Ranges innerRange
    --     JOIN #Ranges outerRange
    --         ON outerRange.[start] < innerRange.[start] AND outerRange.[end] > innerRange.[end]


    SELECT MIN(extending.[start]), MAX(extending.[end])
    FROM @Ranges r
        JOIN @Ranges extending
            ON extending.[start] < r.[start] AND extending.[end] > r.[end]
    GROUP BY r.[start], r.[end]

    -- DELETE innerRange
    -- OUTPUT DELETED.*
    -- FROM #Ranges innerRange
    -- WHERE EXISTS (
    --     SELECT 1
    --     FROM #Ranges outerRange
    --     WHERE outerRange.[start] < innerRange.[start] AND outerRange.[end] > innerRange.[start]
    -- )

    -- SELECT *
    -- FROM #Ranges
GO