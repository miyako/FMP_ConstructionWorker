// Builds Form.rows for the 作業員名簿 (roster) form.
// One row per 入場 record: the worker's full roster columns plus that
// entry's dates and the site it belongs to. The FileMaker layout this
// mirrors is a flat roster table; whether it was site-scoped cannot be
// recovered from the dump (see Documentation/Port-mapping.md), so the port
// shows every entry and lets the header carry the site context passed in
// Form.site (Null = 自社設定 header only).

var $rows : Collection
var $e : Object
var $w : Object
var $s : Object
var $no : Integer
var $bp : Text
$no:=0

$rows:=New collection()
For each ($e; ds.SiteEntries.all().orderBy("entryDate asc"))
	$w:=$e.worker
	$s:=$e.site
	If (($w#Null) & ($s#Null))
		$no+=1
		If (($w.bpLow>"") & ($w.bpHigh>""))
			$bp:=$w.bpLow+"～"+$w.bpHigh
		Else 
			$bp:=""
		End if 
		$rows.push(New object(\
			"no"; $no; \
			"bpText"; $bp; \
			"entryFmId"; $e.fmId; \
			"siteFmId"; $s.fmId; \
			"siteName"; $s.siteName; \
			"officeName"; $s.officeName; \
			"name"; $w.name; \
			"nameKana"; $w.nameKana; \
			"occupation"; $w.occupation; \
			"birthDate"; $w.birthDate; \
			"age"; String(AgeOf($w.birthDate))+" 歳"; \
			"experienceYears"; $w.experienceYears; \
			"address"; $w.address; \
			"addressTel"; $w.addressTel; \
			"familyContact"; $w.familyContact; \
			"familyTel"; $w.familyTel; \
			"lastCheckupDate"; $w.lastCheckupDate; \
			"bpLow"; $w.bpLow; \
			"bpHigh"; $w.bpHigh; \
			"bloodType"; $w.bloodType; \
			"specialCheckupDate"; $w.specialCheckupDate; \
			"specialCheckupType"; $w.specialCheckupType; \
			"hireDate"; $w.hireDate; \
			"employmentInsurance"; $w.employmentInsurance; \
			"pensionInsurance"; $w.pensionInsurance; \
			"healthInsurance"; $w.healthInsurance; \
			"trainingDate"; EffectiveTrainingDate($e); \
			"entryDate"; $e.entryDate; \
			"foremanEducation"; $w.foremanEducation; \
			"skillTraining"; $w.skillTraining; \
			"license"; $w.license; \
			"kentaiBook"; $w.kentaiBook; \
			"employmentInsuranceNumber"; $w.employmentInsuranceNumber))
	End if 
End for each 

Form.rows:=$rows
Form.rowCount:=String($rows.length)+" 名"
