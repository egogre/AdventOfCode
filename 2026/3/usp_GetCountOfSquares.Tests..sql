
SET NOCOUNT ON

DECLARE @Maps TABLE (id int IDENTITY, Map varchar(max), CountOfSquares int)

INSERT @Maps VALUES 
('#...#
.....
.....
.....
#...#', 1),
('.#..#
.....
.....
.#..#
.....', 1),
('.....
.....
.##..
.##..
.....', 1),
('#.###
.##.#
##.##
.#.#.
.##.#', 1),
('#..#
.##.
.##.
#..#', 2),
('#...#
.....
..#.#
.....
#.#.#', 2),
('#...#..
.......
..#...#
.......
#...#..
.......
..#...#', 2),
('.##..
.##.#
.....
#.##.
..##.', 2),
('#.#.#
.....
#.#.#
.....
#.#.#', 5),
('#####
#####
#####
#####
#####', 30)

DECLARE MapCursor CURSOR LOCAL FAST_FORWARD
FOR SELECT * FROM @Maps

OPEN MapCursor

DECLARE @MapID int, @Map varchar(max), @Expected int, @Got int

WHILE 1=1
BEGIN
	FETCH NEXT FROM MapCursor
	INTO @MapID, @Map, @Expected

	IF @@FETCH_STATUS <> 0
		BREAK

	EXEC [263].usp_GetCountOfSquares @Map, @Got OUT

	IF @Expected <> @Got
	BEGIN
		DECLARE @NewLine char(1) = CHAR(10)
		RAISERROR(
			'Test failed for the map below. Expected %d, Got %d!%s%s', 16, 1,
			@Expected, @Got, @NewLine, @Map)
	END
	ELSE PRINT CONCAT('Passed for map ID ', @MapID)
END