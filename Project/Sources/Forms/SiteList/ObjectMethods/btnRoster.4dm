// 名簿 button — opens the roster scoped to the selected site

If (Form.selectedSite#Null)
	OpenWindow("Roster"; "作業員名簿"; New object("site"; \
		ds.Sites.query("fmId = :1"; Form.selectedSite.fmId).first()); False)
Else 
	OpenWindow("Roster"; "作業員名簿"; New object(); False)
End if 
