
CREATE OR ALTER PROC [263].usp_GetCountOfSquares
	@Map varchar(max),
	@Count int OUT
AS
	DECLARE @Trees [263].Positions

	INSERT @Trees
	EXEC [263].usp_ParseMap @Map

	SELECT @Count = COUNT(*)
	FROM @Trees lt
		JOIN @Trees rt ON lt.x = rt.x AND rt.y > lt.y
		JOIN @Trees lb ON lb.y = lt.y AND lb.x > lt.x
		JOIN @Trees rb ON rb.x = lb.x AND rb.y = rt.y
	WHERE NOT EXISTS (
		SELECT rt.y - lt.y
		UNION SELECT rb.y - lb.y
		UNION SELECT lb.x - lt.x
		UNION SELECT rb.x - rt.x
		EXCEPT SELECT rb.x - rt.x
	)
GO