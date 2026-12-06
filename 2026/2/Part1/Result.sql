
DECLARE
	@Program varchar(max) = '',
	@Distance int

EXEC [262].GetDistance @Program, @Distance OUT

SELECT @Distance