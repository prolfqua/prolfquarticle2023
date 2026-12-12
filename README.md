# prolfquarticle2023

Source of the prolfqua article (J. Proteome Res. 2023) and its supplement, moved here from `inst/MyArticle` of [prolfquabenchmark](https://github.com/prolfqua/prolfquabenchmark) with its history.

Only `paper.Rmd` is built. It reads the benchmark results in `Benchresults/`: R6 `Benchmark` objects saved with prolfqua 1.5.0, which only a prolfqua with that class can read, so the build installs prolfqua 1.5.0 into `lib/`.

```bash
make paper    # installs prolfqua v.1.5.0 into lib/ on first use, renders paper.pdf
```

The other packages (BiocStyle, bookdown, kableExtra, ggplot2, ...) and a LaTeX installation come from the normal library and system. The supplement, SIB and poster Rmds are kept as they are and not built.
