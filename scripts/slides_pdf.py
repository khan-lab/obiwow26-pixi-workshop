"""Export every rendered slide deck (_site/slides/*.html) to PDF next to it.

Uses DeckTape (https://github.com/astefanutti/decktape), pinned in
scripts/pdf/package-lock.json, run with the Node.js from the Pixi
environment. DeckTape drives a headless Chrome, which Puppeteer downloads
once into ~/.cache/puppeteer (npm 11 blocks Puppeteer's own install script,
so it is installed here explicitly).

Run through Pixi: `pixi run slides-pdf` (renders the site first).
"""

import os
import platform
import subprocess
import sys
import time
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
PDF_TOOL = ROOT / "scripts" / "pdf"
SLIDES = ROOT / "_site" / "slides"


ATTEMPTS = 3  # headless Chrome occasionally fails with "Attempted to use detached Frame"


def run(cmd, attempts=1, **kw):
    print("+", " ".join(str(c) for c in cmd), flush=True)
    for attempt in range(1, attempts + 1):
        try:
            subprocess.run([str(c) for c in cmd], check=True, **kw)
            return
        except subprocess.CalledProcessError:
            if attempt == attempts:
                raise
            print(f"  failed (attempt {attempt} of {attempts}); retrying", flush=True)
            time.sleep(2)


def main():
    npm = "npm.cmd" if os.name == "nt" else "npm"
    npx = "npx.cmd" if os.name == "nt" else "npx"
    decks = sorted(p for p in SLIDES.glob("*.html"))
    if not decks:
        sys.exit(f"no slide decks in {SLIDES}: run `pixi run render-html` first")
    if not (PDF_TOOL / "node_modules" / "decktape").exists():
        run([npm, "ci", "--no-audit", "--no-fund"], cwd=PDF_TOOL)
    run([npx, "--no-install", "puppeteer", "browsers", "install", "chrome"], cwd=PDF_TOOL)
    extra = ["--chrome-arg=--no-sandbox"] if platform.system() == "Linux" else []
    for deck in decks:
        pdf = deck.with_suffix(".pdf")
        run([npx, "--no-install", "decktape", "reveal", "--size", "1280x720", "--load-pause", "500", *extra,
             deck.as_uri(), pdf], attempts=ATTEMPTS, cwd=PDF_TOOL)
    print(f"slides-pdf: {len(decks)} PDF(s) in {SLIDES.relative_to(ROOT)}/")


if __name__ == "__main__":
    main()
