
CREATE OR ALTER PROC [262].GetDistance
	@Program varchar(max),
	@Distance int OUT
AS
	SET NOCOUNT ON

	DECLARE @Length INT = LEN(@Program)

	CREATE TABLE #Program (id INT PRIMARY KEY, waypoint CHAR(1) NOT NULL)

	INSERT INTO #Program (id, waypoint)
	SELECT [value], SUBSTRING(@Program, [value], 1)
	FROM generate_series(1, @Length)

	-- Since the starting point is always 'r',
	-- we need to have it in order to calculate the distance of the first waypoint from the starting point.
	INSERT INTO #Program (id, waypoint) VALUES (0, 'r')

	-- I am get Sequence Length dynamically just in case
	DECLARE @SequenceLength INT = (SELECT MAX(id) FROM [262].Waypoints)

	SELECT
		@Distance = SUM(
			CurrentPositionInTheSequence - PreviousPositionInTheSequence
			+ IIF (
				CurrentPositionInTheSequence <= PreviousPositionInTheSequence,
				@SequenceLength,
				0
			)
		)
	FROM (
		SELECT
			w.id CurrentPositionInTheSequence,
			LAG(w.id) OVER (ORDER BY p.id) PreviousPositionInTheSequence,
			p.waypoint
		FROM #Program AS p
			JOIN [262].waypoints AS w ON p.waypoint = w.waypoint
	) x
	-- First point gets it NULL, we don't need it to calculate the distance
	WHERE PreviousPositionInTheSequence IS NOT NULL
GO