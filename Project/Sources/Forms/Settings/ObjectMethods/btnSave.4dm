// 保存 — stamps the audit fields and saves 自社設定

var $stamp : Text

$stamp:=String(Current date)+" "+String(Current time)
Form.settings.updatedStamp:=$stamp
Form.settings.updatedBy:=Current user
Form.settings.save()
