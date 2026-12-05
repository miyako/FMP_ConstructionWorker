// 年齢 — whole years between a birth date and today (FileMaker showed 年齢
// as a number+歳 on the roster; the source stored no age column).
// $birth is variant: callers may pass a Null date, which a typed Date
// parameter would reject.

#DECLARE($birth) -> $age : Integer

$age:=0
If (($birth#Null) & (Value type($birth)=Is date))
	$age:=Year of(Current date)-Year of($birth)
	If ((Month of(Current date)<Month of($birth)) | \
		((Month of(Current date)=Month of($birth)) & (Day of(Current date)<Day of($birth))))
		$age-=1
	End if 
End if 
