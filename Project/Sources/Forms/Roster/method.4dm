// Roster — the printable 作業員名簿 document (FileMaker roster layout).

Case of 
	: (FORM Event.code=On Load)
		Roster_refresh()
End case
