// 開く button — opens the selected worker

If (Form.selectedWorker#Null)
	OpenWindow("WorkerDetail"; "作業員情報"; New object("worker"; \
		ds.Workers.query("fmId = :1"; Form.selectedWorker.fmId).first()); True)
	Workers_reload(Form.searchText)
End if 
