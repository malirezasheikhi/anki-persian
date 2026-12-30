#!/usr/bin/env python
# Launch a throwaway Persian Anki instance and take screenshots of the UI.
from __future__ import annotations

import os
import pickle
import random
import sqlite3
import subprocess
import sys
import time
from pathlib import Path

REPO_ROOT = Path("/home/z/projects/anki/anki")
SHOT_DIR = Path("/tmp/anki-shots")
BASE = Path("/tmp/anki-persian-base")
TEST_PROFILE = "test"

ADDON = '''
# screenshotter: adds demo content, then captures the Persian UI
from aqt import mw
from PyQt6.QtCore import QTimer
from PyQt6.QtWidgets import QApplication, QDialog


def _add_content():
    try:
        col = mw.col
        def _names(m):
            try:
                return col.models.field_names(m)
            except Exception:
                return []
        basic = next(
            (m for m in col.models.all()
             if _names(m)[:1] in (["Front"], ["جلو"])),
            col.models.all()[0],
        )
        deck_id = col.decks.all_names_and_ids()[0].id
        for i in range(4):
            note = col.new_note(basic)
            field = list(note.keys())[0]
            note[field] = f"کلمه‌ی آزمایشی شماره {i+1}"
            if len(note.keys()) > 1:
                note[list(note.keys())[1]] = f"معنی آزمایشی شماره {i+1}"
            col.add_note(note, deck_id)
        print("demo content added with field:", field)
    except Exception as e:
        import traceback
        traceback.print_exc()
        print("demo content failed:", repr(e))


def _grab(name, widget=None):
    import os
    target = widget if widget is not None else mw
    pix = target.grab()
    path = f"/tmp/anki-shots/{name}.png"
    pix.save(path)
    print("saved", path)


def _top_dialog():
    from aqt.browser.browser import Browser
    # newest visible top-level window that is a dialog or the Browser
    best = None
    for w in QApplication.topLevelWidgets():
        if not w.isVisible():
            continue
        if isinstance(w, QDialog) or isinstance(w, Browser):
            best = w
    return best


def _stage1():
    # deck browser with counts
    mw.moveToState("deckBrowser")
    QTimer.singleShot(4000, lambda: (_grab("02_deck_browser"), _stage2()))


def _stage2():
    # deck options dialog
    try:
        from aqt.deckoptions import display_options_for_deck_id
        display_options_for_deck_id(mw.col.decks.all_names_and_ids()[0].id)
    except Exception as e:
        print("deck options failed:", repr(e))
    QTimer.singleShot(7000, lambda: (_grab("06_deck_options", _top_dialog()), _stage3()))


def _stage3():
    # stats dialog
    d = _top_dialog()
    if d:
        d.close()
    try:
        mw.onStats()
    except Exception as e:
        print("stats failed:", repr(e))
    QTimer.singleShot(7000, lambda: (_grab("07_stats", _top_dialog()), _stage4()))


def _stage4():
    # browser dialog
    d = _top_dialog()
    if d:
        d.close()
    try:
        mw.onBrowse()
    except Exception as e:
        print("browse failed:", repr(e))
    QTimer.singleShot(6000, lambda: (_grab("08_browser", _top_dialog()), _stage5()))


def _stage5():
    # overview + review
    d = _top_dialog()
    if d:
        d.close()
    mw.moveToState("deckBrowser")
    QTimer.singleShot(3000, lambda: (mw.onOverview(),
        QTimer.singleShot(5000, lambda: (_grab("03_overview"), _stage6()))))


def _stage6():
    try:
        mw.onStudyKey()
    except Exception as e:
        print("study failed:", repr(e))
    QTimer.singleShot(6000, lambda: (_grab("04_review"), _finish()))


def _finish():
    _grab("05_review_answer")
    mw.close()


def _startup():
    _grab("01_startup")
    _add_content()
    _stage1()


QTimer.singleShot(9000, _startup)
'''



def _seed_prefs(base: Path) -> None:
    meta = {
        "ver": 0,
        "updates": False,
        "created": int(time.time()),
        "id": random.randrange(0, 2**63),
        "lastMsg": 0,
        "suppressUpdate": True,
        "firstRun": False,
        "defaultLang": "fa_IR",
        "check_for_updates": False,
    }
    profile = {
        "mainWindowGeom": None,
        "mainWindowState": None,
        "numBackups": 50,
        "lastOptimize": int(time.time()),
        "searchHistory": [],
        "syncKey": None,
        "syncMedia": True,
        "autoSync": False,
        "allowHTML": False,
        "importMode": 1,
        "lastColour": "#00f",
        "stripHTML": True,
        "deleteMedia": False,
    }
    db_path = base / "prefs21.db"
    conn = sqlite3.connect(str(db_path))
    conn.execute(
        "create table profiles (name text primary key collate nocase, data blob not null)"
    )
    conn.execute("insert into profiles values ('_global', ?)", (pickle.dumps(meta, protocol=4),))
    conn.execute(
        "insert into profiles values (?, ?)",
        (TEST_PROFILE, pickle.dumps(profile, protocol=4)),
    )
    conn.commit()
    conn.close()


def main() -> int:
    SHOT_DIR.mkdir(exist_ok=True)
    if BASE.exists():
        subprocess.run(["rm", "-rf", str(BASE)], check=True)
    BASE.mkdir(parents=True)
    _seed_prefs(BASE)
    addons = BASE / "addons21" / "screenshotter"
    addons.mkdir(parents=True)
    (addons / "__init__.py").write_text(ADDON, encoding="utf-8")

    env = {
        **os.environ,
        "ANKI_BASE": str(BASE),
        "ANKI_API_PORT": "40001",
        "ANKI_SINGLE_INSTANCE_KEY": f"anki-persian-{BASE.name}",
        "ANKI_API_HOST": "127.0.0.1",
        "ANKIDEV": "1",
        "PYTHONPYCACHEPREFIX": str(REPO_ROOT / "out" / "pycache"),
        "QT_QUICK_BACKEND": "software",
        "QTWEBENGINE_CHROMIUM_FLAGS": "--disable-gpu --disable-gpu-compositing --in-process-gpu",
        "PYTHONUNBUFFERED": "1",
    }
    env.pop("QTWEBENGINE_REMOTE_DEBUGGING", None)
    proc = subprocess.Popen(
        [
            sys.executable,
            str(REPO_ROOT / "tools" / "run.py"),
            "-p",
            TEST_PROFILE,
        ],
        env=env,
    )
    try:
        return proc.wait(timeout=100)
    except subprocess.TimeoutExpired:
        proc.terminate()
        return proc.wait()


if __name__ == "__main__":
    sys.exit(main())
