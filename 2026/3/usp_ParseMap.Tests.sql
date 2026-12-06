
DECLARE @Maps TABLE (id int IDENTITY, Map varchar(max))

INSERT @Maps VALUES 
('#...#
.....
.....
.....
#...#'),
('.#..#
.....
.....
.#..#
.....'),
('.....
.....
.##..
.##..
.....')

DECLARE @Expected TABLE (MapID int, x int, y int)

INSERT @Expected
SELECT 1, x, y
FROM (VALUES (1, 1), (1, 5), (5, 1), (5, 5)) positions (x, y)

INSERT @Expected
SELECT 2, x, y
FROM (VALUES (1, 2), (1, 5), (4, 2), (4, 5)) positions (x, y)

INSERT @Expected
SELECT 3, x, y
FROM (VALUES (3, 2), (3, 3), (4, 2), (4, 3)) positions (x, y)

DECLARE @ExpectedPositions [263].Positions
DECLARE @ReceivedPositions [263].Positions

DECLARE MapCursor CURSOR LOCAL FAST_FORWARD
FOR SELECT * FROM @Maps

OPEN MapCursor

DECLARE @MapID int, @Map varchar(max)

WHILE 1=1
BEGIN
	FETCH NEXT FROM MapCursor
	INTO @MapID, @Map

	IF @@FETCH_STATUS <> 0
		BREAK

	DELETE FROM @ExpectedPositions

	INSERT @ExpectedPositions
	SELECT x, y
	FROM @Expected
	WHERE MapID = @MapID

	DELETE FROM @ReceivedPositions

	INSERT @ReceivedPositions
	EXEC [263].usp_ParseMap @Map

	DROP TABLE IF EXISTS #Unexpected

	SELECT 
		e.x AS ExpectedX, e.y ExpectedY,
		r.x AS GotX, r.y GotY
	INTO #Unexpected
	FROM @ExpectedPositions e
		FULL JOIN @ReceivedPositions r ON r.x = e.x AND r.y = e.y
	WHERE e.x IS NULL OR r.x IS NULL

	DECLARE @RowCount int = @@ROWCOUNT
	
	SELECT FORMATMESSAGE('MapID = %d: %s', @MapID,
		IIF(@RowCount = 0, 'Passed', 'Failed')
	)

	IF @RowCount <> 0
		SELECT * FROM #Unexpected
END