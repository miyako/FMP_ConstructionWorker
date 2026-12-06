// Settings — 自社設定 editor (FileMaker systemDefault).

Case of 
	: (FORM Event.code=On Load)
		Form.settings:=ds.AppSettings.all().first()
		If (Form.settings=Null)
			Form.settings:=ds.AppSettings.new()
			Form.settings.systemTitle:="建設業 作業員名簿"
		End if 
End case
