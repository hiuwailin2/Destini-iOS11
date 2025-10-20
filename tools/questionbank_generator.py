#!/usr/bin/env python3
# -*- coding: utf-8 -*-

import argparse
import csv
import dataclasses
import json
import os
import re
import shutil
import sys
from collections import defaultdict, Counter
from datetime import datetime
from typing import List, Dict, Any, Optional, Tuple

# Optional Excel support
try:
    import openpyxl  # type: ignore
    HAS_OPENPYXL = True
except Exception:
    HAS_OPENPYXL = False


@dataclasses.dataclass
class QuestionRow:
    id: str
    locale: str
    chapter: str
    difficulty: str
    year: Optional[int]
    stem: str
    options: List[str]
    correct_index: int
    explanation: Optional[str]
    explanation_is_path: bool = False
    raw: Dict[str, Any] = dataclasses.field(default_factory=dict)

    def normalized_stem(self) -> str:
        s = self.stem.lower()
        s = re.sub(r"\s+", " ", s)
        s = re.sub(r"[^a-z0-9\u4e00-\u9fff ]+", "", s)
        return s.strip()


def read_csv(path: str, default_locale: str, zero_based: bool) -> List[QuestionRow]:
    rows: List[QuestionRow] = []
    with open(path, newline='', encoding='utf-8') as f:
        reader = csv.DictReader(f)
        header = reader.fieldnames or []
        opt_cols = [h for h in header if re.match(r"^(option(_)?[a-zA-Z0-9]+|option_\d+)$", h)]
        # Also support option_1..option_n
        opt_cols_sorted = sorted(opt_cols, key=lambda x: (
            int(re.sub(r"[^0-9]", "", x) or 0) if re.search(r"\d", x) else 10**6,
            x
        ))
        required = [
            ('id', False), ('chapter', True), ('difficulty', True), ('stem', True), ('correct_index', True)
        ]
        missing = [k for k, _ in required if k not in header]
        if missing:
            raise ValueError(f"CSV missing required columns: {missing}. Found: {header}")
        for r in reader:
            try:
                idv = (r.get('id') or '').strip() or f"row_{len(rows)+1}"
                locale = (r.get('locale') or default_locale).strip()
                chap = (r.get('chapter') or '').strip()
                diff = (r.get('difficulty') or '').strip()
                year_str = (r.get('year') or r.get('年份') or '').strip()
                year = int(year_str) if year_str else None
                stem = (r.get('stem') or r.get('題幹') or '').strip()
                # Gather options
                options: List[str] = []
                if not opt_cols_sorted:
                    # Try OptionA..D
                    for k in ['optionA','optionB','optionC','optionD','optionE','optionF']:
                        if k in r and str(r[k]).strip():
                            options.append(str(r[k]).strip())
                else:
                    for k in opt_cols_sorted:
                        v = str(r.get(k) or '').strip()
                        if v:
                            options.append(v)
                if not options:
                    raise ValueError('No options provided')
                ci_str = (r.get('correct_index') or r.get('正確索引') or '').strip()
                if not ci_str:
                    raise ValueError('correct_index missing')
                ci = int(ci_str)
                if not zero_based:
                    ci -= 1
                exp = (r.get('explanation') or r.get('解析') or '').strip() or None
                exp_is_path = False
                if exp and exp.lower().endswith('.md') and os.path.exists(exp):
                    exp_is_path = True
                rows.append(QuestionRow(
                    id=idv, locale=locale, chapter=chap, difficulty=diff, year=year,
                    stem=stem, options=options, correct_index=ci, explanation=exp,
                    explanation_is_path=exp_is_path, raw=r
                ))
            except Exception as e:
                raise ValueError(f"Error parsing row {len(rows)+1}: {e}\nRow: {r}")
    return rows


def read_xlsx(path: str, default_locale: str, zero_based: bool) -> List[QuestionRow]:
    if not HAS_OPENPYXL:
        raise RuntimeError('Excel (.xlsx) support requires openpyxl. Install: pip install openpyxl')
    wb = openpyxl.load_workbook(path)
    ws = wb.active
    header = [str(c.value or '').strip() for c in next(ws.iter_rows(min_row=1, max_row=1))]
    # Map header to index
    idx = {h: i for i, h in enumerate(header)}
    def get(row, key, *alts):
        for k in (key,) + alts:
            if k in idx:
                v = row[idx[k]].value
                return '' if v is None else str(v)
        return ''
    opt_cols = [h for h in header if re.match(r"^(option(_)?[a-zA-Z0-9]+|option_\d+)$", h)]
    opt_cols_sorted = sorted(opt_cols, key=lambda x: (
        int(re.sub(r"[^0-9]", "", x) or 0) if re.search(r"\d", x) else 10**6,
        x
    ))
    rows: List[QuestionRow] = []
    for i, row in enumerate(ws.iter_rows(min_row=2), start=2):
        try:
            idv = (get(row, 'id') or '').strip() or f"row_{i-1}"
            locale = (get(row, 'locale') or default_locale).strip()
            chap = (get(row, 'chapter') or '').strip()
            diff = (get(row, 'difficulty') or '').strip()
            year_str = (get(row, 'year', '年份') or '').strip()
            year = int(float(year_str)) if year_str else None
            stem = (get(row, 'stem', '題幹') or '').strip()
            options: List[str] = []
            if not opt_cols_sorted:
                for k in ['optionA','optionB','optionC','optionD','optionE','optionF']:
                    v = get(row, k)
                    if v.strip():
                        options.append(v.strip())
            else:
                for k in opt_cols_sorted:
                    v = get(row, k)
                    if v.strip():
                        options.append(v.strip())
            if not options:
                raise ValueError('No options provided')
            ci_str = (get(row, 'correct_index', '正確索引') or '').strip()
            if not ci_str:
                raise ValueError('correct_index missing')
            ci = int(float(ci_str))
            if not zero_based:
                ci -= 1
            exp = (get(row, 'explanation', '解析') or '').strip() or None
            exp_is_path = False
            if exp and exp.lower().endswith('.md') and os.path.exists(exp):
                exp_is_path = True
            rows.append(QuestionRow(
                id=idv, locale=locale, chapter=chap, difficulty=diff, year=year,
                stem=stem, options=options, correct_index=ci, explanation=exp,
                explanation_is_path=exp_is_path, raw={h: (row[idx[h]].value if h in idx else None) for h in header}
            ))
        except Exception as e:
            raise ValueError(f"Error parsing row {i-1}: {e}")
    return rows


def find_images_in_markdown(md: str) -> List[str]:
    paths = re.findall(r"!\[[^\]]*\]\(([^)]+)\)", md)
    return [p.strip() for p in paths]


def balance_dollar_signs(md: str) -> bool:
    # Simple LaTeX delimiter check: even number of $ and $$ blocks balanced
    singles = md.count('$') - 2 * md.count('$$')
    return singles % 2 == 0


def swift_identifier(name: str) -> str:
    if not name:
        return 'unnamed'
    # Keep Unicode letters/digits/underscore; replace other chars (spaces/punct) with underscores
    s = re.sub(r"[^\w]+", "_", name.strip(), flags=re.UNICODE)
    s = s.strip('_')
    if not s:
        s = 'unnamed'
    # If starts with a digit, prefix underscore
    if s[0].isdigit():
        s = '_' + s
    return s


def swift_case_name(name: str) -> str:
    s = swift_identifier(name)
    # lowerCamelCase
    parts = [p for p in s.split('_') if p]
    if not parts:
        return 'case_'
    head = parts[0].lower()
    tail = [p.capitalize() for p in parts[1:]]
    return head + ''.join(tail)


def swift_string_literal(s: str) -> str:
    # Escape for a standard Swift string literal
    return (
        s.replace('\\', r'\\')
         .replace('"', r'\"')
         .replace('\n', r'\n')
         .replace('\r', r'')
    )


def aggregate_enums(rows: List[QuestionRow]) -> Tuple[List[str], List[str]]:
    chapters = []
    difficulties = []
    for r in rows:
        chapters.append(r.chapter)
        difficulties.append(r.difficulty)
    # Preserve original order
    def uniq(seq):
        seen = set()
        out = []
        for x in seq:
            if x not in seen:
                out.append(x)
                seen.add(x)
        return out
    return uniq(chapters), uniq(difficulties)


def ensure_dir(p: str) -> None:
    os.makedirs(p, exist_ok=True)


def copy_assets(used_assets: List[str], assets_root: Optional[str], dest_resources_dir: str, report_missing: List[str]) -> List[str]:
    copied = []
    ensure_dir(dest_resources_dir)
    for rel in used_assets:
        src = rel
        if assets_root and not os.path.isabs(rel):
            src = os.path.join(assets_root, rel)
        if os.path.exists(src):
            # Preserve relative path under Resources
            rel_norm = os.path.normpath(rel).lstrip('./')
            dest = os.path.join(dest_resources_dir, rel_norm)
            ensure_dir(os.path.dirname(dest))
            shutil.copy2(src, dest)
            copied.append(rel_norm)
        else:
            report_missing.append(rel)
    return copied


def gen_package_swift(module_name: str) -> str:
    return f"""// swift-tools-version:5.7
import PackageDescription

let package = Package(
    name: "{module_name}",
    platforms: [
        .iOS(.v13), .macOS(.v12)
    ],
    products: [
        .library(name: "{module_name}", targets: ["{module_name}"])
    ],
    targets: [
        .target(name: "{module_name}", resources: [
            .process("Resources")
        ])
    ]
)
"""


def gen_model_swift(module_name: str) -> str:
    return """
import Foundation

public enum Chapter: String, CaseIterable, Sendable {
    // cases will be generated in Chapter.swift
}

public enum Difficulty: String, CaseIterable, Sendable {
    // cases will be generated in Difficulty.swift
}

public struct Question: Sendable {
    public let id: String
    public let locale: String
    public let chapter: Chapter
    public let difficulty: Difficulty
    public let year: Int?
    public let stem: String
    public let options: [String]
    public let correctIndex: Int
    public let explanation: String?
    public let assets: [String]

    public init(id: String, locale: String, chapter: Chapter, difficulty: Difficulty, year: Int?, stem: String, options: [String], correctIndex: Int, explanation: String?, assets: [String]) {
        self.id = id
        self.locale = locale
        self.chapter = chapter
        self.difficulty = difficulty
        self.year = year
        self.stem = stem
        self.options = options
        self.correctIndex = correctIndex
        self.explanation = explanation
        self.assets = assets
    }
}
"""


def gen_enums_swift(enum_name: str, cases: List[str]) -> str:
    # Generate enum with raw values and type-safe cases
    lines = ["import Foundation", ""]
    lines.append(f"public enum {enum_name}: String, CaseIterable, Sendable {{")
    used = set()
    for c in cases:
        case_name = swift_case_name(c)
        original = c
        # Deduplicate case names
        suffix = 1
        base = case_name
        while case_name in used:
            suffix += 1
            case_name = f"{base}_{suffix}"
        used.add(case_name)
        # Escape quotes in raw value
        raw_val = original.replace('"', '\\"')
        lines.append(f"    case {case_name} = \"{raw_val}\"")
    lines.append("}")
    return "\n".join(lines) + "\n"


def chunk_list(lst: List[Any], chunk_size: int) -> List[List[Any]]:
    return [lst[i:i+chunk_size] for i in range(0, len(lst), chunk_size)]


def gen_chapter_questions_swift(module_name: str, chapter: str, chunk_index: int, questions: List[QuestionRow], enum_case_map: Dict[str, str], diff_case_map: Dict[str, str], lazy: bool) -> str:
    enum_token = swift_identifier(chapter) + f"_Q{chunk_index}"
    lines: List[str] = ["import Foundation", ""]
    lines.append(f"enum {enum_token} {{")
    if lazy:
        lines.append("    static let questions: [Question] = build()")
        lines.append("    private static func build() -> [Question] {")
        lines.append("        return [")
    else:
        lines.append("    static let questions: [Question] = [")
    for q in questions:
        # Prepare strings
        stem = swift_string_literal(q.stem)
        options_swift = ", ".join(f"\"{swift_string_literal(opt)}\"" for opt in q.options)
        # Explanation: if path, inline file content
        expl_text: Optional[str] = None
        if q.explanation:
            if q.explanation_is_path and os.path.exists(q.explanation):
                try:
                    with open(q.explanation, 'r', encoding='utf-8') as ef:
                        expl_text = ef.read()
                except Exception:
                    expl_text = q.explanation
            else:
                expl_text = q.explanation
        expl = swift_string_literal(expl_text or '') if expl_text is not None else None
        year_val = "nil" if q.year is None else str(q.year)
        expl_val = f"\"{expl}\"" if expl is not None else "nil"
        chapter_case = enum_case_map[q.chapter]
        diff_case = diff_case_map[q.difficulty]
        # Assets: find images referenced in stem and explanation text
        assets_list: List[str] = []
        for md in [q.stem, (expl_text or '')]:
            if md:
                for img in find_images_in_markdown(md):
                    if img not in assets_list:
                        assets_list.append(img)
        assets_swift = ", ".join(f"\"{a}\"" for a in assets_list)
        lines.append(
            f"            Question(\n"
            f"                id: \"{q.id}\",\n"
            f"                locale: \"{q.locale}\",\n"
            f"                chapter: .{chapter_case},\n"
            f"                difficulty: .{diff_case},\n"
            f"                year: {year_val},\n"
            f"                stem: \"{stem}\",\n"
            f"                options: [{options_swift}],\n"
            f"                correctIndex: {q.correct_index},\n"
            f"                explanation: {expl_val},\n"
            f"                assets: [{assets_swift}]\n"
            f"            ),"
        )
    if lazy:
        lines.append("        ]")
        lines.append("    }")
    else:
        lines.append("    ]")
    lines.append("}")
    return "\n".join(lines) + "\n"


def gen_chapter_switch_swift(chapters: List[str], chunk_counts: Dict[str, int]) -> str:
    lines = ["import Foundation", ""]
    lines.append("public extension Chapter {")
    lines.append("    var questions: [Question] {")
    lines.append("        switch self {")
    for chap in chapters:
        case_name = swift_case_name(chap)
        enum_tok_base = swift_identifier(chap)
        count = chunk_counts.get(chap, 0)
        if count == 0:
            lines.append(f"        case .{case_name}: return []")
        else:
            parts = [f"{enum_tok_base}_Q{i}.questions" for i in range(count)]
            joined = " + ".join(parts)
            lines.append(f"        case .{case_name}: return {joined}")
    lines.append("        }")
    lines.append("    }")
    lines.append("}")

    lines.append("")
    lines.append("public enum QuestionBankAPI {")
    lines.append("    public static func questions(for chapter: Chapter) -> [Question] { chapter.questions }")
    lines.append("    public static func all() -> [Question] { Chapter.allCases.flatMap { $0.questions } }")
    lines.append("}")

    return "\n".join(lines) + "\n"


def build_reports(rows: List[QuestionRow], assets_root: Optional[str]) -> Tuple[Dict[str, Any], str, str, List[str], List[str]]:
    errors: List[str] = []
    warnings: List[str] = []
    duplicates: List[Tuple[str, List[str]]] = []
    missing_images: List[str] = []
    used_assets: List[str] = []

    # Duplicate stems
    stems_map: Dict[str, List[QuestionRow]] = defaultdict(list)
    for r in rows:
        stems_map[r.normalized_stem()].append(r)

    for norm, lst in stems_map.items():
        if len(lst) > 1:
            duplicates.append((norm, [x.id for x in lst]))
            warnings.append(f"Duplicate stem across {len(lst)} rows: ids={','.join(x.id for x in lst)}")

    # Answer range and latex check, images
    for r in rows:
        if r.correct_index < 0 or r.correct_index >= len(r.options):
            errors.append(f"Row id={r.id}: correct_index {r.correct_index} out of range [0, {len(r.options)-1}]")
        md_sources = [r.stem]
        if r.explanation_is_path and r.explanation:
            try:
                with open(r.explanation, 'r', encoding='utf-8') as f:
                    md_sources.append(f.read())
            except Exception as e:
                errors.append(f"Row id={r.id}: cannot read explanation file {r.explanation}: {e}")
        elif r.explanation:
            md_sources.append(r.explanation)
        for md in md_sources:
            imgs = find_images_in_markdown(md)
            for img in imgs:
                used_assets.append(img)
                # resolve path
                src = img
                if assets_root and not os.path.isabs(img):
                    src = os.path.join(assets_root, img)
                if not os.path.exists(src):
                    missing_images.append(img)
            if not balance_dollar_signs(md):
                warnings.append(f"Row id={r.id}: LaTeX dollar signs might be unbalanced")

    # Stats
    by_chapter = Counter(r.chapter for r in rows)
    by_difficulty = Counter(r.difficulty for r in rows)
    by_year = Counter(r.year for r in rows if r.year is not None)

    summary = {
        'total_questions': len(rows),
        'by_chapter': by_chapter,
        'by_difficulty': by_difficulty,
        'by_year': by_year,
        'duplicates': duplicates,
        'missing_images': missing_images,
        'errors': errors,
        'warnings': warnings,
    }

    # HTML report
    html = [
        '<html><head><meta charset="utf-8"><title>QuestionBank Report</title>',
        '<style>body{font-family: -apple-system, BlinkMacSystemFont, Segoe UI, Roboto, Helvetica, Arial} table{border-collapse: collapse} td,th{border:1px solid #ccc;padding:4px 8px}</style>',
        '</head><body>',
        f'<h1>QuestionBank Report</h1><p>Generated at {datetime.utcnow().isoformat()}Z</p>',
        f'<h2>Totals</h2><p>Total questions: {len(rows)}</p>',
        '<h3>By Chapter</h3><table><tr><th>Chapter</th><th>Count</th></tr>',
    ]
    for k, v in by_chapter.items():
        html.append(f'<tr><td>{k}</td><td>{v}</td></tr>')
    html.append('</table>')
    html.append('<h3>By Difficulty</h3><table><tr><th>Difficulty</th><th>Count</th></tr>')
    for k, v in by_difficulty.items():
        html.append(f'<tr><td>{k}</td><td>{v}</td></tr>')
    html.append('</table>')
    if duplicates:
        html.append('<h3>Duplicates</h3><ul>')
        for norm, ids in duplicates:
            html.append(f'<li>IDs: {", ".join(ids)}</li>')
        html.append('</ul>')
    if missing_images:
        html.append('<h3>Missing Images</h3><ul>')
        for p in missing_images:
            html.append(f'<li>{p}</li>')
        html.append('</ul>')
    if warnings:
        html.append('<h3>Warnings</h3><ul>')
        for w in warnings:
            html.append(f'<li>{w}</li>')
        html.append('</ul>')
    if errors:
        html.append('<h3>Errors</h3><ul>')
        for e in errors:
            html.append(f'<li>{e}</li>')
        html.append('</ul>')
    html.append('</body></html>')

    # CSV report (errors and warnings)
    csv_lines = ['type,id,message']
    for w in warnings:
        csv_lines.append(f'warning,,"{w}"')
    for e in errors:
        csv_lines.append(f'error,,"{e}"')
    csv_report = "\n".join(csv_lines)

    return summary, "\n".join(html), csv_report, missing_images, used_assets


def write_file(path: str, content: str) -> None:
    ensure_dir(os.path.dirname(path))
    with open(path, 'w', encoding='utf-8') as f:
        f.write(content)


def generate_swift_module(root_out: str, module_name: str, rows: List[QuestionRow], assets_root: Optional[str], chunk_min: int, chunk_max: int, lazy: bool, copy_assets_flag: bool) -> None:
    # Choose chunk size near middle of [min,max]
    chunk_size = max(chunk_min, min(chunk_max, (chunk_min + chunk_max)//2))

    pkg_dir = os.path.join(root_out)
    src_dir = os.path.join(pkg_dir, 'Sources', module_name)
    gen_dir = os.path.join(src_dir, 'Generated')
    res_dir = os.path.join(src_dir, 'Resources')

    ensure_dir(pkg_dir)
    ensure_dir(src_dir)
    ensure_dir(gen_dir)

    # Package.swift and model
    write_file(os.path.join(pkg_dir, 'Package.swift'), gen_package_swift(module_name))
    write_file(os.path.join(src_dir, 'Model.swift'), gen_model_swift(module_name))

    # Enumerations
    chapters, difficulties = aggregate_enums(rows)
    # Build mapping from original string to case name
    chap_case_map = {}
    seen_cases = set()
    for c in chapters:
        case_name = swift_case_name(c)
        base = case_name
        i = 1
        while case_name in seen_cases:
            i += 1
            case_name = f"{base}_{i}"
        seen_cases.add(case_name)
        chap_case_map[c] = case_name
    diff_case_map = {}
    seen_cases2 = set()
    for d in difficulties:
        case_name = swift_case_name(d)
        base = case_name
        i = 1
        while case_name in seen_cases2:
            i += 1
            case_name = f"{base}_{i}"
        seen_cases2.add(case_name)
        diff_case_map[d] = case_name

    write_file(os.path.join(src_dir, 'Chapter.swift'), gen_enums_swift('Chapter', chapters))
    write_file(os.path.join(src_dir, 'Difficulty.swift'), gen_enums_swift('Difficulty', difficulties))

    # Generate per-chapter slices
    by_chapter: Dict[str, List[QuestionRow]] = defaultdict(list)
    for r in rows:
        by_chapter[r.chapter].append(r)

    chunk_counts: Dict[str, int] = {}

    for chap, items in by_chapter.items():
        chunks = chunk_list(items, chunk_size)
        chunk_counts[chap] = len(chunks)
        chap_dir = os.path.join(gen_dir, swift_identifier(chap))
        ensure_dir(chap_dir)
        for idx, chunk in enumerate(chunks):
            content = gen_chapter_questions_swift(module_name, chap, idx, chunk, chap_case_map, diff_case_map, lazy)
            filename = os.path.join(chap_dir, f"{swift_identifier(chap)}_Q{idx}.swift")
            write_file(filename, content)

    # Chapter switch extension
    write_file(os.path.join(src_dir, 'Chapter+Questions.swift'), gen_chapter_switch_swift(chapters, chunk_counts))

    # Assets manifest
    # Note: assets are collected earlier in reports. We'll copy later in main.
    ensure_dir(res_dir)
    write_file(os.path.join(res_dir, 'AssetsManifest.json'), json.dumps({'images': []}, ensure_ascii=False, indent=2))


def main(argv: Optional[List[str]] = None) -> int:
    p = argparse.ArgumentParser(description='CSV/Excel/Markdown → Swift 題庫模組代碼產生器')
    p.add_argument('--input', '-i', required=True, nargs='+', help='Input CSV/XLSX files')
    p.add_argument('--assets', '-a', default=None, help='Assets root directory (images referenced in markdown)')
    p.add_argument('--output', '-o', required=True, help='Output directory root. For multi-locale, per-locale subdirs will be created.')
    p.add_argument('--package-name', default='QuestionBank', help='Base SwiftPM package name')
    p.add_argument('--locale', default='zh-Hant', help='Default locale if not provided per-row')
    p.add_argument('--chunk-min', type=int, default=100, help='Minimum questions per generated file')
    p.add_argument('--chunk-max', type=int, default=150, help='Maximum questions per generated file')
    p.add_argument('--zero-based', action='store_true', help='Treat correct_index as 0-based (default: 1-based)')
    p.add_argument('--lazy', action='store_true', help='Generate with deferred initialization strategy')
    p.add_argument('--copy-assets', action='store_true', help='Copy used assets into the SwiftPM package Resources directory')
    p.add_argument('--report', default=None, help='Directory to write HTML/CSV reports')

    args = p.parse_args(argv)

    # Read inputs
    all_rows: List[QuestionRow] = []
    for path in args.input:
        if not os.path.exists(path):
            print(f"Input not found: {path}", file=sys.stderr)
            return 2
        if path.lower().endswith('.csv'):
            all_rows.extend(read_csv(path, args.locale, args.zero_based))
        elif path.lower().endswith('.xlsx') or path.lower().endswith('.xlsm'):
            all_rows.extend(read_xlsx(path, args.locale, args.zero_based))
        else:
            print(f"Unsupported input format: {path}", file=sys.stderr)
            return 2

    if not all_rows:
        print('No rows loaded', file=sys.stderr)
        return 2

    # Build reports and collect assets
    summary, html_report, csv_report, missing_images, used_assets = build_reports(all_rows, args.assets)

    # Group by locale
    by_locale: Dict[str, List[QuestionRow]] = defaultdict(list)
    for r in all_rows:
        by_locale[r.locale].append(r)

    for locale, rows in by_locale.items():
        module_name = f"{args.package_name}_{locale}"
        out_dir = os.path.join(args.output, module_name)
        generate_swift_module(out_dir, module_name, rows, args.assets, args.chunk_min, args.chunk_max, args.lazy, args.copy_assets)
        # Copy assets and write manifest
        assets_manifest_path = os.path.join(out_dir, 'Sources', module_name, 'Resources', 'AssetsManifest.json')
        copied: List[str] = []
        if args.copy_assets:
            copied = copy_assets(list(dict.fromkeys(used_assets)), args.assets, os.path.dirname(assets_manifest_path), [])
        write_file(assets_manifest_path, json.dumps({'images': list(dict.fromkeys(used_assets if not args.copy_assets else copied))}, ensure_ascii=False, indent=2))

    # Write reports
    report_dir = args.report or os.path.join(args.output, 'reports')
    ensure_dir(report_dir)
    write_file(os.path.join(report_dir, 'summary.json'), json.dumps(summary, ensure_ascii=False, indent=2))
    write_file(os.path.join(report_dir, 'report.html'), html_report)
    write_file(os.path.join(report_dir, 'report.csv'), csv_report)

    # Asset existence report
    if missing_images:
        print(f"Missing {len(missing_images)} assets. See report.", file=sys.stderr)

    print(f"Generated modules for locales: {', '.join(sorted(by_locale.keys()))}")
    return 0


if __name__ == '__main__':
    raise SystemExit(main())
