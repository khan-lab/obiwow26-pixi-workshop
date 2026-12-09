# Checkpoints

The participant's `ltee-project` at the end of Parts 2, 3 and 4, for anyone
who falls behind. How to use them: the site's
[Catch up](https://khanlab.bio/obiwow26-pixi-workshop/pages/checkpoints.html) page.

| Folder | State | Made from the end of |
|--------|-------|----------------------|
| `part2/ltee-project` | The Cookiecutter template's output (no Pixi files yet) | `pages/02-organise.qmd` |
| `part3/ltee-project` | Python, samtools 1.25 and BWA locked for four platforms; a `download` task | `pages/03-pixi.qmd` |
| `part4/ltee-project` | The finished workflow: `pixi run all` | `pages/04-workflow.qmd` |

They are not written by hand: `tests/make_checkpoints.sh` runs the tutorial
pages in a clean home folder and copies the project after each part, without
`.pixi/`, data or results. `pixi run test-pipeline` checks that each one
installs from its lock file, and that `part4` gives the expected
`results/summary.tsv`.
