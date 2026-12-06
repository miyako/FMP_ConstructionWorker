// Refreshes the computed company names and the worker (入場) list of 現場情報.
// The FileMaker c_* calculation columns (unstored, absent from the dump) are
// recomputed here: when _flg_*_自社名利用 is set the effective company name
// and representative come from 自社設定 (AppSettings), else the stored
// 一次/N次 values; c_N次 is the kanji of N次.

var $e : Object
var $workers : Collection
var $settings : Object
var $site : Object

$site:=Form.site
$settings:=ds.AppSettings.all().first()

If ($site#Null)
	// effective (c_*) company block shown on the roster header
	Form.effectivePrimaryCompany:=$site.primaryCompany
	Form.effectivePrimaryRep:=$site.primaryRep
	If (($site.primaryUseOwn=True) & ($settings#Null))
		Form.effectivePrimaryCompany:=$settings.companyName
		Form.effectivePrimaryRep:=$settings.representativeName
	End if 
	Form.effectiveNthCompany:=$site.nthCompany
	Form.effectiveNthRep:=$site.nthRep
	If (($site.nthUseOwn=True) & ($settings#Null))
		Form.effectiveNthCompany:=$settings.companyName
		Form.effectiveNthRep:=$settings.representativeName
	End if 
	Form.effectiveNthLabel:=NthKanji($site.nthOrder)+"次"

	$workers:=New collection()
	For each ($e; $site.entries.orderBy("entryDate asc"))
		If ($e.worker#Null)
			$workers.push(New object(\
				"fmId"; $e.fmId; \
				"workerFmId"; $e.worker.fmId; \
				"name"; $e.worker.name; \
				"nameKana"; $e.worker.nameKana; \
				"occupation"; $e.worker.occupation; \
				"entryDate"; $e.entryDate; \
				"trainingDate"; EffectiveTrainingDate($e)))
		End if 
	End for each 

	Form.workers:=$workers
	Form.workerCount:=String($workers.length)+" 名"
	Form.selectedWorker:=Null

	// checkbox bindings (entity booleans cannot be checkbox data sources directly)
	Form.sitePrimaryUseOwn:=$site.primaryUseOwn
	Form.siteNthUseOwn:=$site.nthUseOwn
End if 
