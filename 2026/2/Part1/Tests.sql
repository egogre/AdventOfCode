
SET NOCOUNT ON;

DECLARE TestCursor CURSOR LOCAL FAST_FORWARD FOR
SELECT * FROM (
VALUES
	('obbvb', 16),
	('roygbv', 11),
	('vbgyor', 30),
	('vvvvvv', 35)
) x (Program, Expected)

OPEN TestCursor

DECLARE @Program varchar(max), @Expected int, @Got int

WHILE 1=1
BEGIN
	FETCH NEXT FROM TestCursor
	INTO @Program, @Expected

	IF @@FETCH_STATUS <> 0
		BREAK

	EXEC [262].GetDistance @Program, @Got OUT

	IF @Got <> @Expected
	BEGIN
		RAISERROR ('Test failed for program: %s. Expected: %d, Actual: %d', 16, 1, @Program, @Expected, @Got)
	END
	ELSE
	BEGIN
		PRINT 'Test passed for program: ' + @program
	END
END