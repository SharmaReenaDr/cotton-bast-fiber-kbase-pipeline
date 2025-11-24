# scripts/02_go_dot_bar_plots.R
# Example GO enrichment dot/bar plots using clusterProfiler

if (!requireNamespace("BiocManager", quietly = TRUE)) install.packages("BiocManager")
pkgs <- c("clusterProfiler", "enrichplot", "ggplot2")
for (p in pkgs) if (!requireNamespace(p, quietly = TRUE)) BiocManager::install(p, ask = FALSE)

library(clusterProfiler)
library(enrichplot)
library(ggplot2)

# ---- user input ----
# Provide a vector of significant gene identifiers compatible with your OrgDb
sig_genes <- c()  # e.g., cotton IDs; map to Arabidopsis if needed

# Example with GO BP; replace OrgDb accordingly
# ego <- enrichGO(gene = sig_genes, OrgDb = org.At.tair.db, keyType = "TAIR",
#                 ont = "BP", pAdjustMethod = "BH", pvalueCutoff = 0.01)

# dotplot(ego, showCategory = 20) + ggtitle("GO Enrichment — Dot Plot")
# ggsave("results_go_dotplot.png", width = 6, height = 5, dpi = 300)

# barplot(ego, showCategory = 20) + ggtitle("GO Enrichment — Bar Plot")
# ggsave("results_go_barplot.png", width = 6, height = 5, dpi = 300)
