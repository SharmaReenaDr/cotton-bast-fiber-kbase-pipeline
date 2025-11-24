# scripts/01_filter_and_counts.R
# Usage: Edit paths and thresholds below, then run in R.

library(readr)
library(dplyr)
library(ggplot2)

# ---- user input ----
deg_csv <- "data/deseq2_results.csv"  # export from KBase
padj_cutoff <- 0.01
log2fc_cutoff <- 2

# ---- load ----
deg <- read_csv(deg_csv, show_col_types = FALSE)

# Expected columns: gene, log2FoldChange, pvalue, padj, (optional) RPKM/FPKM/TPM
stopifnot(all(c("log2FoldChange","padj") %in% names(deg)))

# ---- filter ----
deg <- deg |> mutate(direction = case_when(
  log2FoldChange >= log2fc_cutoff & padj <= padj_cutoff ~ "Up",
  log2FoldChange <= -log2fc_cutoff & padj <= padj_cutoff ~ "Down",
  TRUE ~ "NS"
))

summary_df <- deg |>
  count(direction) |>
  filter(direction != "NS")

# ---- bar plot ----
p <- ggplot(summary_df, aes(x = direction, y = n, fill = direction)) +
  geom_bar(stat = "identity") +
  labs(title = "DEG Counts", x = "", y = "Number of Genes") +
  theme_minimal()

ggsave("results_deg_counts.png", p, width = 5, height = 4, dpi = 300)
print(p)
