
-- The file creates the schema for the solution

IF SCHEMA_ID('263') IS NULL
    EXEC('CREATE SCHEMA [263]')
GO

-- Input

IF EXISTS (
    SELECT * FROM sys.types
    WHERE name = 'Positions' AND schema_id = SCHEMA_ID('263')
)
DROP TYPE [263].Positions
GO

CREATE TYPE [263].Positions AS TABLE (
    x int NOT NULL,
    y int NOT NULL

    INDEX IX_Position CLUSTERED (x, y)
)
GO