# Reproducible Genomics Research with Pixi

**Friday 11 December 2026, 09:00–12:00 (Oslo time)**

- **Workshop website:** <https://khanlab.bio/obiwow26-pixi-workshop/>
- **Prepare before the workshop (do this at home):** <https://khanlab.bio/obiwow26-pixi-workshop/pages/00-setup.html>
- **Slides (HTML and PDF):** <https://khanlab.bio/obiwow26-pixi-workshop/pages/slides.html>
- **Code, example project and template:** <https://github.com/khan-lab/obiwow26-pixi-workshop>
- **Full course:** [The Art of Reproducible Research](https://khanlab.bio/cbio7501-f26/)
- **Data:** Data Carpentry *E. coli* LTEE subset, figshare, <https://doi.org/10.6084/m9.figshare.7726454> (CC0)

All materials live on the workshop website and in its repository; this
folder only links to them.

#### Instructors

- Aziz Khan, MBZUAI, Abu Dhabi

#### Helpers

- Shinya Yoshida, MBZUAI, Abu Dhabi
- Yusuf Maulana, MBZUAI, Abu Dhabi

## Learning objectives

After this workshop you can:

1. Create a reproducible software environment and install bioinformatics tools using Pixi.
2. Lock and recreate an environment using a Pixi lock file on another machine.
3. Run a genomics quality-control and variant-calling workflow with a single command.
4. Use Pixi to manage software environments for your own research projects, including on HPC clusters.

## Live troubleshooting session

## Software requirements

- A laptop with macOS or Linux, or Windows 10/11 with WSL2 (`bwa`, `samtools`
  and `bcftools` have no native Windows build).
- [Pixi](https://pixi.sh) (no administrator rights needed). Pixi installs
  everything else: FastQC, MultiQC, BWA, samtools, bcftools, Python.
- 10 GB of free disk space (about 7 GB used by the end).
- **Before the workshop**, follow the
  [preparation page](https://khanlab.bio/obiwow26-pixi-workshop/pages/00-setup.html):
  it downloads the software (about 470 MB) and the data (115 MB) in advance,
  because classroom Wi-Fi is slow.

## How to run the code

```bash
curl -fsSL https://pixi.sh/install.sh | sh          # install Pixi, then open a new terminal
mkdir -p ~/obiwow-pixi && cd ~/obiwow-pixi
pixi exec git clone https://github.com/khan-lab/obiwow26-pixi-workshop.git
cd obiwow26-pixi-workshop/ltee-project
pixi install --locked
pixi run all
```

`pixi run all` downloads and checks the data, runs FastQC and MultiQC,
indexes the reference, aligns and calls variants (BWA, samtools, bcftools)
and writes `results/summary.tsv` (about 2 minutes on a laptop). The
tutorial pages build the same project step by step.

## External resources

- Pixi documentation: <https://pixi.prefix.dev/latest/>
- The Carpentries Incubator, *Introduction to Pixi*: <https://carpentries-incubator.github.io/pixi-introduction/>
- Data Carpentry, *Wrangling Genomics*: <https://datacarpentry.github.io/wrangling-genomics/>
- NBIS, *Tools for Reproducible Research*: <https://nbisweden.github.io/workshop-reproducible-research/>

Text CC BY 4.0, code MIT.
