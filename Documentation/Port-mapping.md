# Port mapping — 建設業 作業員名簿 (Claris sample 0098) → 4D 21.2

Source: `建設業 作業員名簿.fmp12` (published by Claris International Inc. at
https://content.claris.com/jpapps/0098). The `.fmp12` itself is **not** part
of this repository (`/Source/` is gitignored); this port was built from data
extracted with `fmptools` (github.com/evanmiller/fmptools, MIT).

Download note: `https://content.claris.com/jpapps/0098` serves an HTML
landing page; the binary is at `https://content.claris.com/jpapps/app0098`
and arrives as a zip whose member name is the Japanese file name. Stock
`fmp2json`/`fmp2sqlite` handled this file without the chunk-0x25 patch that
app0123 needed.

## Schema mapping

| FileMaker table | 4D dataclass | Notes |
|---|---|---|
| 作業員 | `Workers` | 主キー → `fmId` (verbatim UUID) + longint `id` autosequence PK |
| 現場 | `Sites` | same UUID→longint treatment |
| 入場 | `SiteEntries` | 外部キー_現場 / 外部キー_作業員 (UUIDs) → longint `siteID`/`workerID` resolved through `*.fmId`; originals kept in `siteFmRef`/`workerFmRef` |
| systemDefault | `AppSettings` | single-row 自社設定 (title, company, representative) |
| blank | — | not ported: an empty layout scratch table (1 blank row) |
| gSystem | — | not ported: 0 rows in the source; its intended globals live in `systemDefault` |

Why the UUID→longint dance: on 4D 21.2 a Text/Alpha primary key fails
data-file creation (`Wrong field type`), and a relation with an Alpha UUID
endpoint is **silently dropped** by the catalog importer (ORDA traversal
then returns Null with no dialog and no log). The port therefore uses
longint keys everywhere and keeps the FileMaker UUIDs as plain Text columns.

Field mapping highlights (作業員 → `Workers`):

| FileMaker field | 4D field | Type |
|---|---|---|
| 氏名 / 氏名ふりがな / 職種 / 特記事項 | `name` / `nameKana` / `occupation` / `note` | Text |
| 生年月日 / 雇入年月日 / 最近の健康診断日 / 特殊健康診断日 | `birthDate` / `hireDate` / `lastCheckupDate` / `specialCheckupDate` | **Date** (source stored `YYYY/MM/DD` text) |
| 経験年数 | `experienceYears` | Text (source stored "15" as text) |
| 健康保険 / 年金保険 / 雇用保険 | `healthInsurance` / `pensionInsurance` / `employmentInsurance` | Text |
| 雇入職長特別教育 / 技能講習 / 免許 | `foremanEducation` / `skillTraining` / `license` | Text, `\n`-separated items preserved verbatim |
| 現住所 / 現住所TEL / 家族連絡先 / 家族連絡先TEL / 現住所郵便番号 | `address` / `addressTel` / `familyContact` / `familyTel` / `postalCode` | Text |
| 血圧下 / 血圧上 / 血液型 | `bpLow` / `bpHigh` / `bloodType` | Text |
| 特殊健康診断種類 / 雇用保険被保険者番号 / 建退共手帳所有の有無 | `specialCheckupType` / `employmentInsuranceNumber` / `kentaiBook` | Text |
| 備考 | `remarks` | Text (excluded from the roster print in the source) |
| audit ×4 | `createdStamp` / `createdBy` / `updatedStamp` / `updatedBy` | Text, verbatim |

Field mapping highlights (現場 → `Sites`):

| FileMaker field | 4D field | Type |
|---|---|---|
| 事業所の名称 / 所長名 | `officeName` / `chiefName` | Text |
| 一次会社名 / 一次代表者名 | `primaryCompany` / `primaryRep` | Text |
| N次会社名 / N次代表者名 / N次 | `nthCompany` / `nthRep` / `nthOrder` | Text (`nthOrder` keeps "2","3","5") |
| 現場名 / 備考 | `siteName` / `note` | Text |
| _flg_一次_自社名利用 / _flg_N次_自社名利用 | `primaryUseOwn` / `nthUseOwn` | Boolean |

Field mapping highlights (入場 → `SiteEntries`):

| FileMaker field | 4D field | Type |
|---|---|---|
| 外部キー_現場 / 外部キー_作業員 | `siteID` (+ `siteFmRef`) / `workerID` (+ `workerFmRef`) | Longint FK (+ Text provenance) |
| 入場年月日 / 受入教育実施年月日 | `entryDate` / `trainingDate` | Date |
| _flg_入場年月日と同じ | `sameAsEntry` | Boolean |

FileMaker calculations (unstored, empty/absent in the fmp2sqlite dump):

| Calculation | Port implementation |
|---|---|
| 作業員.年齢 | `AgeOf(birthDate)` project method; shown as `NN 歳` in lists and the roster |
| 現場.c_一次会社名 / c_一次代表者名 / c_N次会社名 / c_N次代表者名 | `SiteDetail_refresh` / `Roster_refresh`: the `_flg_*_自社名利用` flag substitutes `AppSettings.companyName` / `representativeName` |
| 現場.c_N次 (二/三/五 kanji) | `NthKanji(nthOrder)` project method |
| 入場.c_受入教育実施年月日 | `EffectiveTrainingDate(entry)`: `entryDate` when `sameAsEntry`, else `trainingDate` |

## Data mapping

4 workers, 4 sites, 9 entries, 1 settings row. The source's fifth 現場 row
(`AECAF8A1-…`, 修正名 山口　郷子) is an empty template record — every content
field is blank — and is not seeded. `systemDefault.システムロゴ` is a
container token (`0D`); container content is not exported by fmptools, so
`AppSettings` has no logo field (the roster header in the source screenshot
shows no logo either).

All foreign keys verified programmatically: every 入場 row resolves to a
seeded worker and site through the verbatim UUIDs.

Dates: the FileMaker dump carries `YYYY/MM/DD` text; `sampleData.json`
normalises to ISO `YYYY-MM-DD` and `SeedData` stores real 4D dates.
FileMaker Private Use Area characters (U+E000–U+F8FF) were stripped from all
seeded strings — none were present in this file, but the check is kept in
the extraction script.

## UI mapping

FileMaker layouts/scripts are not recoverable from the dump; the port
reconstructs the UI from the two Claris product screenshots
(`docs/ss1.jpg` menu/splash, `docs/ss2.jpg` roster print layout) and the
field lists. OCR used macOS Vision (`dev/ocr.swift`), not tesseract.

| FileMaker layout | 4D form |
|---|---|
| splash / menu (作業員 / 現場 / 自社設定 / About / Info / 設定) | menu bar bar 1: 作業員一覧 / 現場一覧 / 作業員名簿 / 自社設定 / About; `Start` opens `WorkerList` |
| 作業員 list | `WorkerList` — 氏名/ふりがな/職種/年齢/現場, 検索 / 全て表示, 作業員を追加, 開く |
| 作業員 detail | `WorkerDetail` — two-column field editor + 入場 list |
| 現場 list | `SiteList` — 現場名/事業所の名称/所長名/一次会社名/N次/作業員数, 現場を追加, 名簿, 開く |
| 現場 detail | `SiteDetail` — site fields, 自社名利用 checkboxes, effective company preview (the c_* values), 入場 worker list |
| 作業員名簿 (print layout) | `Roster` — paper-style header (事業所の名称/所長名/現場名/company chain/自社 block + consent text) over a 27-column list, one row per 入場 |
| 自社設定 | `Settings` — systemDefault fields |
| Info / 設定 / アンケート-type entries | not ported (Claris-web specific or duplicates of 自社設定) |

Roster scope decision: `ss2.jpg` shows ~8 worker rows while site
`◯◯ビル新築工事` has only 3 入場 records — the visible rows match the
*global* entry list (each worker appears once per site they are entered
at). The port therefore lists **every** 入場 row joined to its worker, with
the site name in the row data; opening the roster from a site passes that
site for the header block only. If the original was site-scoped the dump
cannot prove it — noted as an assumption.

Window behaviour follows the 4dstartup pattern: one UI process, windows
reused by title, `DIALOG(...; *)` for lists and blocking `DIALOG` for
details, menu-bar methods that never hop through `CALL WORKER(1; …)`.

## Verification

* `fmp2sqlite` row counts vs seeded counts (4/4/9/1 after dropping the
  blank 現場 row).
* `dev/check.sh`: 4dlsp validate (0 diagnostics), catalog DTD, form schema,
  object-method wiring, `test_all` acceptance assertions.
* `dev/capture.sh`: GUI screenshots of every form via the 4dcli
  `dialog_screenshot_with_data` chain.
