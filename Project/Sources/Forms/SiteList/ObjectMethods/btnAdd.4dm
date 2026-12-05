// 現場を追加 — a new site starts with empty fields.

var $site : Object
var $stamp : Text

$site:=ds.Sites.new()
$site.officeName:=""
$site.chiefName:=""
$site.primaryCompany:=""
$site.primaryRep:=""
$site.nthCompany:=""
$site.nthRep:=""
$site.nthOrder:=""
$site.siteName:=""
$site.note:=""
$site.nthUseOwn:=False
$site.primaryUseOwn:=False
$stamp:=String(Current date)+" "+String(Current time)
$site.createdStamp:=$stamp
$site.createdBy:=Current user
$site.updatedStamp:=$stamp
$site.updatedBy:=Current user
$site.save()

OpenWindow("SiteDetail"; "現場情報"; New object("site"; $site); True)
Sites_reload("")
