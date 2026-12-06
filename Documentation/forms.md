# フォーム一覧

`Project/Sources/Forms/` にある 7 つのフォームです。各フォームは `form.4DForm`（JSON）、`method.4dm`（フォームメソッド）、必要に応じて `ObjectMethods/`（オブジェクトメソッド）で構成されます。

| フォーム | タイトル | 概要 | 内容サイズ | 余白 | ページ | オブジェクト | 画面 |
| --- | --- | --- | --- | --- | ---: | --- | --- |
| `About` | 建設業 作業員名簿 について | About — static credit screen for the port. | 480×272 | right=0 / bottom=0 | 2 | button×1, rectangle×1, text×2 | ![建設業 作業員名簿 について](screenshots/about.png) |
| `Roster` | 作業員名簿 | Roster — the printable 作業員名簿 document (FileMaker roster layout). | 2400×762 | right=0 / bottom=20 | 2 | button×2, input×11, listbox×1, rectangle×1, text×11 | ![作業員名簿](screenshots/roster.png) |
| `Settings` | 自社設定 | Settings — 自社設定 editor (FileMaker systemDefault). | 480×282 | right=0 / bottom=20 | 2 | button×2, input×3, rectangle×1, text×5 | ![自社設定](screenshots/settings.png) |
| `SiteDetail` | 現場情報 | SiteDetail — site editor with the 入場 worker list and effective (c_*) company names. | 720×774 | right=0 / bottom=20 | 2 | button×3, checkbox×2, input×16, listbox×1, rectangle×1, text×18 | ![現場情報](screenshots/sitedetail.png) |
| `SiteList` | 現場一覧 | SiteList — site list with quick filter (FileMaker 現場 layout). | 640×492 | right=0 / bottom=20 | 2 | button×3, input×1, listbox×1, rectangle×1, text×1 | ![現場一覧](screenshots/sitelist.png) |
| `WorkerDetail` | 作業員情報 | WorkerDetail — worker editor with the 現場（入場） list and computed 年齢. | 720×793 | right=0 / bottom=20 | 2 | button×2, input×29, listbox×1, rectangle×1, text×29 | ![作業員情報](screenshots/workerdetail.png) |
| `WorkerList` | 作業員一覧 | WorkerList — worker list with quick filter (FileMaker 作業員 layout). | 640×492 | right=0 / bottom=20 | 2 | button×4, input×2, listbox×1, rectangle×1, text×1 | ![作業員一覧](screenshots/workerlist.png) |

## フォーム別メモ

### About

- フォーム定義: `Project/Sources/Forms/About/form.4DForm`
- ウィンドウタイトル: 建設業 作業員名簿 について
- 内容サイズ: 480×272（fixed/fixed）、余白: right=0 / bottom=0
- ページ数: 2、オブジェクト数: 4
- フォームメソッド: `Project/Sources/Forms/About/method.4dm` — About — static credit screen for the port.

### Roster

- フォーム定義: `Project/Sources/Forms/Roster/form.4DForm`
- ウィンドウタイトル: 作業員名簿
- 内容サイズ: 2400×762（fixed/fixed）、余白: right=0 / bottom=20
- ページ数: 2、オブジェクト数: 26
- フォームメソッド: `Project/Sources/Forms/Roster/method.4dm` — Roster — the printable 作業員名簿 document (FileMaker roster layout).
- オブジェクトメソッド:
  - `btnPrint` — 印刷… — the roster is a print layout in the original app; on desktop the

### Settings

- フォーム定義: `Project/Sources/Forms/Settings/form.4DForm`
- ウィンドウタイトル: 自社設定
- 内容サイズ: 480×282（fixed/fixed）、余白: right=0 / bottom=20
- ページ数: 2、オブジェクト数: 11
- フォームメソッド: `Project/Sources/Forms/Settings/method.4dm` — Settings — 自社設定 editor (FileMaker systemDefault).
- オブジェクトメソッド:
  - `btnSave` — 保存 — stamps the audit fields and saves 自社設定

### SiteDetail

- フォーム定義: `Project/Sources/Forms/SiteDetail/form.4DForm`
- ウィンドウタイトル: 現場情報
- 内容サイズ: 720×774（fixed/fixed）、余白: right=0 / bottom=20
- ページ数: 2、オブジェクト数: 41
- フォームメソッド: `Project/Sources/Forms/SiteDetail/method.4dm` — SiteDetail — site editor with the 入場 worker list and effective (c_*) company names.
- オブジェクトメソッド:
  - `btnRoster` — 名簿を表示 — opens the roster scoped to this site
  - `btnSave` — 保存 — copies the checkbox bindings back to the entity and saves
  - `workerList` — 作業員（入場）list: double-click opens the worker detail

### SiteList

- フォーム定義: `Project/Sources/Forms/SiteList/form.4DForm`
- ウィンドウタイトル: 現場一覧
- 内容サイズ: 640×492（fixed/fixed）、余白: right=0 / bottom=20
- ページ数: 2、オブジェクト数: 7
- フォームメソッド: `Project/Sources/Forms/SiteList/method.4dm` — SiteList — site list with quick filter (FileMaker 現場 layout).
- オブジェクトメソッド:
  - `btnAdd` — 現場を追加 — a new site starts with empty fields.
  - `btnOpen` — 開く button — opens the selected site
  - `btnRoster` — 名簿 button — opens the roster scoped to the selected site
  - `siteList` — 現場一覧 list box: double-click opens the site detail

### WorkerDetail

- フォーム定義: `Project/Sources/Forms/WorkerDetail/form.4DForm`
- ウィンドウタイトル: 作業員情報
- 内容サイズ: 720×793（fixed/fixed）、余白: right=0 / bottom=20
- ページ数: 2、オブジェクト数: 62
- フォームメソッド: `Project/Sources/Forms/WorkerDetail/method.4dm` — WorkerDetail — worker editor with the 現場（入場） list and computed 年齢.
- オブジェクトメソッド:
  - `btnSave` — 保存 — stamps the audit fields and saves the worker
  - `entryList` — 入場 list: double-click opens the related site

### WorkerList

- フォーム定義: `Project/Sources/Forms/WorkerList/form.4DForm`
- ウィンドウタイトル: 作業員一覧
- 内容サイズ: 640×492（fixed/fixed）、余白: right=0 / bottom=20
- ページ数: 2、オブジェクト数: 9
- フォームメソッド: `Project/Sources/Forms/WorkerList/method.4dm` — WorkerList — worker list with quick filter (FileMaker 作業員 layout).
- オブジェクトメソッド:
  - `btnAdd` — 作業員を追加 — a new worker starts with empty fields; the FileMaker
  - `btnAll` — 全て表示 button — clears the filter (FileMaker: 全て表示)
  - `btnOpen` — 開く button — opens the selected worker
  - `btnSearch` — 検索 button
  - `workerList` — 作業員一覧 list box: double-click opens the worker detail
