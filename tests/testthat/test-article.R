test_that("the installed package contains the paper and its inputs", {
  files <- c(
    "paper.Rmd",
    "prolfqua.bib",
    "NOTICE",
    "Benchresults/20260223/allBenchmarks.RDS",
    "Benchresults/MSFragger_medpol_benchmark.RDS",
    "Benchresults/benchmark_medpolish_proDA.RDS",
    "Benchresults/benchmark_msqrob.RDS",
    "Benchresults/benchmark_msstats.RDS",
    "graphics/ContrastClassesUML_LARGE.png",
    "graphics/LFQData_UML_LARGE.png",
    "graphics/hexStickerProlfqua.png"
  )

  paths <- system.file("article", files, package = "prolfquarticle2023")
  expect_length(paths, length(files))
  expect_true(all(file.exists(paths)))
})

test_that("the installed package contains the supplement and its inputs", {
  files <- c(
    "prolfqua_supplement.Rmd",
    "allBenchmarks.RDS",
    "author-info-blocks.lua",
    "scholarly-metadata.lua",
    "Benchresults/CPTAC_Benchmark.RDS",
    "Benchresults/FragPipev14_comb_MSStats.RDS",
    "Benchresults/FragPipev14_comb_prot.RDS",
    "Benchresults/IonStar_missingness.RDS",
    "Benchresults/Yeast2Factor.RDS",
    "graphics/codeSnippet1TabCompletion.png",
    "graphics/hexstrickerPRL2.png",
    "graphics/prolfqua-toc.png"
  )

  paths <- system.file("article", files, package = "prolfquarticle2023")
  expect_length(paths, length(files))
  expect_true(all(file.exists(paths)))
})
