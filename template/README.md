# Project template (Cookiecutter)

A small [Cookiecutter](https://cookiecutter.readthedocs.io/) template for a
reproducible analysis project, used in Part 2 of the workshop. Trimmed from
the CBIO7501 course template
(<https://github.com/khan-lab/cbio7501-f26/tree/main/templates/cookiecutter-repro-project>):
no CITATION.cff, containers, workflow managers, notebooks or reports, and an
option to add the workshop's LTEE scripts and sample sheet.

## Use it

You need [Pixi](https://pixi.sh). From the folder that contains the workshop
repository (`~/obiwow-pixi` in the workshop):

```bash
pixi exec cookiecutter obiwow26-pixi-workshop/template
```

Without a local copy, Cookiecutter can fetch it from GitHub (it needs Git,
which `--spec git` provides):

```bash
pixi exec --spec cookiecutter --spec git -- cookiecutter gh:khan-lab/obiwow26-pixi-workshop --directory template
```

Answer the questions (Enter keeps the default in brackets). You get:

```
ltee-project/
├── README.md          what the project is and how to reproduce it
├── LICENSE            the licence you chose
├── .gitignore         keeps data, results and environments out of Git
├── data/raw/          raw data: downloaded by a script, read-only
├── data/processed/    data made from raw data by code
├── metadata/          sample sheet, sources, checksums
├── scripts/           code
└── results/           everything the analysis produces (rebuilt)
```

`include_ltee_example = yes` (the default) adds the workshop's scripts and
sample sheet; answer `no` for your own projects. The Pixi files come later,
with `pixi init`.

## Credits

Adapted from the CBIO7501 course template (MIT, Aziz Khan), which was inspired
by mkrapp/cookiecutter-reproducible-science (BSD 3-Clause) and by Noble (2009)
and Wilson et al. (2017). Licence texts in `.licenses/` come from
choosealicense.com and Creative Commons. The LTEE scripts are adapted from
Data Carpentry, *Wrangling Genomics* (CC BY 4.0). Licence of this template: MIT.
