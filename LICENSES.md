# Which licence covers what

| Material | Licence | File |
|----------|---------|------|
| Code: scripts, Pixi manifests and tasks, the example project (`ltee-project/`), the checkpoints, the Cookiecutter template (`template/`), tests, GitHub Actions workflows, code blocks in the tutorial pages | MIT | [`LICENSE`](LICENSE) |
| Text and slides: tutorial pages, slide decks (HTML and PDF), figures we made ourselves, the OBiWoW README | Creative Commons Attribution 4.0 International (CC BY 4.0) | [`LICENSE-CC-BY-4.0.txt`](LICENSE-CC-BY-4.0.txt) |

## Material from others

Parts of this workshop are adapted from other open material. Those parts keep
their original licence and credit. The site's
[Sources and credits](pages/credits.qmd) page lists every source (authors,
link, licence, version), and each adapted page or deck lists its sources in
its front matter (`sources:`); decks end with a Sources slide.

- Data Carpentry, *Wrangling Genomics* (CC BY 4.0): the variant-calling steps
  and options in `ltee-project/scripts/run_variant_calling.sh` and the sample
  information in `metadata/samples.tsv`.
- The Carpentries Incubator, *Introduction to Pixi* (CC BY 4.0), and NBIS,
  *Tools for Reproducible Research* (CC BY 4.0): ideas and text in the Pixi
  and setup pages, through the CBIO7501 course.
- CBIO7501, *The Art of Reproducible Research* (same author; text CC BY 4.0,
  code MIT, <https://github.com/khan-lab/cbio7501-f26>): site theme, lesson
  text, the example project scripts, the template and the tutorial test runner.
- Fonts in `assets/fonts/` (Inter, JetBrains Mono): SIL Open Font License 1.1;
  the licence texts are next to them.

No third-party images are included.

## Data

The data is not stored in this repository. It is downloaded from its source:
the Data Carpentry *E. coli* LTEE subset on figshare
(<https://doi.org/10.6084/m9.figshare.7726454>, CC0) and the *E. coli* REL606
reference genome from NCBI (GenBank CP000819.1).

## How to attribute

"Reproducible Genomics Research with Pixi, Aziz Khan and contributors, OBiWoW
2026, <https://github.com/khan-lab/obiwow26-pixi-workshop>", with the
licence (CC BY 4.0 for text and slides, MIT for code) and what you changed.
