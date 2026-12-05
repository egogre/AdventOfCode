
-- The file creates the schema for the solution

IF SCHEMA_ID('262') IS NULL
    EXEC('CREATE SCHEMA [262]')
GO

-- Input

DROP TABLE IF EXISTS [262].Waypoints
GO

CREATE TABLE [262].Waypoints (
    id INT IDENTITY PRIMARY KEY,
    waypoint CHAR(1) NOT NULL
)
GO

CREATE UNIQUE INDEX IX_Waypoints_Waypoint ON [262].Waypoints (waypoint) 

INSERT INTO [262].Waypoints (waypoint)
VALUES ('r'), ('o'), ('y'), ('g'), ('b'), ('v')