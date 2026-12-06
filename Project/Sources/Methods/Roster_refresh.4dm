// Refreshes the 作業員名簿 header (site + company block) and the row list.
// Form.site may be Null (opened from the menu): the header then falls back
// to 自社設定 values, matching the FileMaker splash/systemDefault behaviour.

var $site : Object
var $settings : Object

$site:=Form.site
$settings:=ds.AppSettings.all().first()

Form.headerOfficeName:=""
Form.headerChiefName:=""
Form.headerPrimaryCompany:=""
Form.headerPrimaryRep:=""
Form.headerNthCompany:=""
Form.headerNthRep:=""
Form.headerNthLabel:=""
Form.headerSiteName:=""
If ($settings#Null)
	Form.headerCompanyName:=$settings.companyName
	Form.headerRepresentativeName:=$settings.representativeName
	Form.headerSystemTitle:=$settings.systemTitle
Else 
	Form.headerCompanyName:=""
	Form.headerRepresentativeName:=""
	Form.headerSystemTitle:="建設業 作業員名簿"
End if 

If ($site#Null)
	Form.headerOfficeName:=$site.officeName
	Form.headerChiefName:=$site.chiefName
	Form.headerSiteName:=$site.siteName
	Form.headerPrimaryCompany:=$site.primaryCompany
	Form.headerPrimaryRep:=$site.primaryRep
	If (($site.primaryUseOwn=True) & ($settings#Null))
		Form.headerPrimaryCompany:=$settings.companyName
		Form.headerPrimaryRep:=$settings.representativeName
	End if 
	Form.headerNthCompany:=$site.nthCompany
	Form.headerNthRep:=$site.nthRep
	If (($site.nthUseOwn=True) & ($settings#Null))
		Form.headerNthCompany:=$settings.companyName
		Form.headerNthRep:=$settings.representativeName
	End if 
	Form.headerNthLabel:=NthKanji($site.nthOrder)+"次"
End if 

Roster_reload()

Form.createdText:=String(Current date)+" 作成"
