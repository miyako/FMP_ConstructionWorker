// Builds Form.workers for the 作業員一覧 list box.
// 年齢 is a FileMaker calculation in the source (unstored, absent from the
// dump); it is computed here from 生年月日.

#DECLARE($filter : Text)

var $workers : Collection
$workers:=New collection()

var $w : Object
var $entries : Collection
var $e : Object
var $siteNames : Text
var $hay : Text
var $siteName : Text

If ($filter=Null)
	$filter:=""
End if 

For each ($w; ds.Workers.all().orderBy("nameKana asc; name asc"))
	$hay:=""
	If ($w.name#Null)
		$hay+=$w.name
	End if 
	If ($w.nameKana#Null)
		$hay+=$w.nameKana
	End if 
	If ($w.occupation#Null)
		$hay+=$w.occupation
	End if 
	If ($filter="") | (Position($filter; $hay)>0)
		$entries:=New collection()
		$siteNames:=""
		For each ($e; $w.entries.orderBy("entryDate asc"))
			$siteName:=""
			If ($e.site#Null)
				If ($e.site.siteName#Null)
					$siteName:=$e.site.siteName
				End if 
			End if 
			$entries.push(New object(\
				"fmId"; $e.fmId; \
				"siteName"; $siteName; \
				"entryDate"; $e.entryDate; \
				"trainingDate"; EffectiveTrainingDate($e)))
			If ($siteNames#"")
				$siteNames+="、"
			End if 
			$siteNames+=$siteName
		End for each 
		$workers.push(New object(\
			"fmId"; $w.fmId; \
			"name"; $w.name; \
			"nameKana"; $w.nameKana; \
			"occupation"; $w.occupation; \
			"birthDate"; $w.birthDate; \
			"age"; String(AgeOf($w.birthDate))+" 歳"; \
			"siteNames"; $siteNames; \
			"entryCount"; $entries.length; \
			"entries"; $entries))
	End if 
End for each 

Form.workers:=$workers
Form.countText:=String($workers.length)+" 名"
Form.selectedWorker:=Null
