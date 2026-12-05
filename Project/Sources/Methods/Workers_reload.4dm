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

If ($filter=Null)
	$filter:=""
End if 

For each ($w; ds.Workers.all().orderBy("nameKana asc; name asc"))
	If ($filter="") | ((Position($filter; $w.name)>0) | (Position($filter; $w.nameKana)>0) | (Position($filter; $w.occupation)>0))
		$entries:=New collection()
		$siteNames:=""
		For each ($e; $w.entries.orderBy("entryDate asc"))
			$entries.push(New object(\
				"fmId"; $e.fmId; \
				"siteName"; $e.site.siteName; \
				"entryDate"; $e.entryDate; \
				"trainingDate"; EffectiveTrainingDate($e)))
			If ($siteNames#"")
				$siteNames+="、"
			End if 
			$siteNames+=$e.site.siteName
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
