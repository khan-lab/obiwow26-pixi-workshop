# metadata

Small, hand-written files that describe the raw data. Committed to Git.

## samples.tsv

The sample sheet: one row per sample. The variant-calling script loops over
its rows.

| Column | Meaning |
|--------|---------|
| sample | SRA run accession, also used in all file names |
| strain | LTEE clone name (REL…) |
| generation | generation at which the clone was frozen |
| population | LTEE population (all Ara-3 here) |
| mutator | hypermutability status (`None` or `plus`) |
| cit | can use citrate (`plus`) or not known (`unknown`) |
| fastq_1, fastq_2 | read 1 and read 2 FASTQ files, relative to the project folder |

Source: Data Carpentry, *Wrangling Genomics*, `Ecoli_metadata_composite.csv`
(CC BY 4.0), from Tenaillon et al. (2016) *Nature* 536:165,
<https://doi.org/10.1038/nature18959>. Runs are in NCBI BioProject
PRJNA295606.

## sources.tsv

Where each raw file comes from: `url`, the provider's `md5` (figshare record
7726454 and NCBI's `md5checksums.txt`, checked 2026-12-08), the `filename`
in the download cache, whether to `unpack` it, and its `dest` in the project.

## checksums.sha256

SHA-256 of every raw file we keep. `pixi run download` checks them; by hand:
`shasum -a 256 -c metadata/checksums.sha256` (macOS) or
`sha256sum -c metadata/checksums.sha256` (Linux).
