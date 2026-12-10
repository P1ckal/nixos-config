#!/usr/bin/env python3
"""Rebuild an Xcursor theme at several nominal sizes.

usage: scale-cursors.py IN_DIR OUT_DIR TMP_DIR
env:   CURSOR_SIZES  space-separated sizes, e.g. "24 32 48 64"
       CURSOR_FILTER ImageMagick filter name, e.g. "Lanczos"
"""
import os
import re
import subprocess
import sys
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path
from typing import NamedTuple

SIZES = [int(s) for s in os.environ["CURSOR_SIZES"].split()]
FILTER = os.environ["CURSOR_FILTER"]
JOBS = int(os.environ.get("NIX_BUILD_CORES") or 0) or os.cpu_count() or 1

in_dir, out_dir, tmp_root = (Path(p) for p in sys.argv[1:4])

LINE_RE = re.compile(r"^(\d+)\s+(-?\d+)\s+(-?\d+)\s+(.+?\.png)(?:\s+(\d+))?$")


class Frame(NamedTuple):
    size: int
    xhot: int
    yhot: int
    png: Path
    delay: str


def run(cmd, **kw):
    subprocess.run([str(c) for c in cmd], check=True, **kw)


def parse_conf(cfg: Path, png_dir: Path) -> list[Frame]:
    frames = []
    for raw in cfg.read_text().splitlines():
        raw = raw.strip()
        if not raw or raw.startswith("#"):
            continue
        m = LINE_RE.match(raw)
        if m:
            frames.append(
                Frame(
                    int(m[1]),
                    int(m[2]),
                    int(m[3]),
                    png_dir / Path(m[4]).name,
                    m[5] or "",
                )
            )
    return frames


def process(entry: Path) -> None:
    work = tmp_root / entry.name
    work.mkdir(parents=True)

    cfg = work / "cursor.conf"
    run(["xcur2png", "-d", work, "-c", cfg, entry], stdout=subprocess.DEVNULL)

    frames = parse_conf(cfg, work)
    if not frames:
        sys.exit(f"{entry.name}: xcur2png produced no frames")

    # Rescale from the largest source size; keep animation frames in order.
    max_orig = max(f.size for f in frames)
    base = [f for f in frames if f.size == max_orig]

    lines = []
    for size in SIZES:
        scale = size / max_orig
        for i, f in enumerate(base):
            out_png = work / f"scaled_{size}_{i}.png"
            # Percentage resize keeps aspect ratio and matches the hotspot scaling.
            run(["magick", f.png, "-filter", FILTER, "-resize", f"{scale * 100:.4f}%", out_png])
            xhot = min(round(f.xhot * scale), size - 1)
            yhot = min(round(f.yhot * scale), size - 1)
            lines.append(f"{size} {xhot} {yhot} {out_png} {f.delay}".strip())

    conf = work / "multi.conf"
    conf.write_text("\n".join(lines) + "\n")
    run(["xcursorgen", conf, out_dir / entry.name])


def main() -> None:
    entries = sorted(in_dir.iterdir())
    print(f"Processing {len(entries)} entries at sizes {SIZES} ({JOBS} jobs)...", flush=True)

    real = []
    for entry in entries:
        if entry.is_symlink():
            (out_dir / entry.name).symlink_to(os.readlink(entry))
        else:
            real.append(entry)

    with ThreadPoolExecutor(max_workers=JOBS) as pool:
        list(pool.map(process, real))  # list() re-raises any worker exception


main()
