#!/usr/bin/env python3
"""Lightweight documentation verifier for ptb3-demos-ko.

Checks docs/ and docs-full-ko/ for:
1. Absence of insecure http://psychtoolbox.org links (https:// is allowed).
2. Absence of forbidden AI disclaimer phrases ("실기 검증: 미검증", "요약본(미검증)").
3. Absence of broken relative Markdown links (excluding fenced/inline code spans).
"""

from __future__ import annotations

import argparse
import pathlib
import re
import sys
import urllib.parse

REPO_ROOT = pathlib.Path(__file__).resolve().parent.parent
DOC_DIRS = ("docs", "docs-full-ko")

INSECURE_PTB_URL_RE = re.compile(r"http://(?:www\.)?psychtoolbox\.org", re.IGNORECASE)
FORBIDDEN_DISCLAIMER_PATTERNS = (
    ("실기 검증: 미검증", re.compile(r"실기\s*검증\s*:\s*미검증")),
    ("요약본(미검증)", re.compile(r"요약본\s*\(\s*미검증\s*\)")),
)
INLINE_CODE_RE = re.compile(r"(`+)(?:(?!\1).)*?\1")
MD_LINK_RE = re.compile(r"!?\[[^\]]*\]\(([^)]+)\)")
MD_REF_DEF_RE = re.compile(r"^\s*\[[^\]]+\]:\s*(\S+)")
FENCE_RE = re.compile(r"^(`{3,}|~{3,})")


def iter_doc_files(repo_root: pathlib.Path) -> list[pathlib.Path]:
    files: list[pathlib.Path] = []
    for rel_dir in DOC_DIRS:
        doc_dir = repo_root / rel_dir
        if not doc_dir.is_dir():
            continue
        files.extend(sorted(doc_dir.rglob("*.md")))
    return files


def extract_target(raw_target: str) -> str:
    target = raw_target.strip()
    if not target:
        return ""
    if target.startswith("<") and ">" in target:
        return target[1 : target.index(">")].strip()
    return target.split()[0]


def verify_docs(repo_root: pathlib.Path) -> int:
    doc_files = iter_doc_files(repo_root)
    if not doc_files:
        print("ERROR: No Markdown files found under docs/ or docs-full-ko/")
        return 1

    resolved_root = repo_root.resolve()
    utf8_violations: list[tuple[str, str]] = []
    http_violations: list[tuple[str, int, str]] = []
    disclaimer_violations: list[tuple[str, int, str, str]] = []
    broken_links: list[tuple[str, int, str]] = []
    relative_links_checked = 0

    for md_path in doc_files:
        rel_path = md_path.relative_to(repo_root).as_posix()
        try:
            text = md_path.read_text(encoding="utf-8")
        except UnicodeDecodeError as exc:
            utf8_violations.append((rel_path, str(exc)))
            continue

        in_fence = False
        fence_char = ""
        fence_len = 0

        for lineno, line in enumerate(text.splitlines(), start=1):
            if INSECURE_PTB_URL_RE.search(line):
                http_violations.append((rel_path, lineno, line.strip()))

            for label, pattern in FORBIDDEN_DISCLAIMER_PATTERNS:
                if pattern.search(line):
                    disclaimer_violations.append((rel_path, lineno, label, line.strip()))

            stripped = line.lstrip()
            fence_match = FENCE_RE.match(stripped)
            if fence_match:
                marker = fence_match.group(1)
                if not in_fence:
                    in_fence = True
                    fence_char = marker[0]
                    fence_len = len(marker)
                elif marker[0] == fence_char and len(marker) >= fence_len and stripped[len(marker) :].strip() == "":
                    in_fence = False
                    fence_char = ""
                    fence_len = 0
                continue

            if in_fence:
                continue

            cleaned = INLINE_CODE_RE.sub("", line)
            raw_targets = [m.group(1) for m in MD_LINK_RE.finditer(cleaned)]
            ref_match = MD_REF_DEF_RE.match(cleaned)
            if ref_match:
                raw_targets.append(ref_match.group(1))

            for raw_target in raw_targets:
                target = extract_target(raw_target)
                if not target or target.startswith(
                    ("http://", "https://", "mailto:", "tel:", "#")
                ):
                    continue

                path_part = target.split("#", 1)[0].split("?", 1)[0]
                if not path_part:
                    continue

                relative_links_checked += 1
                unquoted = urllib.parse.unquote(path_part)
                if unquoted.startswith("/"):
                    resolved = (resolved_root / unquoted.lstrip("/")).resolve()
                else:
                    resolved = (md_path.parent / unquoted).resolve()

                try:
                    resolved.relative_to(resolved_root)
                except ValueError:
                    broken_links.append((rel_path, lineno, f"{target} (escapes repository root)"))
                    continue

                if not resolved.exists():
                    broken_links.append((rel_path, lineno, target))

    for rel_path, err in utf8_violations:
        print(f"FAIL [utf8] {rel_path}: invalid UTF-8 ({err})")

    for rel_path, lineno, snippet in http_violations:
        print(f"FAIL [http-url] {rel_path}:{lineno}: {snippet}")

    for rel_path, lineno, label, snippet in disclaimer_violations:
        print(f"FAIL [forbidden-disclaimer:{label}] {rel_path}:{lineno}: {snippet}")

    for rel_path, lineno, target in broken_links:
        print(f"FAIL [broken-link] {rel_path}:{lineno}: {target}")

    print(
        f"Docs check summary ({len(doc_files)} file(s) scanned):\n"
        f"  - UTF-8 readability: {len(utf8_violations)} violation(s)\n"
        f"  - http://psychtoolbox.org URLs: {len(http_violations)} violation(s)\n"
        f"  - Forbidden disclaimers: {len(disclaimer_violations)} violation(s)\n"
        f"  - Relative Markdown links: {relative_links_checked} checked, {len(broken_links)} broken"
    )

    total_failures = (
        len(utf8_violations)
        + len(http_violations)
        + len(disclaimer_violations)
        + len(broken_links)
    )
    return 1 if total_failures else 0


def main(argv: list[str] | None = None) -> int:
    parser = argparse.ArgumentParser(
        description="Verify docs/ and docs-full-ko/ Markdown hygiene and relative links."
    )
    parser.add_argument(
        "--repo-root",
        type=pathlib.Path,
        default=REPO_ROOT,
        help="Repository root directory (default: parent of scripts/).",
    )
    args = parser.parse_args(argv)
    return verify_docs(args.repo_root)


if __name__ == "__main__":
    raise SystemExit(main())
