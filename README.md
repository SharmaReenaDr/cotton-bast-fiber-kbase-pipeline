# Cotton Bast Fiber — KBase Transcriptomics Pipeline

This repository hosts a **clean, KBase-only transcriptomics workflow** for cotton bast fiber analysis, plus the pipeline flowchart for presentations and documentation.

![KBase Pipeline Flowchart](docs/kbase_pipeline_flowchart.png)

## Rationale
Cotton is cultivated worldwide, yet **stems/stalks (largest biomass) remain underutilized** and are often burned or discarded, contributing to environmental pollution.  
We aim to **decode the molecular programs of cotton bast fiber formation** so that stalk fibers can be valorized like other bast fiber crops (jute, flax, hemp).

## Dataset & Context
- Inputs: RNA-Seq FASTQ from distinct cell layers / sample preps (CPS/peel–scrape and LMD).
- Platform: **KBase** for QC, alignment, assembly, and differential expression; **RStudio** for visualization.
- Outputs: DESeq2 tables containing `log2FoldChange`, `pvalue`, `padj (FDR)`, and normalized expression metrics (RPKM/FPKM/TPM as configured).

## KBase Workflow (single-track)
1. **FASTQC** — quality control of reads.  
2. **HISAT2** — alignment to *Gossypium hirsutum* reference.  
3. **StringTie** — transcript assembly / abundance estimation.  
4. **DESeq2** — differential expression (DEG tables: `log2FoldChange`, `lfcSE`, `pvalue`, `padj`).  
5. **Export CSV/TSV** — filtered DE results for downstream visualization.  

See the diagram above (`docs/kbase_pipeline_flowchart.png`).

## R Visualization (starter)
Use the scripts in `scripts/` to:
- Generate **bar plots** (DEG counts) and **volcano plots**.
- Perform **GO enrichment** and draw **dot/bar plots**.

### R packages
`tidyverse`, `DESeq2`, `ggplot2`, `ggrepel`, `pheatmap` or `ComplexHeatmap`,  
`clusterProfiler`, `enrichplot`, `org.At.tair.db` or cotton annotation equivalent, `UpSetR` or `ComplexUpset`.

> **Filtering example:** `padj <= 0.01` and `abs(log2FC) >= 2` (adjust to your threshold).

## Quick Start
```bash
# clone
git clone https://github.com/<your-username>/cotton-bast-fiber-kbase-pipeline.git
cd cotton-bast-fiber-kbase-pipeline

# open R and run:
# install.packages(c("tidyverse","ggplot2","ggrepel","pheatmap"))
# if needed: BiocManager::install(c("DESeq2","clusterProfiler","enrichplot"))
```

## Repository Layout
```
cotton-bast-fiber-kbase-pipeline/
├── docs/
│   └── kbase_pipeline_flowchart.png
├── scripts/
│   ├── 01_filter_and_counts.R
│   └── 02_go_dot_bar_plots.R
├── data/                 # place CSV/TSV outputs from KBase here
├── notebooks/            # optional Rmarkdown/Quarto analysis
├── .github/workflows/    # CI (R CMD check / lint) placeholder
├── LICENSE
└── README.md
```

## License
MIT — see `LICENSE`.

---

**Contact:** Dr. Reena Sharma (UNT BioDiscovery Institute)  
_Last generated: 2025-11-24_
