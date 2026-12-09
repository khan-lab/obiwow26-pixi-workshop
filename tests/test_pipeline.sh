#!/usr/bin/env bash
# The example project from a clean copy, as after `git clone`:
#   pixi install --locked, then pixi run --locked all,
#   then compare results/summary.tsv with tests/expected/summary.tsv
#   and check that the raw data is read-only.
# Then the checkpoints: each must install from its own lock file, and one
# with an `all` task must give the expected summary.tsv.
#
# Usage: bash tests/test_pipeline.sh   (or: pixi run test-pipeline)
# Uses Pixi's package cache and the data cache (~/.cache/ltee-data), so it
# takes about 4 minutes after the first run.
set -euo pipefail

root=$(cd "$(dirname "$0")/.." && pwd)
pixi_bin=${PIXI_EXE:-pixi}
# Leave the website's environment: the project must not see it.
for v in $(env | grep -oE '^(PIXI_[A-Z_]+|CONDA_[A-Z_]+|PYTHONHOME|PYTHONPATH)=' | tr -d '='); do
    unset "$v"
done
work=$(mktemp -d)
trap 'chmod -R u+w "$work" 2>/dev/null; rm -rf "$work"' EXIT

echo "=== ltee-project: clean copy in $work"
bash "$root/tests/clean_copy.sh" "$root/ltee-project" "$work/ltee-project"
cd "$work/ltee-project"
start=$(date +%s)
"$pixi_bin" install --locked
"$pixi_bin" run --locked all > run.log 2>&1 || { tail -40 run.log; echo "FAIL: pixi run all"; exit 1; }
echo "pixi run all: $(( $(date +%s) - start )) s"

if diff "$root/tests/expected/summary.tsv" results/summary.tsv; then
    echo "PASS: summary.tsv matches tests/expected/summary.tsv"
else
    echo "FAIL: summary.tsv differs from tests/expected/summary.tsv"
    exit 1
fi
writable=$(find data/raw -type f ! -name README.md -perm -u+w | wc -l | tr -d ' ')
if [ "$writable" = 0 ]; then
    echo "PASS: raw data is read-only"
else
    echo "FAIL: $writable raw file(s) are writable"
    exit 1
fi

for cp in "$root"/checkpoints/*/ltee-project; do
    [ -f "$cp/pixi.toml" ] || continue
    name=$(basename "$(dirname "$cp")")
    echo "=== checkpoint $name"
    bash "$root/tests/clean_copy.sh" "$cp" "$work/$name"
    (cd "$work/$name" && "$pixi_bin" install --locked && "$pixi_bin" run --locked download)
    echo "PASS: checkpoint $name installs from its lock file and downloads the data"
    if grep -q '^all = ' "$work/$name/pixi.toml"; then
        (cd "$work/$name" && "$pixi_bin" run --locked all > run.log 2>&1) \
            || { tail -40 "$work/$name/run.log"; echo "FAIL: checkpoint $name: pixi run all"; exit 1; }
        diff "$root/tests/expected/summary.tsv" "$work/$name/results/summary.tsv" \
            || { echo "FAIL: checkpoint $name: summary.tsv differs"; exit 1; }
        echo "PASS: checkpoint $name runs all and gives the expected summary.tsv"
    fi
done
echo "test-pipeline: all passed"
