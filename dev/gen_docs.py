#!/usr/bin/env python3
"""Regenerate Documentation/{forms,methods,classes}.md from project sources.

Mirrors the doc style of the FMP_Doctors port: a Japanese forms table with
per-form notes, a methods table split by source folder, and a classes page
for the ORDA data classes. Run after adding/removing forms or methods:

    python3 dev/gen_docs.py
"""
import json
import re
import xml.etree.ElementTree as ET
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
SRC = ROOT / "Project" / "Sources"
DOC = ROOT / "Documentation"

TYPE_NAMES = {"1": "Boolean", "4": "Longint", "8": "Date", "14": "Text"}


def first_comment(path: Path) -> str:
    """First // comment line of a .4dm file, stripped and truncated."""
    for line in path.read_text(encoding="utf-8").splitlines():
        s = line.strip()
        if s.startswith("//"):
            return s[2:].strip()
        if s and not s.startswith("//%"):
            break
    return "—"


def attributes(path: Path) -> str:
    for line in path.read_text(encoding="utf-8").splitlines()[:3]:
        m = re.match(r"//%attributes\s*=\s*(\{.*\})", line.strip())
        if m:
            return m.group(1)
    return "—"


def declaration(path: Path) -> str:
    for line in path.read_text(encoding="utf-8").splitlines():
        m = re.search(r"(#DECLARE\(.*)", line)
        if m:
            decl = m.group(1).strip()
            # keep parameter/return types but drop trailing comments
            decl = decl.split("//")[0].rstrip(" ")
            return decl if len(decl) <= 120 else decl[:117] + "..."
    return "—"


def method_rows(paths):
    rows = []
    for p in sorted(paths):
        rel = p.relative_to(ROOT)
        rows.append(
            f"| `{rel}` | {attributes(p)} | {first_comment(p)} | {declaration(p)} |"
        )
    return "\n".join(rows)


def gen_forms() -> str:
    forms_dir = SRC / "Forms"
    rows, notes = [], []
    for fdir in sorted(p for p in forms_dir.iterdir() if p.is_dir()):
        form = json.loads((fdir / "form.4DForm").read_text(encoding="utf-8"))
        title = form.get("windowTitle", fdir.name)
        pages = form.get("pages", [])
        counts = {}
        max_x = max_y = 0
        for page in pages:
            for o in page.get("objects", {}).values():
                t = o.get("type", "?")
                counts[t] = counts.get(t, 0) + 1
                max_x = max(max_x, o.get("left", 0) + o.get("width", 0))
                max_y = max(max_y, o.get("top", 0) + o.get("height", 0))
        obj_total = sum(counts.values())
        counts_s = ", ".join(f"{k}×{v}" for k, v in sorted(counts.items()))
        summary = first_comment(fdir / "method.4dm")
        shot = fdir.name.lower() + ".png"
        low = fdir.name.lower()
        rows.append(
            f"| `{fdir.name}` | {title} | {summary} | {max_x}×{max_y} | "
            f"right={form.get('rightMargin', 0)} / bottom={form.get('bottomMargin', 0)} | "
            f"{len(pages)} | {counts_s} | ![{title}](screenshots/{low}.png) |"
        )
        # per-form notes
        lines = [
            f"### {fdir.name}",
            "",
            f"- フォーム定義: `Project/Sources/Forms/{fdir.name}/form.4DForm`",
            f"- ウィンドウタイトル: {title}",
            f"- 内容サイズ: {max_x}×{max_y}（fixed/fixed）、余白: right={form.get('rightMargin', 0)} / bottom={form.get('bottomMargin', 0)}",
            f"- ページ数: {len(pages)}、オブジェクト数: {obj_total}",
            f"- フォームメソッド: `Project/Sources/Forms/{fdir.name}/method.4dm` — {summary}",
        ]
        om = fdir / "ObjectMethods"
        if om.is_dir():
            lines.append("- オブジェクトメソッド:")
            for m in sorted(om.glob("*.4dm")):
                lines.append(f"  - `{m.stem}` — {first_comment(m)}")
        notes.append("\n".join(lines))

    table = "\n".join(rows)
    body = "\n\n".join(notes)
    return f"""# フォーム一覧

`Project/Sources/Forms/` にある {len(rows)} つのフォームです。各フォームは `form.4DForm`（JSON）、`method.4dm`（フォームメソッド）、必要に応じて `ObjectMethods/`（オブジェクトメソッド）で構成されます。

| フォーム | タイトル | 概要 | 内容サイズ | 余白 | ページ | オブジェクト | 画面 |
| --- | --- | --- | --- | --- | ---: | --- | --- |
{table}

## フォーム別メモ

{body}
"""


def gen_methods() -> str:
    pm = sorted((SRC / "Methods").glob("*.4dm"))
    db = sorted((SRC / "DatabaseMethods").glob("*.4dm"))
    fm = []
    om = []
    for fdir in sorted((SRC / "Forms").iterdir()):
        if not fdir.is_dir():
            continue
        fm.append(fdir / "method.4dm")
        om_dir = fdir / "ObjectMethods"
        if om_dir.is_dir():
            om.extend(sorted(om_dir.glob("*.4dm")))

    return f"""# メソッド一覧

`.4dm` ソースの一覧です。`//%attributes` の主な属性は `invisible`（エクスプローラ/実行ダイアログから隠す）です。

## プロジェクトメソッド (`Project/Sources/Methods`)

| メソッド | 属性 | 概要 | 宣言 |
| --- | --- | --- | --- |
{method_rows(pm)}

## データベースメソッド (`Project/Sources/DatabaseMethods`)

| メソッド | 属性 | 概要 | 宣言 |
| --- | --- | --- | --- |
{method_rows(db)}

## フォームメソッド (`Project/Sources/Forms/*/method.4dm`)

| メソッド | 属性 | 概要 | 宣言 |
| --- | --- | --- | --- |
{method_rows(fm)}

## オブジェクトメソッド (`Project/Sources/Forms/*/ObjectMethods`)

| メソッド | 属性 | 概要 | 宣言 |
| --- | --- | --- | --- |
{method_rows(om)}
"""


def gen_classes() -> str:
    cat = ET.parse(SRC / "catalog.4DCatalog")
    root = cat.getroot()
    tables = {t.get("name"): t for t in root.iter("table")}
    # relations: source table -> (Nto1 name, dest table), (1toN name, dest table)
    rels = {name: [] for name in tables}
    for rel in root.iter("relation"):
        nto1 = rel.get("name_Nto1")
        otn = rel.get("name_1toN")
        src = dst = None
        for rf in rel.iter("related_field"):
            tr = rf.find("table_ref")
            if tr is None:
                continue
            if rf.get("kind") == "source":
                src = tr.get("name")
            else:
                dst = tr.get("name")
        if src in rels and dst:
            rels[src].append(("N:1", nto1, dst))
            rels[dst].append(("1:N", otn, src))

    sections = []
    for name, table in tables.items():
        comment = ""
        ce = table.find("table_extra/comment")
        if ce is not None and ce.text:
            comment = " ".join(ce.text.split())
        fields = [f.get("name") for f in table.iter("field")]
        lines = [
            f"### `{name}`",
            "",
            f"- パス: `Project/Sources/catalog.4DCatalog`（ORDA データクラス `{name}`、専用クラスファイルなし）",
        ]
        if comment:
            lines.append(f"- 概要: {comment}")
        lines.append("- 属性:")
        lines.append("")
        lines.append("  | 属性 | 型 |")
        lines.append("  | --- | --- |")
        for f in table.iter("field"):
            fname = f.get("name")
            ftype = TYPE_NAMES.get(f.get("type"), f.get("type"))
            lines.append(f"  | `{fname}` | {ftype} |")
        lines.append("")
        if rels.get(name):
            lines.append("- リレーション:")
            for kind, rname, other in rels[name]:
                lines.append(f"  - `{rname}` → `{other}`（{kind}）")
        sections.append("\n".join(lines))

    return f"""# クラス一覧

`Project/Sources/catalog.4DCatalog` のテーブルから自動生成される ORDA データクラスです。FileMaker の計算フィールド（`c_*`、年齢など）はダンプに含まれないため、専用エンティティクラスは置かず、フォーム側の reload/refresh メソッドで再計算しています。

{chr(10).join(sections)}
"""


def main():
    DOC.mkdir(exist_ok=True)
    (DOC / "forms.md").write_text(gen_forms(), encoding="utf-8")
    (DOC / "methods.md").write_text(gen_methods(), encoding="utf-8")
    (DOC / "classes.md").write_text(gen_classes(), encoding="utf-8")
    print("wrote Documentation/{forms,methods,classes}.md")


if __name__ == "__main__":
    main()
