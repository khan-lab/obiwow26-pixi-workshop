# LTEE variant calling

Variant calling on three *E. coli* clones from population Ara-3 of the
Long-Term Evolution Experiment (LTEE), frozen at 5,000, 15,000 and 50,000
generations. This is the example project of the workshop *Reproducible
Genomics Research with Pixi* (OBiWoW 2026). The analysis steps and tool
options are those of the Data Carpentry lesson *Wrangling Genomics*.

## Reproduce the results

You need [Pixi](https://pixi.sh) and an internet connection, on Linux or
macOS. On Windows, use WSL2: `bwa`, `samtools` and `bcftools` have no
Windows builds.

```bash
pixi install --locked   # the exact software in pixi.lock
pixi run all            # download, QC, reference, variant calling, summary
```

`pixi run all` runs these tasks in order (`pixi task list` shows them all):

| Task | Does |
|------|------|
| `download` | Downloads the reads and the reference, checks md5 and sha256, makes them read-only |
| `qc` | FastQC on each FASTQ file, MultiQC summary |
| `reference` | Decompresses and indexes the REL606 reference |
| `variant-calling` | bwa mem, samtools, bcftools mpileup and call (haploid, variants only), vcfutils.pl varFilter, bcftools stats |
| `summary` | Variant counts and a checksum of the variant records: `results/summary.tsv` |

Measured on 2026-12-08 (Apple M4 Max, macOS): first run 2 min 11 s including
the 115 MB download, later runs about 70 s. Disk: about 1.5 GB for the
software, 330 MB for the raw data, 850 MB for the results.

## Expected results

```
sample       generation variants
SRR2589044         5000       10
SRR2584863        15000       25
SRR2584866        50000      775
```

Compare your run with someone else's: `diff results/summary.tsv OTHER/results/summary.tsv`.
No output means the same variants were found.

## Data

- Reads: Data Carpentry subset of three runs, file `sub.tar.gz` of figshare
  record <https://doi.org/10.6084/m9.figshare.7726454> (CC0). Original runs in
  NCBI BioProject PRJNA295606 (Tenaillon et al. 2016, *Nature* 536:165,
  <https://doi.org/10.1038/nature18959>). The reads are already trimmed.
- Reference: *E. coli* B str. REL606, GenBank CP000819.1, from NCBI assembly
  GCA_000017985.1.

Sources, provider checksums and our checksums are in `metadata/`. The data
is not stored in this repository. Downloads are cached in
`~/.cache/ltee-data` (change with `LTEE_DATA_CACHE`).

## Licence and credits

Code: MIT (`LICENSE`). The variant-calling steps are adapted from Data
Carpentry, *Wrangling Genomics*, <https://datacarpentry.github.io/wrangling-genomics/>
(CC BY 4.0). Workshop site: <https://khanlab.bio/obiwow26-pixi-workshop/>.
