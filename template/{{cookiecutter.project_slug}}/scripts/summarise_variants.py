"""Count the final variants per sample and fingerprint them.

Writes results/summary.tsv: one row per sample in metadata/samples.tsv with
the number of variants and a sha256 checksum of the variant records.

Why not a checksum of the whole VCF file? Its header lines record the date
and the command line, so they differ between any two runs. The variant
records (all lines not starting with #) are the result; if two runs give the
same checksum here, they found exactly the same variants.

Compare two runs with:  diff results/summary.tsv OTHER/results/summary.tsv
(no output means identical). Standard library only.
"""

import csv
import hashlib
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
SAMPLES = ROOT / "metadata" / "samples.tsv"
OUT = ROOT / "results" / "summary.tsv"


def main():
    with open(SAMPLES, newline="") as fh:
        samples = list(csv.DictReader(fh, delimiter="\t"))
    rows = []
    for s in samples:
        vcf = ROOT / "results" / "vcf" / f"{s['sample']}_final_variants.vcf"
        records = [line for line in vcf.read_text().splitlines() if not line.startswith("#")]
        checksum = hashlib.sha256("\n".join(records).encode()).hexdigest()
        rows.append({
            "sample": s["sample"],
            "generation": s["generation"],
            "variants": len(records),
            "records_sha256": checksum,
        })
    with open(OUT, "w", newline="") as fh:
        writer = csv.DictWriter(fh, fieldnames=list(rows[0]), delimiter="\t", lineterminator="\n")
        writer.writeheader()
        writer.writerows(rows)

    print(f"{'sample':<12} {'generation':>10} {'variants':>8}  records_sha256")
    for r in rows:
        print(f"{r['sample']:<12} {r['generation']:>10} {r['variants']:>8}  {r['records_sha256'][:16]}")
    print(f"written to {OUT.relative_to(ROOT)}")


if __name__ == "__main__":
    main()
