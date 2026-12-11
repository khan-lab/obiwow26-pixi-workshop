# Reproducible Genomics Research with Pixi

> #### A hands-on workshop at the [Oslo Bioinformatics Workshop Week (OBiWoW)](https://github.com/OBIWOW/OBiWoW-2026) 2026, Norway

Friday 11 December 2026, 09:00 to 12:00 (Oslo time).

**Instructor**: Aziz Khan (MBZUAI).

**Helpers**: Shinya Yoshida and Yusuf Maulana (MBZUAI).

**Workshop website:** <https://khanlab.bio/obiwow26-pixi-workshop/>

## About

Reproducible computational research depends not only on code and data, but
also on the software and its versions. Software updates can change results
or break previously working analyses, even when the code and data remain
unchanged. This hands-on workshop introduces [Pixi](https://pixi.sh), an
open-source package manager that provides access to the same software
ecosystem as Conda while making computational environments easier to create,
share and reproduce. Pixi records the exact versions of software and
dependencies within the project, so an environment can be reliably recreated
by collaborators, reviewers or the original researcher, even years later.
Participants work with a subset of real data from the *E. coli* Long-Term
Evolution Experiment (LTEE), which has tracked bacterial evolution in the
laboratory since 1988. They create a project, install bioinformatics tools,
and generate a reproducible software environment. They then run a complete
quality-control and variant-calling workflow with a single command and
verify that the analysis runs on a different machine.

## Learning outcomes

After this workshop you can:

1. Create a reproducible software environment and install bioinformatics tools using Pixi.
2. Lock and recreate an environment using a Pixi lock file on another machine.
3. Run a genomics quality-control and variant-calling workflow with a single command.
4. Use Pixi to manage software environments for your own research projects, including on HPC clusters.

## Run the example analysis

Linux or macOS (Windows: WSL2), with [Pixi](https://pixi.sh) installed:

```bash
cd ltee-project
pixi install --locked
pixi run all
```

See [`ltee-project/README.md`](ltee-project/README.md) for what it does and
the expected results.

## What is in this repository

| Path | Content |
|------|---------|
| `index.qmd`, `pages/`, `slides/` | The website: tutorial pages and slide decks (Quarto) |
| `pages/bash.qmd`, `pages/ltee-project.qmd` | Extras: Bash 101 and a walk through the LTEE project and its pipeline |
| `cheatsheets/` | Cheat sheets: Pixi, Bash, project organisation |
| `ltee-project/` | The finished example project: Pixi manifest and lock file, scripts, sample sheet, checksums |
| `template/` | Cookiecutter template that participants use in Part 2 |
| `checkpoints/` | The participant's project after Parts 2, 3 and 4, to catch up (made by running the tutorial pages) |
| `tests/` | Pipeline, container and tutorial tests |
| `obiwow-readme/` | README for the workshop folder in the OBiWoW-2026 repository |
| `docs/BUILD_LOG.md` | How this was built and tested, and every assumption |

## Build the website

```bash
pixi run render        # _site/: pages, HTML slides, PDF slides
pixi run preview       # live preview
pixi run check-links   # internal links
pixi run test-pipeline # the example project and the checkpoints, from clean copies
pixi run all           # all of the above
```

Tests of the tutorial pages themselves (they run every command a page asks
participants to run, in a clean home folder):

```bash
pixi run test-tutorials                          # this machine, all pages, about 10 minutes
bash tests/test_tutorials_in_container.sh        # fresh Ubuntu 24.04 container (Docker)
pixi run bash tests/make_checkpoints.sh          # remake checkpoints/ (runs pages 00 to 04)
```

GitHub Actions (`.github/workflows/site.yml`) runs `pixi run render` and the
link check, and deploys `_site/` to GitHub Pages.

**Full course on reproducibility:** [The Art of Reproducible Research](https://khanlab.bio/cbio7501-f26/) ([repository](https://github.com/khan-lab/cbio7501-f26))


## Licence

Code MIT, text and slides CC BY 4.0; see [`LICENSES.md`](LICENSES.md).
Adapted from Data Carpentry, The Carpentries Incubator and NBIS material:
see the site's *Sources and credits* page.
