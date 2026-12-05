#DECLARE($params : Object) -> $out : Text
// headless test suite: seed + assertions; prints PASS/FAIL lines, ends with QUIT 4D
ON ERR CALL("dump_on_err"; ek local)

var $pass; $fail : Integer
var $log : Text

SeedData(True)

// --- counts (the blank 現場 template record in the source is not seeded)
var $c : Object
$c:=New object()
$c.workers:=ds.Workers.all().length
$c.sites:=ds.Sites.all().length
$c.entries:=ds.SiteEntries.all().length
$c.settings:=ds.AppSettings.all().length
If (($c.workers=4) & ($c.sites=4) & ($c.entries=9) & ($c.settings=1))
	$pass+=1
	$log:="PASS counts "+JSON Stringify($c)
Else
	$fail+=1
	$log:="FAIL counts "+JSON Stringify($c)
End if
LOG EVENT(Into system standard outputs; $log)

// --- provenance: original FileMaker UUIDs kept verbatim
var $yamada : cs.WorkersEntity
$yamada:=ds.Workers.query("name = :1"; "山田　太郎").first()
If ($yamada#Null)
	If ($yamada.fmId="74747CE9-B8FB-4E3F-8F7E-716F49D5287E")
		$pass+=1
		LOG EVENT(Into system standard outputs; "PASS worker fmId verbatim")
	Else
		$fail+=1
		LOG EVENT(Into system standard outputs; "FAIL worker fmId="+$yamada.fmId)
	End if
Else
	$fail+=1
	LOG EVENT(Into system standard outputs; "FAIL worker 山田　太郎 not found")
End if

// --- dates arrived as ISO strings and are real 4D dates
If ($yamada#Null)
	If ($yamada.birthDate=!1975-10-14!)
		$pass+=1
		LOG EVENT(Into system standard outputs; "PASS birthDate is a date")
	Else
		$fail+=1
		LOG EVENT(Into system standard outputs; "FAIL birthDate="+String($yamada.birthDate))
	End if
End if

// --- relation traversal: worker -> entries -> site (FileMaker 入場 graph)
If ($yamada#Null)
	If ($yamada.entries.length=4)
		$pass+=1
		LOG EVENT(Into system standard outputs; "PASS 1toN entries="+String($yamada.entries.length))
	Else
		$fail+=1
		LOG EVENT(Into system standard outputs; "FAIL 1toN entries="+String($yamada.entries.length))
	End if
	// Nto1: 入場.現場 resolved to the site entity
	var $e : Object
	For each ($e; $yamada.entries)
		If ($e.site#Null)
			$pass+=1
			LOG EVENT(Into system standard outputs; "PASS Nto1 site="+$e.site.siteName)
		Else
			$fail+=1
			LOG EVENT(Into system standard outputs; "FAIL Nto1 site Null")
		End if 
	End for each 
End if

// --- c_受入教育実施年月日 calculation: sameAsEntry -> entryDate
var $damEntry : Object
$damEntry:=ds.SiteEntries.query("entryDate = :1"; !2020-04-01!).first()
If ($damEntry#Null)
	If (EffectiveTrainingDate($damEntry)=$damEntry.entryDate)
		$pass+=1
		LOG EVENT(Into system standard outputs; "PASS effective training date = entry date")
	Else
		$fail+=1
		LOG EVENT(Into system standard outputs; "FAIL effective training date")
	End if
Else
	$fail+=1
	LOG EVENT(Into system standard outputs; "FAIL sameAsEntry entry not found")
End if

// --- N次 kanji calculation
If ((NthKanji("2")="二") & (NthKanji("5")="五") & (NthKanji("9")="九"))
	$pass+=1
	LOG EVENT(Into system standard outputs; "PASS NthKanji")
Else
	$fail+=1
	LOG EVENT(Into system standard outputs; "FAIL NthKanji")
End if

// --- computed c_* company names: 自社名利用 flag falls back to AppSettings
var $hospital : cs.SitesEntity
$hospital:=ds.Sites.query("siteName = :1"; "XX病院　改修").first()
If ($hospital#Null)
	If ($hospital.nthUseOwn)
		$pass+=1
		LOG EVENT(Into system standard outputs; "PASS nthUseOwn flag seeded")
	Else
		$fail+=1
		LOG EVENT(Into system standard outputs; "FAIL nthUseOwn flag")
	End if
Else
	$fail+=1
	LOG EVENT(Into system standard outputs; "FAIL site XX病院　改修 not found")
End if

LOG EVENT(Into system standard outputs; "SUMMARY pass="+String($pass)+" fail="+String($fail))
QUIT 4D
