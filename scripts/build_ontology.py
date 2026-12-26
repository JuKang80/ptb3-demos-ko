#!/usr/bin/env python3
"""Deterministic PTB-3 Ontology extraction & build pipeline for ptb3-demos-ko.

Stdlib-only Python 3 script that:
1. Parses all docs/**/*.md files (extracting id, title, category/subdir, 1-line
   Korean summary, official https://psychtoolbox.org URL, doc_path, and
   `관련 함수` / `같이 보기` / `See also` -> `see_also` edges).
2. Parses all PsychDemos/**/*.m files (160 files) to extract real
   `Screen('Subcommand', ...)`, `PsychPortAudio('Subcommand', ...)`, and core
   PsychBasic/PsychImaging/IOPort calls per demo, computing `co_occurs_in_demos`
   edges above a configurable count threshold.
3. Merges hand-curated Goal, Concept, Pitfall nodes and beginner semantic edges
   from `ontology/curated_layers.json`, marking `tier: "core"` vs `tier: "archive"`.
4. Emits deterministic, validated JSON artifacts:
   - `ontology/ontology.json` (full 4-node graph across all docs + curated layers)
   - `ontology/ontology-core.json` (compact subset: Goals + Concepts + Pitfalls +
     curated core functions + edges among them)

Usage:
    python3 scripts/build_ontology.py
    python3 scripts/build_ontology.py --check
"""

from __future__ import annotations

import argparse
import collections
import json
import pathlib
import re
import sys
from typing import Any

REPO_ROOT = pathlib.Path(__file__).resolve().parent.parent
DOCS_DIR = REPO_ROOT / "docs"
DEMOS_DIR = REPO_ROOT / "PsychDemos"
ONTOLOGY_DIR = REPO_ROOT / "ontology"
CURATED_PATH = ONTOLOGY_DIR / "curated_layers.json"
FULL_OUTPUT_PATH = ONTOLOGY_DIR / "ontology.json"
CORE_OUTPUT_PATH = ONTOLOGY_DIR / "ontology-core.json"

DEFAULT_COOCCURRENCE_MIN_COUNT = 5
MAX_SAMPLE_DEMOS = 5

# Regexes for docs parsing
OFFICIAL_URL_RE = re.compile(r"https://psychtoolbox\.org[^\s)\],>\"']+")
SEE_ALSO_H2_RE = re.compile(
    r"^##\s+(?:관련\s*함수(?:\s*및\s*데모)?|같이\s*보기|See\s*also)\b",
    re.IGNORECASE,
)
INLINE_SEE_ALSO_RE = re.compile(
    r"(?:같이\s*보기|관련\s*함수|·\s*관련|See\s*also)\s*(?::|는|로)\s*(.+?)(?:</sub>)?$",
    re.IGNORECASE,
)
SKIP_SEE_ALSO_LINE_RE = re.compile(
    r"(\[역주\]|미확인|별도\s*`?See\s*also`?\s*섹션\s*(?:없음|은\s*기재))",
    re.IGNORECASE,
)
SCREEN_REF_RE = re.compile(
    r"Screen\s*(?:\(\s*['\"]([A-Za-z0-9_]+)['\"]\s*\)|\s+([A-Za-z0-9_]+)\??)",
    re.IGNORECASE,
)
PPA_REF_RE = re.compile(
    r"PsychPortAudio\s*(?:\(\s*['\"]([A-Za-z0-9_]+)['\"]\s*\)|-([A-Za-z0-9_]+))",
    re.IGNORECASE,
)
IDENT_TOKEN_RE = re.compile(r"\b([A-Za-z][A-Za-z0-9_-]{1,63})\b")
SUMMARY_H2_RE = re.compile(r"^##\s+(?:한\s*줄\s*요약|개요|하는\s*일|기본\s*동작)\b")

# Regexes for MATLAB PsychDemos parsing
MATLAB_SCREEN_CALL_RE = re.compile(
    r"\bScreen\s*\(\s*['\"]([A-Za-z0-9_]+)['\"]",
    re.IGNORECASE,
)
MATLAB_PPA_CALL_RE = re.compile(
    r"\bPsychPortAudio\s*\(\s*['\"]([A-Za-z0-9_]+)['\"]",
    re.IGNORECASE,
)
MATLAB_FUNC_DEF_RE = re.compile(r"^\s*function\b")


def doc_path_to_node_id(rel_doc_path: pathlib.PurePosixPath) -> tuple[str, str, str, str]:
    """Derive deterministic (node_id, category, subdir, doc_kind) from docs-relative path."""
    parts = rel_doc_path.parts
    stem = rel_doc_path.stem
    if len(parts) == 1:
        category = "General"
        subdir = ""
    else:
        category = parts[0]
        subdir = "/".join(parts[:-1])

    if category == "Screen":
        node_id = f"fn:Screen:{stem}"
        doc_kind = "api"
    elif category == "PsychSound" and stem.startswith("PsychPortAudio-"):
        subcmd = stem.split("-", 1)[1]
        node_id = f"fn:PsychPortAudio:{subcmd}"
        doc_kind = "api"
    elif category == "PsychDemos":
        node_id = f"fn:{stem}"
        doc_kind = "demo"
    elif category == "PsychTests":
        node_id = f"fn:{stem}"
        doc_kind = "test"
    elif category == "General" and stem in {"Overview", "SyncTrouble"}:
        node_id = f"fn:{stem}"
        doc_kind = "guide"
    else:
        node_id = f"fn:{stem}"
        doc_kind = "api"

    return node_id, category, subdir, doc_kind


def clean_markdown_inline(text: str) -> str:
    """Strip light markdown formatting for clean 1-line summaries."""
    cleaned = re.sub(r"\[([^\]]+)\]\([^)]+\)", r"\1", text)
    cleaned = cleaned.replace("**", "").replace("__", "")
    cleaned = re.sub(r"`([^`]+)`", r"\1", cleaned)
    cleaned = re.sub(r"\s+", " ", cleaned).strip()
    return cleaned


def first_sentence(text: str, max_len: int = 180) -> str:
    """Return a clean single-line Korean summary (first sentence, bounded length)."""
    text = clean_markdown_inline(text)
    if not text:
        return ""
    # Split on Korean/ASCII sentence end followed by whitespace, avoiding decimal numbers/abbrevs
    match = re.search(r"(?:다\.|요\.|함\.|음\.|니다\.|\.)\s+", text)
    if match and match.end() <= max_len:
        return text[: match.end()].strip()
    if len(text) <= max_len:
        return text
    cut = text[: max_len - 1].rstrip()
    return cut + "…"


def extract_title_and_h1_desc(
    lines: list[str], fallback_name: str, node_id: str
) -> tuple[str, str]:
    """Extract canonical title and optional subtitle after em-dash in H1."""
    title = fallback_name
    subtitle = ""
    for line in lines[:5]:
        if line.startswith("# "):
            raw = line[2:].strip()
            if " — " in raw:
                left, right = raw.split(" — ", 1)
                title, subtitle = left.strip(), right.strip()
            else:
                title = raw
            break

    # Normalize PsychPortAudio subcommand titles like "PsychPortAudio 시작하기" -> "PsychPortAudio('Open')"
    if node_id.startswith("fn:PsychPortAudio:") and "PsychPortAudio('" not in title:
        subcmd = node_id.split(":", 2)[2]
        title = f"PsychPortAudio('{subcmd}')"

    return title, subtitle


def extract_summary(lines: list[str], h1_subtitle: str) -> str:
    """Extract a 1-line Korean summary from a docs markdown file."""
    # Pass 1: explicit summary H2 section (## 한 줄 요약 / ## 개요 / ## 하는 일 / ## 기본 동작)
    for idx, line in enumerate(lines):
        if SUMMARY_H2_RE.match(line.strip()):
            para = _first_paragraph_after(lines, idx + 1, stop_at_heading=True)
            if para:
                return first_sentence(para)

    # Pass 2: intro prose paragraph BEFORE the first H2 section
    body_start = 0
    for idx, line in enumerate(lines):
        s = line.strip()
        if idx == 0 and s.startswith("# "):
            body_start = 1
            continue
        if idx < 10 and (
            not s
            or s.startswith(">")
            or s.startswith("- 원문")
            or s.startswith("- **원문")
            or s.startswith("- 확인")
            or s.startswith("- **확인")
            or s.startswith("- 번역")
            or s.startswith("- **번역")
        ):
            body_start = idx + 1
            continue
        break

    intro_para = _first_paragraph_after(lines, body_start, stop_at_heading=True)
    if intro_para:
        return first_sentence(intro_para)

    # Pass 3: H1 subtitle (e.g., "# KbCheck — 지금 눌린 키 상태 확인하기")
    if h1_subtitle:
        return first_sentence(h1_subtitle)

    # Pass 4: fallback to first paragraph anywhere after metadata
    fallback_para = _first_paragraph_after(lines, body_start, stop_at_heading=False)
    return first_sentence(fallback_para)


def _first_paragraph_after(
    lines: list[str], start_idx: int, *, stop_at_heading: bool = False
) -> str:
    """Collect the first prose paragraph starting at or after start_idx."""
    in_code = False
    collected: list[str] = []
    for raw in lines[start_idx:]:
        s = raw.strip()
        if s.startswith("```"):
            in_code = not in_code
            if collected:
                break
            continue
        if in_code:
            continue
        if not s:
            if collected:
                break
            continue
        if s.startswith("#"):
            if collected or stop_at_heading:
                break
            continue
        if s.startswith("|") or s.startswith("---") or s.startswith(">"):
            if collected:
                break
            continue
        if s.startswith("- ") or s.startswith("* "):
            if collected:
                break
            if s.startswith("- [역주]") or s.startswith("- **[역주]"):
                continue
            collected.append(s[2:].strip())
            break
        if s.startswith("[역주]"):
            continue
        collected.append(s)
    return " ".join(collected).strip()


def extract_see_also_raw(lines: list[str]) -> list[str]:
    """Extract raw text lines containing see-also references from a doc."""
    chunks: list[str] = []
    in_section = False
    in_code = False

    for raw in lines:
        s = raw.strip()
        if s.startswith("```"):
            in_code = not in_code
            continue
        if in_code:
            continue

        if s.startswith("## "):
            in_section = bool(SEE_ALSO_H2_RE.match(s))
            continue

        if in_section:
            if not s or SKIP_SEE_ALSO_LINE_RE.search(s):
                continue
            chunks.append(s)
            continue

        # Also catch inline "같이 보기: ..." / "See also: ..." lines outside a dedicated H2
        if not SKIP_SEE_ALSO_LINE_RE.search(s):
            m = INLINE_SEE_ALSO_RE.search(s)
            if m:
                chunks.append(m.group(1))

    return chunks


def parse_all_docs(
    docs_dir: pathlib.Path,
) -> tuple[list[dict[str, Any]], dict[str, list[str]], dict[str, str], dict[str, str], dict[str, str]]:
    """Parse every docs/**/*.md into function nodes plus raw see-also chunks and lookup maps."""
    nodes: list[dict[str, Any]] = []
    raw_see_also: dict[str, list[str]] = {}
    stem_to_id: dict[str, str] = {}
    screen_lower_to_id: dict[str, str] = {}
    ppa_lower_to_id: dict[str, str] = {}
    seen_ids: set[str] = set()

    for md_path in sorted(docs_dir.rglob("*.md")):
        rel_from_docs = pathlib.PurePosixPath(md_path.relative_to(docs_dir).as_posix())
        repo_rel = f"docs/{rel_from_docs.as_posix()}"
        node_id, category, subdir, doc_kind = doc_path_to_node_id(rel_from_docs)

        if node_id in seen_ids:
            raise ValueError(f"Duplicate node ID generated: {node_id} ({repo_rel})")
        seen_ids.add(node_id)

        text = md_path.read_text(encoding="utf-8")
        lines = text.splitlines()
        title, h1_subtitle = extract_title_and_h1_desc(lines, md_path.stem, node_id)
        summary = extract_summary(lines, h1_subtitle)
        url_match = OFFICIAL_URL_RE.search(text)
        official_url = url_match.group(0).rstrip(".,;:") if url_match else ""

        node: dict[str, Any] = {
            "id": node_id,
            "type": "function",
            "tier": "archive",
            "title": title,
            "category": category,
            "subdir": subdir,
            "doc_kind": doc_kind,
            "summary": summary,
            "doc_path": repo_rel,
            "official_url": official_url,
            "demo_count": 0,
        }
        nodes.append(node)
        raw_see_also[node_id] = extract_see_also_raw(lines)

        stem_lower = md_path.stem.lower()
        stem_to_id[stem_lower] = node_id
        if category == "Screen":
            screen_lower_to_id[stem_lower] = node_id
        elif category == "PsychSound" and md_path.stem.startswith("PsychPortAudio-"):
            sub_lower = md_path.stem.split("-", 1)[1].lower()
            ppa_lower_to_id[sub_lower] = node_id

    return nodes, raw_see_also, stem_to_id, screen_lower_to_id, ppa_lower_to_id


def resolve_see_also_edges(
    nodes: list[dict[str, Any]],
    raw_see_also: dict[str, list[str]],
    stem_to_id: dict[str, str],
    screen_lower_to_id: dict[str, str],
    ppa_lower_to_id: dict[str, str],
) -> list[dict[str, Any]]:
    """Resolve raw see-also chunks into deduplicated, verified `see_also` edges."""
    node_by_id = {n["id"]: n for n in nodes}
    edges: list[dict[str, Any]] = []
    seen_pairs: set[tuple[str, str]] = set()

    for node in nodes:
        src_id = node["id"]
        src_cat = node["category"]
        chunks = raw_see_also.get(src_id, [])
        targets: set[str] = set()

        for chunk in chunks:
            # 1. Explicit Screen('Subcmd') or Screen Subcmd?
            for m in SCREEN_REF_RE.finditer(chunk):
                sub = (m.group(1) or m.group(2) or "").lower()
                if sub in screen_lower_to_id:
                    targets.add(screen_lower_to_id[sub])

            # 2. Explicit PsychPortAudio('Subcmd') or PsychPortAudio-Subcmd
            for m in PPA_REF_RE.finditer(chunk):
                sub = (m.group(1) or m.group(2) or "").lower()
                if sub in ppa_lower_to_id:
                    targets.add(ppa_lower_to_id[sub])

            # 3. Bare identifier tokens resolved with same-namespace preference
            for m in IDENT_TOKEN_RE.finditer(chunk):
                tok = m.group(1)
                low = tok.lower()
                if low in {"screen", "help", "see", "also", "matlab", "octave", "http", "https"}:
                    continue
                if src_cat == "Screen" and low in screen_lower_to_id:
                    targets.add(screen_lower_to_id[low])
                elif src_id.startswith("fn:PsychPortAudio:") and low in ppa_lower_to_id:
                    targets.add(ppa_lower_to_id[low])
                elif low in stem_to_id:
                    targets.add(stem_to_id[low])

        for tgt_id in sorted(targets):
            if tgt_id == src_id or tgt_id not in node_by_id:
                continue
            pair = (src_id, tgt_id)
            if pair not in seen_pairs:
                seen_pairs.add(pair)
                edges.append(
                    {
                        "source": src_id,
                        "target": tgt_id,
                        "type": "see_also",
                        "origin": "docs",
                    }
                )

    return edges


def strip_matlab_comments_and_split_strings(text: str) -> tuple[str, str]:
    """Return (code_without_comments, code_without_comments_or_strings).

    Preserves single-quoted string literals in the first output so subcommand
    calls like Screen('Flip', ...) can be matched accurately, while replacing
    string contents with spaces in the second output so bare function names
    inside user-facing text strings are never miscounted as calls.
    """
    full_lines: list[str] = []
    no_str_lines: list[str] = []
    in_block_comment = False

    for raw in text.splitlines():
        stripped = raw.strip()
        if in_block_comment:
            if stripped == "%}":
                in_block_comment = False
            continue
        if stripped == "%{":
            in_block_comment = True
            continue

        out_full: list[str] = []
        out_no_str: list[str] = []
        in_single = False
        in_double = False
        i = 0
        n = len(raw)

        while i < n:
            ch = raw[i]
            if in_single:
                if ch == "'":
                    if i + 1 < n and raw[i + 1] == "'":
                        out_full.append("''")
                        out_no_str.append("  ")
                        i += 2
                        continue
                    in_single = False
                out_full.append(ch)
                out_no_str.append(" ")
            elif in_double:
                if ch == '"':
                    if i + 1 < n and raw[i + 1] == '"':
                        out_full.append('""')
                        out_no_str.append("  ")
                        i += 2
                        continue
                    in_double = False
                out_full.append(ch)
                out_no_str.append(" ")
            else:
                if ch == "%":
                    break
                if ch == "'":
                    prev = raw[i - 1] if i > 0 else ""
                    if prev.isalnum() or prev in ")]}.":
                        # Transpose operator, not string start
                        out_full.append(ch)
                        out_no_str.append(ch)
                    else:
                        in_single = True
                        out_full.append(ch)
                        out_no_str.append(" ")
                elif ch == '"':
                    in_double = True
                    out_full.append(ch)
                    out_no_str.append(" ")
                else:
                    out_full.append(ch)
                    out_no_str.append(ch)
            i += 1

        line_full = "".join(out_full).strip()
        line_no_str = "".join(out_no_str).strip()
        if line_full and not MATLAB_FUNC_DEF_RE.match(line_full):
            full_lines.append(line_full)
            no_str_lines.append(line_no_str)

    return "\n".join(full_lines), "\n".join(no_str_lines)


def extract_demo_cooccurrences(
    demos_dir: pathlib.Path,
    nodes: list[dict[str, Any]],
    screen_lower_to_id: dict[str, str],
    ppa_lower_to_id: dict[str, str],
    min_count: int = DEFAULT_COOCCURRENCE_MIN_COUNT,
) -> tuple[list[dict[str, Any]], dict[str, int], int]:
    """Scan all PsychDemos/**/*.m files for real PTB-3 calls and co-occurrence edges."""
    # Track PsychBasic functions + top-level core entrypoints that exist in docs/
    node_by_id = {n["id"]: n for n in nodes}
    tracked_bare: dict[str, str] = {}
    for n in nodes:
        if n["category"] == "PsychBasic":
            name = n["id"].split(":", 1)[1]
            tracked_bare[name] = n["id"]
    for special in ("PsychImaging", "PsychPortAudio", "IOPort"):
        sid = f"fn:{special}"
        if sid in node_by_id:
            tracked_bare[special] = sid

    # Build exact-case word boundary pattern, rejecting struct field accesses (`.Name`)
    sorted_names = sorted(tracked_bare.keys(), key=len, reverse=True)
    bare_call_re = (
        re.compile(
            r"(?<!\.)\b(" + "|".join(re.escape(name) for name in sorted_names) + r")\b"
        )
        if sorted_names
        else None
    )

    demo_files = sorted(demos_dir.rglob("*.m"))
    fn_demo_counts: collections.Counter[str] = collections.Counter()
    pair_demos: dict[tuple[str, str], list[str]] = collections.defaultdict(list)

    for demo_path in demo_files:
        demo_rel = demo_path.relative_to(demos_dir).as_posix()
        text = demo_path.read_text(encoding="utf-8", errors="replace")
        code_full, code_no_str = strip_matlab_comments_and_split_strings(text)

        found: set[str] = set()
        for m in MATLAB_SCREEN_CALL_RE.finditer(code_full):
            sub_low = m.group(1).lower()
            if sub_low in screen_lower_to_id:
                found.add(screen_lower_to_id[sub_low])

        for m in MATLAB_PPA_CALL_RE.finditer(code_full):
            sub_low = m.group(1).lower()
            if sub_low in ppa_lower_to_id:
                found.add(ppa_lower_to_id[sub_low])

        if bare_call_re is not None:
            for m in bare_call_re.finditer(code_no_str):
                found.add(tracked_bare[m.group(1)])

        ordered = sorted(found)
        for fid in ordered:
            fn_demo_counts[fid] += 1
        for i in range(len(ordered)):
            for j in range(i + 1, len(ordered)):
                pair_demos[(ordered[i], ordered[j])].append(demo_rel)

    co_edges: list[dict[str, Any]] = []
    for (src, tgt), demo_list in sorted(pair_demos.items()):
        count = len(demo_list)
        if count < min_count:
            continue
        union_size = fn_demo_counts[src] + fn_demo_counts[tgt] - count
        jaccard = round(count / union_size, 4) if union_size > 0 else 0.0
        co_edges.append(
            {
                "source": src,
                "target": tgt,
                "type": "co_occurs_in_demos",
                "origin": "psychdemos",
                "count": count,
                "weight": jaccard,
                "sample_demos": sorted(demo_list)[:MAX_SAMPLE_DEMOS],
            }
        )

    # Sort deterministically: highest count first, then source/target
    co_edges.sort(key=lambda e: (-e["count"], e["source"], e["target"]))
    return co_edges, dict(fn_demo_counts), len(demo_files)


def merge_curated_layers(
    curated_path: pathlib.Path,
    doc_nodes: list[dict[str, Any]],
) -> tuple[list[dict[str, Any]], list[dict[str, Any]], set[str]]:
    """Merge curated Goals, Concepts, Pitfalls, core function tags, and semantic edges."""
    curated = json.loads(curated_path.read_text(encoding="utf-8"))
    doc_by_id = {n["id"]: n for n in doc_nodes}

    curated_nodes: list[dict[str, Any]] = []
    for section in ("goals", "concepts", "pitfalls"):
        for item in curated[section]:
            node = dict(item)
            node["tier"] = "core"
            curated_nodes.append(node)

    curated_edges: list[dict[str, Any]] = []
    core_fn_ids: set[str] = set()
    seen_curated_edges: set[tuple[str, str, str]] = set()

    def add_curated_edge(src: str, tgt: str, etype: str, note: str = "") -> None:
        key = (src, tgt, etype)
        if key in seen_curated_edges:
            return
        seen_curated_edges.add(key)
        edge: dict[str, Any] = {
            "source": src,
            "target": tgt,
            "type": etype,
            "origin": "curated",
        }
        if note:
            edge["note"] = note
        curated_edges.append(edge)

    for entry in curated["core_functions"]:
        fid = entry["id"]
        expected_doc = entry["doc_path"]
        resolved_doc = (REPO_ROOT / expected_doc).resolve()
        if not resolved_doc.is_relative_to(DOCS_DIR.resolve()) or not resolved_doc.is_file():
            raise FileNotFoundError(
                f"Curated core function doc_path missing under docs/: {fid} -> {expected_doc}"
            )
        if fid not in doc_by_id:
            raise KeyError(f"Curated core function ID not found in parsed docs: {fid}")
        if doc_by_id[fid]["doc_path"] != expected_doc:
            raise ValueError(
                f"Curated doc_path mismatch for {fid}: "
                f"curated={expected_doc!r}, parsed={doc_by_id[fid]['doc_path']!r}"
            )

        doc_by_id[fid]["tier"] = "core"
        doc_by_id[fid]["beginner_role"] = entry["beginner_role"]
        core_fn_ids.add(fid)

        for gid in entry["goals"]:
            add_curated_edge(fid, gid, "belongs_to_goal")
        for cid in entry["concepts"]:
            add_curated_edge(fid, cid, "illustrates_concept")

    for raw_edge in curated["edges"]:
        add_curated_edge(
            raw_edge["source"],
            raw_edge["target"],
            raw_edge["type"],
            raw_edge.get("note", ""),
        )

    return curated_nodes, curated_edges, core_fn_ids


def validate_graph(graph: dict[str, Any], label: str) -> None:
    """Validate zero duplicate node IDs, zero dangling edges, and existing doc_paths."""
    nodes = graph["nodes"]
    edges = graph["edges"]

    seen: set[str] = set()
    for node in nodes:
        nid = node["id"]
        if nid in seen:
            raise ValueError(f"[{label}] Duplicate node ID: {nid}")
        seen.add(nid)
        if node["type"] == "function":
            dp = node.get("doc_path", "")
            if not dp or not (REPO_ROOT / dp).is_file():
                raise ValueError(f"[{label}] Missing doc_path for {nid}: {dp!r}")

    for edge in edges:
        src = edge["source"]
        tgt = edge["target"]
        if src not in seen:
            raise ValueError(f"[{label}] Dangling edge source: {src} -> {tgt} ({edge['type']})")
        if tgt not in seen:
            raise ValueError(f"[{label}] Dangling edge target: {src} -> {tgt} ({edge['type']})")
        if src == tgt:
            raise ValueError(f"[{label}] Self-loop edge: {src} ({edge['type']})")


def compute_stats(
    nodes: list[dict[str, Any]],
    edges: list[dict[str, Any]],
) -> dict[str, Any]:
    """Compute sorted deterministic node/edge statistics."""
    nodes_by_type = collections.Counter(n["type"] for n in nodes)
    nodes_by_tier = collections.Counter(n.get("tier", "archive") for n in nodes)
    fn_by_category = collections.Counter(
        n["category"] for n in nodes if n["type"] == "function"
    )
    edges_by_type = collections.Counter(e["type"] for e in edges)

    return {
        "node_count": len(nodes),
        "edge_count": len(edges),
        "nodes_by_type": dict(sorted(nodes_by_type.items())),
        "nodes_by_tier": dict(sorted(nodes_by_tier.items())),
        "functions_by_category": dict(sorted(fn_by_category.items())),
        "edges_by_type": dict(sorted(edges_by_type.items())),
    }


def build_ontologies(
    cooccurrence_min_count: int = DEFAULT_COOCCURRENCE_MIN_COUNT,
) -> tuple[dict[str, Any], dict[str, Any]]:
    """Build both full (`ontology.json`) and core (`ontology-core.json`) graphs."""
    doc_nodes, raw_see_also, stem_to_id, screen_lower_to_id, ppa_lower_to_id = parse_all_docs(
        DOCS_DIR
    )
    see_also_edges = resolve_see_also_edges(
        doc_nodes, raw_see_also, stem_to_id, screen_lower_to_id, ppa_lower_to_id
    )
    co_edges, fn_demo_counts, demos_scanned = extract_demo_cooccurrences(
        DEMOS_DIR,
        doc_nodes,
        screen_lower_to_id,
        ppa_lower_to_id,
        min_count=cooccurrence_min_count,
    )

    for node in doc_nodes:
        node["demo_count"] = fn_demo_counts.get(node["id"], 0)

    curated_nodes, curated_edges, core_fn_ids = merge_curated_layers(CURATED_PATH, doc_nodes)

    # Order nodes deterministically: goal -> concept -> pitfall -> function (core first, then id)
    type_rank = {"goal": 0, "concept": 1, "pitfall": 2, "function": 3}
    all_nodes = curated_nodes + doc_nodes
    all_nodes.sort(
        key=lambda n: (
            type_rank[n["type"]],
            n.get("order", 999),
            0 if n.get("tier") == "core" else 1,
            n["id"],
        )
    )

    # Order edges deterministically
    all_edges = curated_edges + see_also_edges + co_edges
    all_edges.sort(
        key=lambda e: (
            e["type"],
            -e.get("count", 0),
            e["source"],
            e["target"],
        )
    )

    meta_common = {
        "schema_version": "1.0.0",
        "generator": "scripts/build_ontology.py",
        "docs_parsed": len(doc_nodes),
        "demos_parsed": demos_scanned,
        "cooccurrence_min_count": cooccurrence_min_count,
    }

    full_graph: dict[str, Any] = {
        "meta": {**meta_common, "variant": "full"},
        "stats": compute_stats(all_nodes, all_edges),
        "nodes": all_nodes,
        "edges": all_edges,
    }

    core_node_ids = {n["id"] for n in curated_nodes} | core_fn_ids
    core_nodes = [n for n in all_nodes if n["id"] in core_node_ids]
    core_edges = [
        e for e in all_edges if e["source"] in core_node_ids and e["target"] in core_node_ids
    ]

    core_graph: dict[str, Any] = {
        "meta": {**meta_common, "variant": "core"},
        "stats": compute_stats(core_nodes, core_edges),
        "nodes": core_nodes,
        "edges": core_edges,
    }

    validate_graph(full_graph, "ontology.json")
    validate_graph(core_graph, "ontology-core.json")
    return full_graph, core_graph


def serialize_json(data: dict[str, Any]) -> str:
    """Serialize deterministically with UTF-8 Korean text preserved."""
    return json.dumps(data, ensure_ascii=False, indent=2) + "\n"


def main(argv: list[str] | None = None) -> int:
    parser = argparse.ArgumentParser(description="Build PTB-3 Korean ontology JSON artifacts.")
    parser.add_argument(
        "--min-cooccurrence",
        type=int,
        default=DEFAULT_COOCCURRENCE_MIN_COUNT,
        help=f"Minimum shared PsychDemos count for co_occurs_in_demos edges (default: {DEFAULT_COOCCURRENCE_MIN_COUNT})",
    )
    parser.add_argument(
        "--check",
        action="store_true",
        help="Verify that existing ontology JSON files match deterministic rebuild output without writing.",
    )
    args = parser.parse_args(argv)
    if args.min_cooccurrence < 1:
        parser.error("--min-cooccurrence must be >= 1")

    full_graph, core_graph = build_ontologies(cooccurrence_min_count=args.min_cooccurrence)
    full_text = serialize_json(full_graph)
    core_text = serialize_json(core_graph)

    if args.check:
        for path, expected in ((FULL_OUTPUT_PATH, full_text), (CORE_OUTPUT_PATH, core_text)):
            if not path.is_file():
                print(f"FAIL: {path.relative_to(REPO_ROOT)} does not exist", file=sys.stderr)
                return 1
            actual = path.read_text(encoding="utf-8")
            if actual != expected:
                print(
                    f"FAIL: {path.relative_to(REPO_ROOT)} is out of date; run `python3 scripts/build_ontology.py`",
                    file=sys.stderr,
                )
                return 1
        print("OK: ontology.json and ontology-core.json match deterministic rebuild.")
        return 0

    ONTOLOGY_DIR.mkdir(parents=True, exist_ok=True)
    FULL_OUTPUT_PATH.write_text(full_text, encoding="utf-8")
    CORE_OUTPUT_PATH.write_text(core_text, encoding="utf-8")

    print(
        f"Built {FULL_OUTPUT_PATH.relative_to(REPO_ROOT)} "
        f"({len(full_text.encode('utf-8')):,} bytes): "
        f"{full_graph['stats']['node_count']} nodes, {full_graph['stats']['edge_count']} edges"
    )
    print(
        f"Built {CORE_OUTPUT_PATH.relative_to(REPO_ROOT)} "
        f"({len(core_text.encode('utf-8')):,} bytes): "
        f"{core_graph['stats']['node_count']} nodes, {core_graph['stats']['edge_count']} edges"
    )
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
