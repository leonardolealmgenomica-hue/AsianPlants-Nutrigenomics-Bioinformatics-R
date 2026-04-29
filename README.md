# Yinchenhao Integrative Bioinformatics Analysis (WJH) 🍵🧪

A professional bioinformatics visualization project analyzing the molecular mechanisms of **Yinchenhao** (Traditional Chinese Medicine) in liver diseases, featuring gene-pathway-GWAS integration.

## Project Overview
This repository focuses on the functional annotation and visualization of gene expression changes induced by Yinchenhao. It integrates data from **KEGG pathways**, **Enrichr**, and **GWAS** associations to provide a comprehensive landscape of its therapeutic effects on NAFLD, inflammation, and apoptosis.

## Key Features
- **Functional Categorization:** Quantitative analysis of genes across key biological processes (Metabolism, Inflammation, Fibrosis, etc.).
- **Pathway Enrichment Visualization:**
    - High-impact **Heatmaps** with professional color palettes (JAMA style).
    - Detailed **Pie Charts** for KEGG pathway distribution (TNF signaling, Apoptosis, NAFLD).
- **GWAS Integration:** Unified perspective linking KEGG biological pathways with genome-wide association study (GWAS) hits (e.g., IBD, Chronic Inflammatory Diseases).
- **Publication-Ready Figures:** High-resolution (400 DPI) JPEG outputs with optimized labeling and transparency for scientific publishing.

## Directory Structure
- `PieChart_Rbase_genes_kegg_gwas.R`: Advanced script for integrative pie chart generation (Functional vs. KEGG vs. GWAS).
- `Heatmap.R`: Script for generating publication-quality heatmaps.
- `Unified_Gene_Frequency_Pie_SingleLine.jpg`: Final high-resolution integrative visualization.

## Requirements
- **R** (Version 4.0+)
- Key Libraries: `RColorBrewer`, `scales`, `dplyr`, `pheatmap`.

## Usage
1. Execute the visualization scripts to process the curated gene frequency datasets.
2. The scripts will automatically generate high-resolution figures in the root directory.
3. Use the unified GWAS/KEGG charts to interpret the systemic molecular impact of Yinchenhao.

## Author
- **Leal-Mercado L.**
- *Bioinformatics and Molecular Medicine Analyst*

---
*Note: This project demonstrates expertise in integrative data visualization and molecular mechanism elucidation.*
