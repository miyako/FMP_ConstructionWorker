// 作業員一覧 list box: double-click opens the worker detail

Case of 
	: (FORM Event.code=On Double Clicked)
		If (Form.selectedWorker#Null)
			OpenWindow("WorkerDetail"; "作業員情報"; New object("worker"; \
				ds.Workers.query("fmId = :1"; Form.selectedWorker.fmId).first()); True)
			Workers_reload(Form.searchText)
		End if 
End case
