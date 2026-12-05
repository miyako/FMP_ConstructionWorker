// N次 kanji — the FileMaker c_N次 calculation turned the numeric N次
// ("2","3",...) into 二/三/... for the roster header. Supports 1-10.
// $n may be Null or empty: return "" rather than failing on the assignment.

#DECLARE($n) -> $kanji : Text

$kanji:=""
Case of 
	: ($n="1")
		$kanji:="一"
	: ($n="2")
		$kanji:="二"
	: ($n="3")
		$kanji:="三"
	: ($n="4")
		$kanji:="四"
	: ($n="5")
		$kanji:="五"
	: ($n="6")
		$kanji:="六"
	: ($n="7")
		$kanji:="七"
	: ($n="8")
		$kanji:="八"
	: ($n="9")
		$kanji:="九"
	: ($n="10")
		$kanji:="十"
	Else 
		If ($n#Null)
			$kanji:=String($n)
		End if 
End case
