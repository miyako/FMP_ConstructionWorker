// Builds Form.sites for the 現場一覧 list box.
// 作業員数 (workers on site) is derived from the related 入場 records.

#DECLARE($filter : Text)

var $sites : Collection
$sites:=New collection()

var $site : Object
var $e : Object

If ($filter=Null)
	$filter:=""
End if 

For each ($site; ds.Sites.all().orderBy("siteName asc; officeName asc"))
	If ($filter="") | ((Position($filter; $site.siteName)>0) | (Position($filter; $site.officeName)>0))
		$sites.push(New object(\
			"fmId"; $site.fmId; \
			"siteName"; $site.siteName; \
			"officeName"; $site.officeName; \
			"chiefName"; $site.chiefName; \
			"primaryCompany"; $site.primaryCompany; \
			"workerCount"; $site.entries.length; \
			"nthKanji"; NthKanji($site.nthOrder)))
	End if 
End for each 

Form.sites:=$sites
Form.countText:=String($sites.length)+" 件"
Form.selectedSite:=Null
