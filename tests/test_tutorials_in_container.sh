#!/usr/bin/env bash
# Run the tutorial pages (as tests/test_tutorials.py does on your machine) in
# a fresh Ubuntu 24.04 container, as an ordinary user, with no Pixi cache and
# no data cache. This tests the Linux tabs of the pages.
#
# The container gets the files a `git clone` would give (no .pixi/, data,
# results or rendered site), the official Pixi installer and rsync (used by
# the test's stand-in for `git clone`, see tests/substitutions.yml).
#
# Usage: bash tests/test_tutorials_in_container.sh [linux/arm64|linux/amd64] [PAGE ...]
# Default: linux/arm64, all tested pages in one run. Needs Docker. Takes
# 15 to 30 minutes (everything is downloaded).
set -euo pipefail

platform=${1:-linux/arm64}
shift || true
pixi_version=${PIXI_VERSION:-v0.83.0}
root=$(cd "$(dirname "$0")/.." && pwd)
work=$(mktemp -d)
trap 'chmod -R u+w "$work" 2>/dev/null; rm -rf "$work"' EXIT

bash "$root/tests/clean_copy_repo.sh" "$root" "$work/repo"
mkdir -p "$work/out"
chmod 777 "$work/out"

set +e  # keep the container's exit status (pipefail would stop here)
docker run --rm --platform "$platform" \
    -v "$work/repo":/src:ro -v "$work/out":/out \
    -e PIXI_VERSION="$pixi_version" -e PAGES="$*" \
    ubuntu:24.04 bash -euo pipefail -c '
        apt-get update -qq
        apt-get install -y -qq curl ca-certificates rsync > /dev/null
        useradd -m learner
        su - learner -c "PIXI_VERSION=$PIXI_VERSION PAGES=\"$PAGES\" bash -euo pipefail -s" <<'\''LEARNER'\''
            curl -fsSL https://pixi.sh/install.sh | PIXI_NO_TELEMETRY=1 bash > /dev/null
            export PATH="$HOME/.pixi/bin:$PATH"
            pixi --version
            cp -r /src "$HOME/repo"
            cd "$HOME/repo"
            rc=0
            pixi exec --spec "python>=3.12" --spec pyyaml -- \
                python scripts/test_tutorials.py --workdir "$HOME/tt" $PAGES || rc=$?
            cp "$HOME"/tt/summary.json /out/ 2>/dev/null || true
            for d in "$HOME"/tt/*/; do
                n=$(basename "$d")
                cp "$d/run.log" "/out/$n.run.log" 2>/dev/null || true
            done
            exit $rc
LEARNER
    ' 2>&1 | tee "$work/out/console.log"
status=${PIPESTATUS[0]}
set -e

mkdir -p "${OBIWOW_LOG_DIR:-/tmp/obiwow-logs}"
cp "$work"/out/* "${OBIWOW_LOG_DIR:-/tmp/obiwow-logs}/" 2>/dev/null || true
echo "logs copied to ${OBIWOW_LOG_DIR:-/tmp/obiwow-logs}"
if [ "$status" = 0 ]; then
    echo "PASS: tutorial pages on $platform"
else
    echo "FAIL: tutorial pages on $platform (exit $status)"
    exit 1
fi
