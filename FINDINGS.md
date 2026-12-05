# FINDINGS — building the 0098 port

Chokepoints, failures and reusable findings from this port. Anything
generic enough for the skillset is also proposed upstream (see the PR
against `miyako/skills`).

## FileMaker extraction (4dfmp12)

* `https://content.claris.com/jpapps/0098` is an HTML landing page, not the
  binary. The file comes from `https://content.claris.com/jpapps/app0098`
  (same pattern as app0123's `/jpapps/app0123`); it is a zip whose single
  member keeps the Japanese file name — extract with Python `zipfile`, the
  member name is valid UTF-8 here (no Shift-JIS re-decode needed).
* Stock `fmp2json`/`fmp2sqlite` handled this file with **no** patch — the
  chunk-0x25 workaround documented for app0123 was not needed.
* No container pictures in the data tables that mattered: the only
  container field (`systemDefault.システムロゴ`, token `0D`) was not
  recovered; the roster header in the product screenshot shows no logo.
* The dump contains a **blank scratch table** (`blank`, 1 empty row) and an
  empty globals table (`gSystem`, 0 rows). Both were dropped; the real
  settings live in `systemDefault`.
* One 現場 row (`AECAF8A1-…`) is an empty template record — every content
  field blank. It is excluded from the seed (4 sites, not 5).
* All 入場 foreign keys are verbatim UUIDs (no digit-stripping like
  app0130); verified programmatically before porting.
* Unstored calculations (`c_*`, 年齢) are absent per-record, as the skill
  warns; they are recomputed in `SiteDetail_refresh` / `Roster_refresh` /
  `AgeOf` / `NthKanji` / `EffectiveTrainingDate`.

## UI reconstruction

* The model cannot read images, so the two Claris screenshots were OCR'd
  with a small Swift script over macOS Vision
  (`VNRecognizeTextRequest`, `ja-JP`+`en-US`) — `dev/ocr.swift`. Output is
  `y x w h<TAB>text` per line; sort by the second column to read top-down.
  Tesseract is not installed on this machine.
* ss2 (the roster print layout) shows ~8 worker rows while the first site
  has only 3 入場 records — consistent with the roster listing **every**
  入場 row (each worker once per site). The port lists all entries and
  treats the site as header context only; documented as an assumption in
  `Documentation/Port-mapping.md`.

## 4D runtime traps hit

* **Typed return variables cannot hold Null.** `#DECLARE(...) -> $d : Date`
  with `$d:=$entry.trainingDate` (Null) raised
  `null値をこの変数に割り当てることはできません` **in a GUI run**, which
  surfaced as a modal error dialog that blocked the whole capture chain —
  exactly the desktop-blocking failure to avoid. `tool4d-lsp-stdio
  validate`, `check-syntax`, the form schema and boon all passed. Fix:
  declare the return untyped (`-> $date`) or coerce. Same hazard for typed
  `#DECLARE` parameters fed Null entity attributes (already in
  `4dlang/references/pitfalls.md`).
* `ds.<Dataclass>.first()` does not exist — the LSP warns (550.2). Use
  `ds.<Dataclass>.all().first()`.
* `truncateMode` accepts only `"none"` / `"withEllipsis"` — `"tail"`
  fails the form schema (boon caught it).
* Checkbox `dataSource` does not accept an entity attribute path
  (`Form.site.primaryUseOwn`); bind to `Form.*` vars and copy back on save.
* ORDA `orderBy()` with a relation path (`"worker.nameKana asc"`) was
  avoided — sorted on local attributes only, since relation-path ordering
  is unverified on 21.2.
* `Compile project` caught an undeclared `$yamada` in `test_flow` that
  interpreted runs tolerated — run `compileTest` even when `validate`
  reports 0 diagnostics.
* First four `dialog_screenshot_with_data` captures timed out at 60 s each:
  the EffectiveTrainingDate error dialog blocked them. After the fix all
  seven forms captured cleanly (rc=0). A stuck GUI 4D must be killed **by
  project path** (`pkill -f FMP_ConstructionWorker.4DProject`) — never by
  app name, the desktop is shared with other sessions' 4D instances.
* Japanese OCR of small form screenshots needs upscaling
  (`sips -z`) before Vision reads it reliably.

## Verification status

* `dev/check.sh`: LSP 0 diagnostics, catalog DTD ok, 7/7 forms schema-ok,
  object methods wired, `test_all` SUMMARY pass=11 fail=0.
* `test_flow` SUMMARY pass=6 fail=0 (includes the relation-integrity
  reject probe, which logs the expected `[1120]` error).
* `compileTest` → `compile.json` `success: true`, no errors.
* `dev/capture.sh`: 7/7 form PNGs in `output/caps/` and
  `Documentation/screenshots/`.
