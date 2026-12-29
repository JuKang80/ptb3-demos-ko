#!/usr/bin/env python3
"""Mechanical verifier for ptb3-demos-ko translations.

Checks:
1. UTF-8 readability and absence of replacement characters (U+FFFD).
2. 100% executable MATLAB code parity vs official PsychDemos originals
   (ignoring single-line % comments, %{ ... %} block comments, and blank lines,
   while preserving single-quoted strings and %#ok directives).
3. Presence of every translated PsychDemos/**/*.m file in README.md.
4. Warning (non-fatal) if long untranslated English comment lines remain.
"""

from __future__ import annotations

import argparse
import os
import pathlib
import re
import sys

DEFAULT_PTB_ROOT = pathlib.Path(
    os.environ.get("PTB_ROOT") or "/Users/user/Documents/MATLAB/Psychtoolbox"
)
REPO_ROOT = pathlib.Path(__file__).resolve().parent.parent
TARGET_DIRS = ["PsychDemos", "PsychDocumentation", "PsychBasic"]
README_PATH = REPO_ROOT / "README.md"

PRAGMA_RE = re.compile(r"%#ok(?:<[^>]*>)?")
HANGUL_RE = re.compile(r"[가-힣]")
ENGLISH_WORD_RE = re.compile(r"[A-Za-z]{3,}")
SKIP_COMMENT_RE = re.compile(
    r"(https?://|HISTORY|Program History|Copyright|License|see also:|참고:|^\s*\d{1,2}/\d{1,2}/\d{2,4})",
    re.IGNORECASE,
)


def parse_matlab(path: pathlib.Path) -> tuple[list[str], list[str], list[str]]:
    """Return (executable_lines, pragmas, comment_lines)."""
    text = path.read_text(encoding="utf-8", errors="replace")
    exec_lines: list[str] = []
    pragmas: list[str] = []
    comments: list[str] = []
    in_block_comment = False

    for raw in text.splitlines():
        stripped = raw.strip()
        if in_block_comment:
            if stripped == "%}":
                in_block_comment = False
            else:
                comments.append(stripped)
            continue
        if stripped == "%{":
            in_block_comment = True
            continue

        out: list[str] = []
        comment_part = ""
        in_str = False
        i = 0
        while i < len(raw):
            ch = raw[i]
            if ch == "'":
                # Distinguish transpose from string start roughly:
                # If already in string, '' is escaped quote; otherwise closes string.
                if in_str:
                    if i + 1 < len(raw) and raw[i + 1] == "'":
                        out.append("''")
                        i += 2
                        continue
                    in_str = False
                    out.append(ch)
                else:
                    prev = raw[i - 1] if i > 0 else ""
                    if prev.isalnum() or prev in ")]}.":
                        # Transpose operator, not string start
                        out.append(ch)
                    else:
                        in_str = True
                        out.append(ch)
            elif ch == "%" and not in_str:
                comment_part = raw[i:]
                break
            else:
                out.append(ch)
            i += 1

        if comment_part:
            pragmas.extend(PRAGMA_RE.findall(comment_part))
            comments.append(comment_part.lstrip("%").strip())

        code = "".join(out).strip()
        if code:
            exec_lines.append(code)

    return exec_lines, pragmas, comments


def main(argv: list[str] | None = None) -> int:
    parser = argparse.ArgumentParser(
        description="Mechanical verifier for ptb3-demos-ko translations."
    )
    parser.add_argument(
        "--ptb-root",
        type=pathlib.Path,
        default=DEFAULT_PTB_ROOT,
        help="Path to official Psychtoolbox directory (default: $PTB_ROOT or macOS local path).",
    )
    parser.add_argument(
        "--allow-missing-ptb",
        action="store_true",
        help=(
            "When official Psychtoolbox is not installed (e.g. GitHub Actions runner), "
            "skip upstream executable-line/pragma parity checks and run self-contained checks only."
        ),
    )
    args = parser.parse_args(argv)
    ptb_root = args.ptb_root
    has_ptb = ptb_root.is_dir()

    if not has_ptb and not args.allow_missing_ptb:
        print(f"ERROR: Official Psychtoolbox not found at {ptb_root}")
        return 1

    if not has_ptb:
        print(
            f"INFO: Official Psychtoolbox not found at {ptb_root}; "
            "running self-contained checks (UTF-8, MATLAB parse, README.md listing) "
            "and skipping upstream executable-line parity."
        )

    readme_text = README_PATH.read_text(encoding="utf-8") if README_PATH.exists() else ""
    file_pairs: list[tuple[str, pathlib.Path, pathlib.Path]] = []
    for folder in TARGET_DIRS:
        tran_dir = REPO_ROOT / folder
        orig_dir = ptb_root / folder
        if not tran_dir.is_dir():
            continue
        for tran in sorted(tran_dir.rglob("*.m")):
            rel = tran.relative_to(tran_dir)
            file_pairs.append((f"{folder}/{rel.as_posix()}", orig_dir / rel, tran))

    if not file_pairs:
        print("ERROR: No translated .m files found under target directories")
        return 1

    failures = 0
    warnings = 0

    for rel_repo, orig, tran in file_pairs:
        raw_bytes = tran.read_bytes()
        try:
            decoded = raw_bytes.decode("utf-8")
        except UnicodeDecodeError as exc:
            print(f"FAIL [{rel_repo}]: invalid UTF-8 ({exc})")
            failures += 1
            continue

        if "\ufffd" in decoded:
            print(f"FAIL [{rel_repo}]: contains UTF-8 replacement character (U+FFFD)")
            failures += 1
            continue

        tran_exec, tran_pragmas, tran_comments = parse_matlab(tran)
        orig_exec: list[str] | None = None

        if has_ptb:
            if not orig.is_file():
                print(f"FAIL [{rel_repo}]: original file not found at {orig}")
                failures += 1
                continue

            orig_exec, orig_pragmas, _ = parse_matlab(orig)

            if orig_exec != tran_exec:
                print(f"FAIL [{rel_repo}]: executable code mismatch (orig={len(orig_exec)}, tran={len(tran_exec)})")
                for idx, (a, b) in enumerate(zip(orig_exec, tran_exec), start=1):
                    if a != b:
                        print(f"  first diff at exec line {idx}:\n    orig: {a!r}\n    tran: {b!r}")
                        break
                failures += 1
                continue

            if orig_pragmas != tran_pragmas:
                print(f"FAIL [{rel_repo}]: MATLAB %#ok pragmas changed ({orig_pragmas} -> {tran_pragmas})")
                failures += 1
                continue

        if rel_repo not in readme_text:
            print(f"FAIL [{rel_repo}]: missing from README.md")
            failures += 1
            continue

        untranslated = [
            c for c in tran_comments
            if c and not HANGUL_RE.search(c) and not SKIP_COMMENT_RE.search(c) and len(ENGLISH_WORD_RE.findall(c)) >= 7
        ]
        if untranslated:
            warnings += len(untranslated)
            print(f"WARN [{rel_repo}]: {len(untranslated)} potentially untranslated English comment line(s), e.g. {untranslated[0][:80]!r}")

        if orig_exec is not None:
            print(f"OK   [{rel_repo}]: {len(orig_exec)}/{len(tran_exec)} executable lines identical, pragmas={len(tran_pragmas)}")
        else:
            print(
                f"OK   [{rel_repo}]: UTF-8 valid, {len(tran_exec)} executable line(s) parsed, "
                f"pragmas={len(tran_pragmas)}, listed in README.md (upstream parity skipped)"
            )

    mode_note = "" if has_ptb else " (self-contained mode; upstream PTB parity skipped)"
    print(f"\nSummary: {len(file_pairs)} file(s) checked{mode_note}, {failures} failure(s), {warnings} warning(s).")
    return 1 if failures else 0


if __name__ == "__main__":
    raise SystemExit(main())
