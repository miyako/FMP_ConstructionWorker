// capture_factory — form-data factory for dialog_screenshot_with_data.
// Detail forms need their entity before On Load runs; list/settings/about
// forms initialise themselves and get {}.
//
// #DECLARE($formName : Text) : Object  -- called via EXECUTE METHOD(factory; $form; FormName)

#DECLARE($formName : Text) -> $data : Object

Case of 
	: ($formName="WorkerDetail")
		$data:=New object("worker"; ds.Workers.all().first())
	: ($formName="SiteDetail")
		$data:=New object("site"; ds.Sites.all().first())
	: ($formName="Roster")
		$data:=New object("site"; ds.Sites.all().first())
	Else 
		$data:=New object()
End case
