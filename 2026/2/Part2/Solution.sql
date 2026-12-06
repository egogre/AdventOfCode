
CREATE OR ALTER PROC [262].SortProgram
	@Program varchar(max) OUT
AS
	SET NOCOUNT ON

	DECLARE @Length INT = LEN(@Program)

	SELECT @Program = STRING_AGG(w.waypoint, '')
		WITHIN GROUP (ORDER BY
			-- we have to put r into the front
			-- it is going to be the furthers point in the beginning
			IIF(w.id = 1, 7, w.id) DESC
		)
	FROM
		(
			SELECT SUBSTRING(@Program, [value], 1) AS waypoint
			FROM generate_series(1, @Length)
		) p
		JOIN [262].waypoints AS w ON p.waypoint = w.waypoint
GO