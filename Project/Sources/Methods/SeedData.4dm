// Seeds the database from Resources/sampleData.json, which was generated from
// the original 建設業 作業員名簿.fmp12 dump (fmp2sqlite; see Documentation/Port-mapping.md).
// The original FileMaker UUID primary keys are kept verbatim in each table's
// fmId column (provenance); 4D longint ids are assigned by autosequence and
// the foreign keys (入場.外部キー_現場/_作業員, FileMaker UUIDs in the source)
// are resolved here through fmId→id maps.
// FileMaker dates arrive as ISO "YYYY-MM-DD" strings (or Null) and are stored
// as real 4D dates; the unstored c_* calculation columns are recomputed in
// the forms. Runs only when the database is empty.

#DECLARE($silent : Boolean)

var $data : Object
var $file : 4D.File

If (ds.Workers.all().length>0)
	If (Not($silent))
		ALERT("サンプルデータは既に登録されています。")
	End if 
	return 
End if 

$file:=File("/RESOURCES/sampleData.json")
If (Not($file.exists))
	If (Not($silent))
		ALERT("sampleData.json が見つかりません。")
	End if
	return
End if 

$data:=JSON Parse($file.getText())

// --- pass 1: parents (no foreign keys); ISO date strings -> 4D dates
var $rows : Collection
var $row : Object
var $rec : Object

$rows:=New collection()
For each ($row; $data.workers)
	$rec:=$row
	If ($row.birthDate#Null)
		$rec.birthDate:=Date($row.birthDate)
	End if 
	If ($row.hireDate#Null)
		$rec.hireDate:=Date($row.hireDate)
	End if 
	If ($row.lastCheckupDate#Null)
		$rec.lastCheckupDate:=Date($row.lastCheckupDate)
	End if 
	If ($row.specialCheckupDate#Null)
		$rec.specialCheckupDate:=Date($row.specialCheckupDate)
	End if 
	$rows.push($rec)
End for each 
ds.Workers.fromCollection($rows)

$rows:=New collection()
For each ($row; $data.sites)
	$rows.push($row)
End for each 
ds.Sites.fromCollection($rows)

$rows:=New collection()
For each ($row; $data.settings)
	$rows.push($row)
End for each 
ds.AppSettings.fromCollection($rows)

// fmId → id lookup maps
var $workerIds : Object
var $siteIds : Object
$workerIds:=New object()
$siteIds:=New object()

var $e : Object
For each ($e; ds.Workers.all())
	$workerIds[$e.fmId]:=$e.id
End for each 
For each ($e; ds.Sites.all())
	$siteIds[$e.fmId]:=$e.id
End for each 

// --- pass 2: children (foreign keys resolved from the fmId maps)
$rows:=New collection()
For each ($row; $data.entries)
	$rec:=New object("fmId"; $row.fmId; \
		"siteID"; Num($siteIds[$row.siteFmId]); \
		"siteFmRef"; $row.siteFmId; \
		"workerID"; Num($workerIds[$row.workerFmId]); \
		"workerFmRef"; $row.workerFmId; \
		"entryDate"; Null; \
		"trainingDate"; Null; \
		"sameAsEntry"; $row.sameAsEntry; \
		"createdStamp"; $row.createdStamp; \
		"createdBy"; $row.createdBy; \
		"updatedStamp"; $row.updatedStamp; \
		"updatedBy"; $row.updatedBy)
	If ($row.entryDate#Null)
		$rec.entryDate:=Date($row.entryDate)
	End if 
	If ($row.trainingDate#Null)
		$rec.trainingDate:=Date($row.trainingDate)
	End if 
	$rows.push($rec)
End for each 
ds.SiteEntries.fromCollection($rows)
