// 保存 — stamps the audit fields and saves the worker

var $stamp : Text

$stamp:=String(Current date)+" "+String(Current time)
Form.worker.updatedStamp:=$stamp
Form.worker.updatedBy:=Current user
Form.worker.save()
WorkerDetail_refresh()
