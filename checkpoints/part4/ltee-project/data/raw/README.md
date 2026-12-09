# data/raw

Raw data exactly as it was downloaded. Read-only.

- **Never edit these files.** Fix problems in code and write the result to
  `data/processed/`.
- `pixi run download` fetches them, checks their checksums against
  `metadata/checksums.sha256` and makes them read-only.
- They are not committed to Git (see `.gitignore`); the download script and
  the checksums are.
