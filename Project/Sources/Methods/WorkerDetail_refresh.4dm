// Refreshes the computed values and the related-entry list of 作業員情報.
// The FileMaker c_* calculation columns (unstored, absent from the dump)
// are recomputed here: effective entry/training dates per site.

var $e : Object
var $entries : Collection
var $site : Object

If (Form.worker#Null)
	$entries:=New collection()
	For each ($e; Form.worker.entries.orderBy("entryDate asc"))
		$site:=$e.site
		If ($site#Null)
			$entries.push(New object(\
				"fmId"; $e.fmId; \
				"siteFmId"; $site.fmId; \
				"siteName"; $site.siteName; \
				"officeName"; $site.officeName; \
				"entryDate"; $e.entryDate; \
				"trainingDate"; EffectiveTrainingDate($e)))
		End if 
	End for each 

	Form.entries:=$entries
	Form.ageText:=String(AgeOf(Form.worker.birthDate))+" 歳"
	Form.entryCount:=String($entries.length)+" 現場"
	Form.selectedEntry:=Null
End if 
