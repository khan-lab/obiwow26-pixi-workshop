"""Finish the new project: pick the licence file, keep or drop the LTEE example."""

import shutil
from pathlib import Path

license_choice = "{{ cookiecutter.license }}"
files = {
    "MIT": "mit.txt",
    "BSD-3-Clause": "bsd-3-clause.txt",
    "Apache-2.0": "apache-2.0.txt",
    "CC-BY-4.0": "cc-by-4.0.txt",
}
licenses = Path(".licenses")
if license_choice in files:
    shutil.copyfile(licenses / files[license_choice], "LICENSE")
shutil.rmtree(licenses)

if "{{ cookiecutter.include_ltee_example }}" == "no":
    for name in ["samples.tsv", "sources.tsv", "checksums.sha256"]:
        Path("metadata", name).unlink()
    for name in ["download_data.py", "run_variant_calling.sh", "summarise_variants.py"]:
        Path("scripts", name).unlink()
    Path("metadata", "README.md").write_text("# metadata\n\nSmall, hand-written files that describe the raw data: a sample sheet,\nwhere each file comes from, checksums. Committed to Git.\n")
    Path("scripts", "README.md").write_text("# scripts\n\nYour code. Run it through Pixi tasks (`pixi task add`), with paths\nrelative to the project folder.\n")

print(
    """
Created {{ cookiecutter.project_slug }}/

Next: cd {{ cookiecutter.project_slug }} and compare the folders with your sketch.
The software environment comes in Part 3: pixi init.
"""
)
if license_choice not in files:
    print("No LICENSE file was added. Choose a licence before you share the project.")
