#!/usr/bin/env bash
# Run the LTEE project on "another machine": a fresh Ubuntu 24.04 container
# that gets only the files a `git clone` would give (no .pixi/, no data, no
# results, no download cache), installs Pixi with the official installer,
# rebuilds the environment from pixi.lock and runs `pixi run all`.
# Then compares results/summary.tsv with tests/expected/summary.tsv.
#
# Usage: bash tests/test_in_container.sh [linux/arm64|linux/amd64]
# Needs Docker. Takes a few minutes (longer for linux/amd64 on Apple silicon,
# which is emulated).
set -euo pipefail

platform=${1:-linux/amd64}
pixi_version=${PIXI_VERSION:-v0.83.0}
root=$(cd "$(dirname "$0")/.." && pwd)
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT

bash "$root/tests/clean_copy.sh" "$root/ltee-project" "$work/ltee-project"
mkdir -p "$work/out"

docker run --rm --platform "$platform" \
    -v "$work/ltee-project":/src:ro -v "$work/out":/out \
    -e PIXI_VERSION="$pixi_version" \
    ubuntu:24.04 bash -euo pipefail -c '
        apt-get update -qq && apt-get install -y -qq curl ca-certificates > /dev/null
        curl -fsSL https://pixi.sh/install.sh | PIXI_NO_TELEMETRY=1 bash > /dev/null
        export PATH="$HOME/.pixi/bin:$PATH"
        pixi --version
        cp -r /src /work && cd /work
        pixi install --locked
        pixi run --locked all > /out/run.log 2>&1 || { tail -50 /out/run.log; exit 1; }
        cp results/summary.tsv /out/
        pixi list --explicit > /out/versions.txt
        uname -m >> /out/versions.txt
    '

echo "--- versions in the container ($platform)"
cat "$work/out/versions.txt"
echo "--- summary.tsv"
cat "$work/out/summary.tsv"
if diff "$root/tests/expected/summary.tsv" "$work/out/summary.tsv"; then
    echo "PASS: $platform gives the expected variants"
else
    echo "FAIL: $platform differs from tests/expected/summary.tsv"
    exit 1
fi
