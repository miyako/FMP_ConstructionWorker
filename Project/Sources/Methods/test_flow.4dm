#DECLARE($params : Object) -> $out : Text
// headless flow tests: the data logic behind the form buttons and list
// reloads, exercised without UI (shared-desktop rule). Ends with QUIT 4D.
ON ERR CALL("dump_on_err"; ek local)

var $pass; $fail : Integer
var $log : Text

SeedData(True)

// --- Workers_reload filter logic (data level): name/kana/occupation substring match
var $hits : Integer
$hits:=0
var $w : Object
For each ($w; ds.Workers.all())
	If (Position("山田"; $w.name)>0) | (Position("山田"; $w.nameKana)>0) | (Position("山田"; $w.occupation)>0)
		$hits+=1
	End if 
End for each 
If ($hits=1)
	$pass+=1
	LOG EVENT(Into system standard outputs; "PASS worker filter 山田 hits=1")
Else
	$fail+=1
	LOG EVENT(Into system standard outputs; "FAIL worker filter 山田 hits="+String($hits))
End if

// --- Sites_reload: every site has its entries reachable through the relation
var $site : cs.SitesEntity
$site:=ds.Sites.query("siteName = :1"; "◯◯ビル新築工事　２次請け").first()
If ($site#Null)
	If ($site.entries.length=3)
		$pass+=1
		LOG EVENT(Into system standard outputs; "PASS site entries=3")
	Else
		$fail+=1
		LOG EVENT(Into system standard outputs; "FAIL site entries="+String($site.entries.length))
	End if
Else
	$fail+=1
	LOG EVENT(Into system standard outputs; "FAIL site ◯◯ビル not found")
End if

// --- 作業員を追加 + save (btnAdd / btnSave data path)
var $stamp : Text
var $newWorker : cs.WorkersEntity
$newWorker:=ds.Workers.new()
$newWorker.name:=""
$newWorker.nameKana:=""
$newWorker.occupation:=""
$stamp:=String(Current date)+" "+String(Current time)
$newWorker.createdStamp:=$stamp
$newWorker.createdBy:=Current user
$newWorker.updatedStamp:=$stamp
$newWorker.updatedBy:=Current user
$newWorker.save()
If ($newWorker.id>0)
	$pass+=1
	LOG EVENT(Into system standard outputs; "PASS worker create id="+String($newWorker.id))
Else
	$fail+=1
	LOG EVENT(Into system standard outputs; "FAIL worker create")
End if

// --- 入場追加: attach the new worker to a site (the join the roster prints)
var $newEntry : cs.SiteEntriesEntity
$newEntry:=ds.SiteEntries.new()
$newEntry.siteID:=$site.id
$newEntry.workerID:=$newWorker.id
$newEntry.entryDate:=Current date
$newEntry.sameAsEntry:=True
$newEntry.createdStamp:=$stamp
$newEntry.createdBy:=Current user
$newEntry.save()
If (($newEntry#Null) & ($newEntry.site.id=$site.id) & ($newEntry.worker.id=$newWorker.id))
	$pass+=1
	LOG EVENT(Into system standard outputs; "PASS new entry Nto1 resolves")
Else
	$fail+=1
	LOG EVENT(Into system standard outputs; "FAIL new entry Nto1")
End if

// --- integrity: deleting a worker that still has entries must be rejected
var $rejected : Boolean
var $yamada : cs.WorkersEntity
$rejected:=False
ON ERR CALL("dump_on_err"; ek local)
$yamada:=ds.Workers.query("name = :1"; "山田　太郎").first()
$yamada.drop()
If (Last errors.length>0)
	$rejected:=True
End if
ON ERR CALL(""; ek local)
If ($rejected)
	$pass+=1
	LOG EVENT(Into system standard outputs; "PASS delete rejected by integrity")
Else
	$fail+=1
	LOG EVENT(Into system standard outputs; "FAIL delete was allowed")
End if

// --- cleanup the flow-test rows
$newEntry.drop()
$newWorker.drop()
If ((ds.Workers.all().length=4) & (ds.SiteEntries.all().length=9))
	$pass+=1
	LOG EVENT(Into system standard outputs; "PASS cleanup restored counts")
Else
	$fail+=1
	LOG EVENT(Into system standard outputs; "FAIL cleanup counts workers="+String(ds.Workers.all().length)+" entries="+String(ds.SiteEntries.all().length))
End if

LOG EVENT(Into system standard outputs; "SUMMARY pass="+String($pass)+" fail="+String($fail))
QUIT 4D
