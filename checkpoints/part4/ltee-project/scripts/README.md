# scripts

| Script | Run by | Does |
|--------|--------|------|
| `download_data.py` | `pixi run download` | Downloads the reads (figshare) and the reference (NCBI), checks md5 and sha256, makes them read-only |
| `run_variant_calling.sh` | `pixi run variant-calling` | For each sample in `metadata/samples.tsv`: bwa mem, samtools view/sort/index/flagstat, bcftools mpileup/call, vcfutils.pl varFilter, bcftools stats |
| `summarise_variants.py` | `pixi run summary` | Counts variants per sample and writes a checksum of the variant records to `results/summary.tsv` |
