# メソッド一覧

`.4dm` ソースの一覧です。`//%attributes` の主な属性は `invisible`（エクスプローラ/実行ダイアログから隠す）です。

## プロジェクトメソッド (`Project/Sources/Methods`)

| メソッド | 属性 | 概要 | 宣言 |
| --- | --- | --- | --- |
| `Project/Sources/Methods/AgeOf.4dm` | — | 年齢 — whole years between a birth date and today (FileMaker showed 年齢 | #DECLARE($birth) -> $age : Integer |
| `Project/Sources/Methods/EffectiveTrainingDate.4dm` | — | EffectiveTrainingDate — the FileMaker c_受入教育実施年月日 calculation: | #DECLARE($entry : Object) -> $date |
| `Project/Sources/Methods/NthKanji.4dm` | — | N次 kanji — the FileMaker c_N次 calculation turned the numeric N次 | #DECLARE($n) -> $kanji : Text |
| `Project/Sources/Methods/OpenWindow.4dm` | — | Opens a form in its own window, reusing an existing window of the same | #DECLARE($formName : Text; $title : Text; $data : Object; $blocking : Boolean) |
| `Project/Sources/Methods/Roster_refresh.4dm` | — | Refreshes the 作業員名簿 header (site + company block) and the row list. | — |
| `Project/Sources/Methods/Roster_reload.4dm` | — | Builds Form.rows for the 作業員名簿 (roster) form. | — |
| `Project/Sources/Methods/SeedData.4dm` | — | Seeds the database from Resources/sampleData.json, which was generated from | #DECLARE($silent : Boolean) |
| `Project/Sources/Methods/SiteDetail_refresh.4dm` | — | Refreshes the computed company names and the worker (入場) list of 現場情報. | — |
| `Project/Sources/Methods/Sites_reload.4dm` | — | Builds Form.sites for the 現場一覧 list box. | #DECLARE($filter : Text) |
| `Project/Sources/Methods/Start.4dm` | — | FMP_ConstructionWorker — 建設業 作業員名簿 (4D port of Claris sample app 0098) | #DECLARE($params : Object) |
| `Project/Sources/Methods/WorkerDetail_refresh.4dm` | — | Refreshes the computed values and the related-entry list of 作業員情報. | — |
| `Project/Sources/Methods/Workers_reload.4dm` | — | Builds Form.workers for the 作業員一覧 list box. | #DECLARE($filter : Text) |
| `Project/Sources/Methods/capture_factory.4dm` | — | capture_factory — form-data factory for dialog_screenshot_with_data. | #DECLARE($formName : Text) : Object  -- called via EXECUTE METHOD(factory; $form; FormName) |
| `Project/Sources/Methods/compileTest.4dm` | {"invisible":true} | %attributes = {"invisible":true} | — |
| `Project/Sources/Methods/dialog_screenshot.4dm` | {"invisible":true} | %attributes = {"invisible":true} | — |
| `Project/Sources/Methods/dialog_screenshot_with_data.4dm` | {"invisible":true} | %attributes = {"invisible":true} | #DECLARE($formName : Text) : Object |
| `Project/Sources/Methods/dump_on_err.4dm` | — | called by test_all's ON ERR CALL | — |
| `Project/Sources/Methods/goto_page_then_screenshot.4dm` | {"invisible":true} | %attributes = {"invisible":true} | — |
| `Project/Sources/Methods/m_About.4dm` | — | menu bar: About 建設業 作業員名簿 | — |
| `Project/Sources/Methods/m_Roster.4dm` | — | menu bar: 作業員名簿 — the printable roster (FileMaker layout 作業員名簿). | — |
| `Project/Sources/Methods/m_Settings.4dm` | — | menu bar: 自社設定 | — |
| `Project/Sources/Methods/m_SiteList.4dm` | — | menu bar: 現場一覧 | — |
| `Project/Sources/Methods/m_WorkerList.4dm` | — | menu bar: 作業員一覧 | — |
| `Project/Sources/Methods/menuSmoke.4dm` | — | — | #DECLARE($params : Object) -> $out : Text |
| `Project/Sources/Methods/screenshot_and_accept.4dm` | {"invisible":true} | %attributes = {"invisible":true} | — |
| `Project/Sources/Methods/test_all.4dm` | — | — | #DECLARE($params : Object) -> $out : Text |
| `Project/Sources/Methods/test_flow.4dm` | — | — | #DECLARE($params : Object) -> $out : Text |

## データベースメソッド (`Project/Sources/DatabaseMethods`)

| メソッド | 属性 | 概要 | 宣言 |
| --- | --- | --- | --- |
| `Project/Sources/DatabaseMethods/onStartup.4dm` | — | Database method — On Startup | — |

## フォームメソッド (`Project/Sources/Forms/*/method.4dm`)

| メソッド | 属性 | 概要 | 宣言 |
| --- | --- | --- | --- |
| `Project/Sources/Forms/About/method.4dm` | — | About — static credit screen for the port. | — |
| `Project/Sources/Forms/Roster/method.4dm` | — | Roster — the printable 作業員名簿 document (FileMaker roster layout). | — |
| `Project/Sources/Forms/Settings/method.4dm` | — | Settings — 自社設定 editor (FileMaker systemDefault). | — |
| `Project/Sources/Forms/SiteDetail/method.4dm` | — | SiteDetail — site editor with the 入場 worker list and effective (c_*) company names. | — |
| `Project/Sources/Forms/SiteList/method.4dm` | — | SiteList — site list with quick filter (FileMaker 現場 layout). | — |
| `Project/Sources/Forms/WorkerDetail/method.4dm` | — | WorkerDetail — worker editor with the 現場（入場） list and computed 年齢. | — |
| `Project/Sources/Forms/WorkerList/method.4dm` | — | WorkerList — worker list with quick filter (FileMaker 作業員 layout). | — |

## オブジェクトメソッド (`Project/Sources/Forms/*/ObjectMethods`)

| メソッド | 属性 | 概要 | 宣言 |
| --- | --- | --- | --- |
| `Project/Sources/Forms/Roster/ObjectMethods/btnPrint.4dm` | — | 印刷… — the roster is a print layout in the original app; on desktop the | — |
| `Project/Sources/Forms/Settings/ObjectMethods/btnSave.4dm` | — | 保存 — stamps the audit fields and saves 自社設定 | — |
| `Project/Sources/Forms/SiteDetail/ObjectMethods/btnRoster.4dm` | — | 名簿を表示 — opens the roster scoped to this site | — |
| `Project/Sources/Forms/SiteDetail/ObjectMethods/btnSave.4dm` | — | 保存 — copies the checkbox bindings back to the entity and saves | — |
| `Project/Sources/Forms/SiteDetail/ObjectMethods/workerList.4dm` | — | 作業員（入場）list: double-click opens the worker detail | — |
| `Project/Sources/Forms/SiteList/ObjectMethods/btnAdd.4dm` | — | 現場を追加 — a new site starts with empty fields. | — |
| `Project/Sources/Forms/SiteList/ObjectMethods/btnOpen.4dm` | — | 開く button — opens the selected site | — |
| `Project/Sources/Forms/SiteList/ObjectMethods/btnRoster.4dm` | — | 名簿 button — opens the roster scoped to the selected site | — |
| `Project/Sources/Forms/SiteList/ObjectMethods/siteList.4dm` | — | 現場一覧 list box: double-click opens the site detail | — |
| `Project/Sources/Forms/WorkerDetail/ObjectMethods/btnSave.4dm` | — | 保存 — stamps the audit fields and saves the worker | — |
| `Project/Sources/Forms/WorkerDetail/ObjectMethods/entryList.4dm` | — | 入場 list: double-click opens the related site | — |
| `Project/Sources/Forms/WorkerList/ObjectMethods/btnAdd.4dm` | — | 作業員を追加 — a new worker starts with empty fields; the FileMaker | — |
| `Project/Sources/Forms/WorkerList/ObjectMethods/btnAll.4dm` | — | 全て表示 button — clears the filter (FileMaker: 全て表示) | — |
| `Project/Sources/Forms/WorkerList/ObjectMethods/btnOpen.4dm` | — | 開く button — opens the selected worker | — |
| `Project/Sources/Forms/WorkerList/ObjectMethods/btnSearch.4dm` | — | 検索 button | — |
| `Project/Sources/Forms/WorkerList/ObjectMethods/workerList.4dm` | — | 作業員一覧 list box: double-click opens the worker detail | — |
