#!/usr/bin/env bash
# Copy a project folder the way a fresh `git clone` would see it: without
# the environment (.pixi/), downloaded data, derived data and results.
# Usage: bash tests/clean_copy.sh SOURCE_DIR DEST_DIR
set -euo pipefail

src=$1
dest=$2
mkdir -p "$dest"
rsync -a \
    --exclude '.pixi/' --exclude '__pycache__/' --exclude '.DS_Store' \
    --exclude 'data/raw/fastq/' --exclude 'data/raw/reference/' \
    --exclude 'data/processed/reference/' \
    --exclude 'results/*/' --exclude 'results/summary.tsv' \
    "$src/" "$dest/"
