// 作業員（入場）list: double-click opens the worker detail

Case of 
	: (FORM Event.code=On Double Clicked)
		If (Form.selectedWorker#Null)
			OpenWindow("WorkerDetail"; "作業員情報"; New object("worker"; \
				ds.Workers.query("fmId = :1"; Form.selectedWorker.workerFmId).first()); True)
			SiteDetail_refresh()
		End if 
End case
