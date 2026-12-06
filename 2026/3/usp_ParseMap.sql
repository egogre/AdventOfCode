
-- Returs positions of the trees marked as #
CREATE OR ALTER PROC [263].usp_ParseMap
	@Map varchar(max)
AS
	SET NOCOUNT ON

	DECLARE @LineSeparator char(1) = CASE
		WHEN CHARINDEX(CHAR(10), @Map) > 0 THEN CHAR(10)
		WHEN CHARINDEX(CHAR(13), @Map) > 0 THEN CHAR(13)
	END

	CREATE TABLE #Rows (id int IDENTITY, [Row] varchar(max))

	IF @LineSeparator IS NOT NULL
		INSERT #Rows
		SELECT REPLACE([value], CHAR(13), '') AS Row -- In case separator is CRLF
		FROM STRING_SPLIT(@Map, @LineSeparator)
	ELSE
		INSERT #Rows
		SELECT @Map

	SET @RowLength int = (SELECT MAX(LEN(Row)) FROM #Rows)

	SELECT r.id AS x, s.value AS y
	FROM GENERATE_SERIES(1, @RowLength) s, #Rows r
	WHERE SUBSTRING(r.Row, s.Value, 1) = '#'
GO