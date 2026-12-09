#!/usr/bin/env bash
# Remake checkpoints/part2, part3 and part4: run the tutorial pages 00 to 04
# in a clean home folder (scripts/test_tutorials.py) and keep a copy of the
# participant's project after pages 02, 03 and 04, without .pixi/, data or
# results (tests/clean_copy.sh).
#
# Usage: pixi run bash tests/make_checkpoints.sh [SNAPSHOT_DIR]
# With SNAPSHOT_DIR (from an earlier `test_tutorials.py 04-workflow
# --snapshot SNAPSHOT_DIR` run), the pages are not run again.
set -euo pipefail

root=$(cd "$(dirname "$0")/.." && pwd)
snap=${1:-}
if [ -z "$snap" ]; then
    snap=$(mktemp -d)
    python "$root/scripts/test_tutorials.py" 04-workflow --snapshot "$snap"
fi

for pair in 02-organise:part2 03-pixi:part3 04-workflow:part4; do
    page=${pair%%:*}
    part=${pair##*:}
    [ -f "$snap/$page/ltee-project/README.md" ] || { echo "no snapshot for $page in $snap"; exit 1; }
    rm -rf "$root/checkpoints/$part"
    mkdir -p "$root/checkpoints/$part"
    cp -R "$snap/$page/ltee-project" "$root/checkpoints/$part/ltee-project"
    echo "checkpoints/$part/ltee-project: from the end of $page"
done
