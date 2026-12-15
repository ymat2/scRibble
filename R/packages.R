install.packages("pak")
pak::pak_update()

pkgs = c(
  "devtools",
  "bench",
  "BiocManager",
  "biomaRt",
  "clusterProfiler",
  "detectRUNS",
  "ggbiplot",
  "ggpubr",
  "ggtree",
  "ggvenn",
  "ggVennDiagram",
  "languageserver",
  "magick",
  "OptM",
  "org.Gg.eg.db",
  "org.Hs.eg.db",
  "org.Mm.eg.db",
  "patchwork",
  "phytools",
  "rextendr",
  "Rcpp",
  "seewave",
  "systemfonts",
  "TCC",
  "tidyverse",
  "tuneR",
  "VennDiagram",
  "writexl",
  "ymat2/grcg7br",
  "ymat2/myrrr"
)

pak::pkg_install(pkgs, upgrade = TRUE)
