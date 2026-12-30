#!/usr/bin/env python3
"""Check that fa translation files cover all template message IDs.

Usage: python3 scripts/check_fa_coverage.py [--file NAME.ftl]
"""
from __future__ import annotations

import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1] / "anki"
REPOS = {
    "core": ROOT / "ftl/core-repo/core",
    "desktop": ROOT / "ftl/qt-repo/desktop",
}


def message_ids(path: Path) -> set[str]:
    ids = set()
    for line in path.read_text(encoding="utf-8").splitlines():
        # message = value  |  # comment  |  ## section |  -term =
        m = re.match(r"^(?P<id>-?[a-z0-9][a-z0-9-]*)\s*=", line)
        if m:
            ids.add(m.group("id"))
    return ids


def main() -> int:
    target = None
    if "--file" in sys.argv:
        target = sys.argv[sys.argv.index("--file") + 1]

    missing_total = 0
    for label, repo in REPOS.items():
        templates = repo / "templates"
        fa = repo / "fa"
        for tpl in sorted(templates.glob("*.ftl")):
            if target and tpl.name != target:
                continue
            fa_path = fa / tpl.name
            tpl_ids = message_ids(tpl)
            fa_ids = message_ids(fa_path) if fa_path.exists() else set()
            missing = tpl_ids - fa_ids
            extra = fa_ids - tpl_ids
            status = "OK " if not missing and not extra else "!! "
            print(f"{status}{label}/{tpl.name}: {len(tpl_ids)} keys, missing {len(missing)}, extra {len(extra)}")
            for k in sorted(missing):
                missing_total += 1
                print(f"    MISSING: {k}")
            for k in sorted(extra):
                print(f"    EXTRA:   {k}")
    print(f"\nTotal missing: {missing_total}")
    return 1 if missing_total else 0


if __name__ == "__main__":
    sys.exit(main())
