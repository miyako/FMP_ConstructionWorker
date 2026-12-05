// 作業員を追加 — a new worker starts with empty fields; the FileMaker
// scripts likewise created records from the list.

var $worker : Object
var $stamp : Text

$worker:=ds.Workers.new()
$worker.name:=""
$worker.nameKana:=""
$worker.occupation:=""
$worker.note:=""
$stamp:=String(Current date)+" "+String(Current time)
$worker.createdStamp:=$stamp
$worker.createdBy:=Current user
$worker.updatedStamp:=$stamp
$worker.updatedBy:=Current user
$worker.save()

OpenWindow("WorkerDetail"; "作業員情報"; New object("worker"; $worker); True)
Workers_reload(Form.searchText)
