# prolfquarticle2023

[![R-CMD-check](https://github.com/prolfqua/prolfquarticle2023/actions/workflows/R-CMD-check.yml/badge.svg)](https://github.com/prolfqua/prolfquarticle2023/actions/workflows/R-CMD-check.yml)
[![lint](https://github.com/prolfqua/prolfquarticle2023/actions/workflows/lint.yaml/badge.svg)](https://github.com/prolfqua/prolfquarticle2023/actions/workflows/lint.yaml)

Reproduction materials for [Wolski et al., *Journal of Proteome Research* (2023)](https://doi.org/10.1021/acs.jproteome.2c00441), moved with their history from [prolfquabenchmark](https://github.com/prolfqua/prolfquabenchmark).

## Render the article

From a checkout, install the rendering packages listed in [DESCRIPTION](DESCRIPTION) and make Pandoc and LaTeX available. Then run:

```sh
make paper
make supplement
```

The build renders [paper.Rmd](inst/article/paper.Rmd) to `paper.pdf` and [the supplement](inst/article/prolfqua_supplement.Rmd) to `prolfqua_supplement.pdf` and `prolfqua_supplement.html`. Both targets install `prolfqua` 1.5.0 into the checkout's `lib/` on first use. That release provides the `Benchmark` class used by the saved results.

The supplement uses the [2023 benchmark snapshots](https://github.com/prolfqua/prolfquabenchmark/tree/eae09be6cc9f20d24edcb4ef68340e85f8998d22/inst/Benchresults), the two-factor yeast example from `prolfqua` 1.0.0, and plotting data derived from the original IonStar MaxQuant data (PXD003881). The supplement includes the code used to prepare the IonStar plotting data. The SIB and poster sources are archived alongside the paper.

## Install the materials

```sh
make install
```

```r
system.file("article", package = "prolfquarticle2023", mustWork = TRUE)
citation("prolfquarticle2023")
```

Run `make check` and `make lint` for package development.

## Licensing

The original code uses the [MIT license](LICENSE.md). The published article is available under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). See [NOTICE](inst/article/NOTICE) for attribution and the separate citation-style license.

By contributing to this project, you agree to abide by the [Contributor Code of Conduct](https://ropensci.org/code-of-conduct/).
