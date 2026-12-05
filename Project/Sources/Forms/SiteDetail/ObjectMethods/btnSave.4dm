// 保存 — copies the checkbox bindings back to the entity and saves

var $stamp : Text

Form.site.primaryUseOwn:=Form.sitePrimaryUseOwn
Form.site.nthUseOwn:=Form.siteNthUseOwn
$stamp:=String(Current date)+" "+String(Current time)
Form.site.updatedStamp:=$stamp
Form.site.updatedBy:=Current user
Form.site.save()
SiteDetail_refresh()
