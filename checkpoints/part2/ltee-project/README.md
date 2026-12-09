# LTEE project

Variant calling on three E. coli clones from the Long-Term Evolution Experiment (LTEE)

Author: Rosalind Franklin

## Reproduce the results

You need [Pixi](https://pixi.sh). Then, in this folder:

```bash
pixi install --locked   # the exact software recorded in pixi.lock
pixi run all            # every step, from raw data to results
```

(`pixi.toml`, `pixi.lock` and the `all` task are added during the workshop.)

## Folders

| Folder | What goes in it | Edit by hand? | Rebuilt by `pixi run all`? |
|--------|-----------------|---------------|----------------------------|
| `data/raw/` | Raw data, exactly as downloaded | Never (read-only) | Downloaded again if missing |
| `data/processed/` | Data made from raw data by code | No | Yes |
| `metadata/` | Sample sheet, data sources, checksums | Yes | No |
| `scripts/` | Code | Yes | No |
| `results/` | Everything the analysis produces | No | Yes |

Each folder has a `README.md` that says more.

## Licence

MIT (`LICENSE`).
