// EffectiveTrainingDate — the FileMaker c_受入教育実施年月日 calculation:
// when _flg_入場年月日と同じ is set the training date equals 入場年月日,
// otherwise the stored 受入教育実施年月日 is used.
// Return type is variant: both source dates may be Null and a typed Date
// return cannot hold Null ("null値をこの変数に割り当てることはできません").

#DECLARE($entry : Object) -> $date

If ($entry.sameAsEntry=True)
	$date:=$entry.entryDate
Else 
	$date:=$entry.trainingDate
End if 
