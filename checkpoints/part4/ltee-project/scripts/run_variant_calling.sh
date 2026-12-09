#!/usr/bin/env bash
# Align, call and filter variants for every sample in metadata/samples.tsv.
#
# Adapted from Data Carpentry "Wrangling Genomics", episode "Automating a
# Variant Calling Workflow" (run_variant_calling.sh), CC BY 4.0,
# https://datacarpentry.github.io/wrangling-genomics/05-automation.html
# Tool options are the lesson's. Changes: samples come from the sample sheet,
# paths are relative to the project folder, the reference is indexed by the
# `reference` task, and samtools flagstat and bcftools stats are added.
#
# Usage (from the project folder): bash scripts/run_variant_calling.sh
set -euo pipefail

genome=data/processed/reference/ecoli_rel606.fasta
mkdir -p results/sam results/bam results/bcf results/vcf results/stats

# Skip the header line; columns: sample, strain, generation, ..., fastq_1, fastq_2
tail -n +2 metadata/samples.tsv | while IFS=$'\t' read -r sample strain generation population mutator cit fq1 fq2; do
    echo "working on sample $sample ($strain, generation $generation)"

    sam=results/sam/${sample}.aligned.sam
    bam=results/bam/${sample}.aligned.bam
    sorted_bam=results/bam/${sample}.aligned.sorted.bam
    raw_bcf=results/bcf/${sample}_raw.bcf
    variants=results/bcf/${sample}_variants.vcf
    final_variants=results/vcf/${sample}_final_variants.vcf

    bwa mem "$genome" "$fq1" "$fq2" > "$sam"
    samtools view -S -b "$sam" > "$bam"
    samtools sort -o "$sorted_bam" "$bam"
    samtools index "$sorted_bam"
    samtools flagstat "$sorted_bam" > "results/stats/${sample}.flagstat.txt"
    bcftools mpileup -O b -o "$raw_bcf" -f "$genome" "$sorted_bam"
    bcftools call --ploidy 1 -m -v -o "$variants" "$raw_bcf"
    vcfutils.pl varFilter "$variants" > "$final_variants"
    bcftools stats "$final_variants" > "results/stats/${sample}.bcftools-stats.txt"
done

echo "done: final variants in results/vcf/"
