
SET NOCOUNT ON;

DECLARE TestCursor CURSOR LOCAL FAST_FORWARD FOR
SELECT * FROM (
VALUES
	('rybryb', 'rrbbyy', 32),
	('vrvbvg', 'rvvvbg', 33),
	('groovyyoyo', NULL, 55),
	('roygbvroygbvroygbv', NULL, 103)
) x (Program, ExpectedSort, ExpectedDistance)

OPEN TestCursor

DECLARE
	@Program varchar(max),
	@ExpectedSort varchar(max),
	@ReceivedSort varchar(max),
	@ExpectedDistance int,
	@ReceivedDistance int

WHILE 1=1
BEGIN
	FETCH NEXT FROM TestCursor
	INTO @Program, @ExpectedSort, @ExpectedDistance

	IF @@FETCH_STATUS <> 0
		BREAK

	SET @ReceivedSort = @Program

	EXEC [262].SortProgram @ReceivedSort OUT
	
	IF @ExpectedSort IS NOT NULL
		IF @ReceivedSort <> @ExpectedSort
			RAISERROR ('Test failed for program: %s. Expected sort: %s, Received sort: %s', 16, 1, @Program, @ExpectedSort, @ReceivedSort)
		ELSE
			PRINT 'Sort test passed for program: ' + @Program

	EXEC [262].GetDistance @ReceivedSort, @ReceivedDistance OUT

	IF @ReceivedDistance <> @ExpectedDistance
		RAISERROR ('Test failed for program: %s. Expected distance: %d, Received distance: %d', 16, 1, @Program, @ExpectedDistance, @ReceivedDistance)
	ELSE
		PRINT 'Distance test passed for program: ' + @program
END

