#!/usr/bin/env bash
# Copy the workshop repository the way `git clone` would give it: no
# environments, rendered site, caches, downloaded data or results.
# Usage: bash tests/clean_copy_repo.sh REPO_DIR [DEST_DIR]   (default: obiwow26-pixi-workshop)
set -euo pipefail
src=$1
dest=${2:-obiwow26-pixi-workshop}
mkdir -p "$dest"
rsync -a \
    --exclude '.pixi/' --exclude '_site/' --exclude '.quarto/' --exclude 'node_modules/' \
    --exclude '__pycache__/' --exclude '.DS_Store' \
    --exclude 'data/raw/fastq/' --exclude 'data/raw/reference/' \
    --exclude 'data/processed/reference/' \
    --exclude 'results/*/' --exclude 'results/summary.tsv' \
    "$src/" "$dest/"
