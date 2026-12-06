# FMP_ConstructionWorker — 建設業 作業員名簿 (4D port)

A 4D 21.2 port of the Claris FileMaker sample app **0098 「建設業 作業員名簿」**
(construction-industry worker roster), published by Claris International Inc.
at https://content.claris.com/jpapps/0098.

The original FileMaker file is **not** included (see `/Source/`, gitignored);
the schema and the sample records were extracted from it with
[fmptools](https://github.com/evanmiller/fmptools) (`fmp2json`/`fmp2sqlite`)
and rebuilt as a native 4D project. See
[Documentation/Port-mapping.md](<Documentation/Port-mapping.md>) for the
full mapping, the calculation-field reconstruction and the fmptools
chokepoints hit along the way.

## What the app does

A construction company keeps a roster of its workers (作業員) and the sites
they work on (現場). Workers are attached to sites through entry records
(入場: entry date + safety-training date). The roster (作業員名簿) is the
printable sheet presented to the prime contractor — its header carries the
site, the primary contractor and the Nth-tier company, each of which can
fall back to the company-wide 自社設定 when the site opts in.

| Form | Original layout | Content |
|---|---|---|
| `WorkerList` | 作業員 | worker list with computed 年齢 / site names, 検索 / 全て表示, 作業員を追加 |
| `WorkerDetail` | 作業員情報 | all worker fields + related 入場 list |
| `SiteList` | 現場 | site list with 作業員数, 現場を追加, 名簿 |
| `SiteDetail` | 現場情報 | site fields, 自社名利用 flags, effective (c_*) company preview, worker list |
| `Roster` | 作業員名簿 (print) | header block + one row per 入場 with the full worker columns |
| `Settings` | 自社設定 | system title / company name / representative |
| `About` | About | about box |

Dark mode: the UI follows the OS appearance via
`Project/Sources/styleSheets.css` (`prefers-color-scheme` media queries,
classes `pageBg` / `uiText` / `uiInput` / `uiReadout` / `uiList`). The brand
header band and the Roster print document stay light in both modes — the
roster is meant to be printed.

## Running

Open `Project/FMP_ConstructionWorker.4DProject` with 4D 21.2
(compatibilityVersion `2102`). First launch seeds the sample data
automatically (`SeedData`, from `Resources/sampleData.json`); the menu bar
has 作業員一覧 / 現場一覧 / 作業員名簿 / 自社設定 / About.

Headless test (tool4d 21.2 LTS):

```sh
tool4d --startup-method=test_all \
  --project="$PWD/Project/FMP_ConstructionWorker.4DProject" \
  --data="$PWD/Project/Data/FMP_ConstructionWorker.4DD" --create-data
# PASS … SUMMARY pass=9 fail=0
```

`test_flow` exercises the button logic without UI, `compileTest` dumps a
whole-project `Compile project` result to `compile.json`, `menuSmoke`
verifies every menu-bar entry point opens its window.

GUI screenshots (full 4D, `dialog_screenshot_with_data` chain) are in
`output/caps/` after `./dev/capture.sh`.

## Schema

`Workers` ← `SiteEntries` → `Sites` (ORDA `worker` / `entries` and `site` /
`entries`), plus `AppSettings`. FileMaker's UUID primary keys are preserved
verbatim in `fmId` columns; the 4D keys are longint autosequences (Text PKs
and UUID-flavoured relation endpoints are not usable on 21.2 — see the
port-mapping doc). The blank `blank` and empty `gSystem` tables of the
source are not ported.

## Quality gates

```sh
./dev/check.sh          # LSP validate + catalog DTD + form schema + object methods + test_all
./dev/run4d.sh test_all # headless acceptance test only
./dev/capture.sh        # GUI screenshots into output/caps/
```

## Credits

- Original app: Claris sample app 0098, https://content.claris.com/jpapps/0098.
- Extraction: [fmptools](https://github.com/evanmiller/fmptools) (MIT).
