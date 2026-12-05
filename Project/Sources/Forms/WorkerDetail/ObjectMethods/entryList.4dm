// 入場 list: double-click opens the related site

Case of 
	: (FORM Event.code=On Double Clicked)
		If (Form.selectedEntry#Null)
			OpenWindow("SiteDetail"; "現場情報"; New object("site"; \
				ds.Sites.query("fmId = :1"; Form.selectedEntry.siteFmId).first()); True)
			WorkerDetail_refresh()
		End if 
End case
