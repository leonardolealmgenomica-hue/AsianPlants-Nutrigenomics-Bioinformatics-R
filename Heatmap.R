###############################################################################
# INSTALL REQUIRED PACKAGES (if needed)
# install.packages("pheatmap")
# install.packages("RColorBrewer")

library(pheatmap)
library(RColorBrewer)

###############################################################################
# EXAMPLE DATA: Combining Rutin & Chlorogenic Acid Gene Interactions

# -- Rutin data (left image) --
rutin_data <- c(
  TNF   = 16,
  CASP3 = 14,
  IL6   = 12,
  BCL2  = 10,
  IL1B  = 9,
  BAX   = 7,
  CAT   = 6,
  PTGS2 = 6,
  NOS2  = 5,
  CXCL8 = 4
)

# -- Chlorogenic Acid data (right image) --
chloro_data <- c(
  PTGS2   = 15,
  TNF     = 14,
  IL6     = 13,
  COL1A1  = 11,
  IL1B    = 10,
  NOS2    = 9,
  NFE2L2  = 8,
  RELA    = 7,
  CASP3   = 6,
  BAX     = 5
)

# Union of gene names from both vectors
all_genes <- union(names(rutin_data), names(chloro_data))

# Create a combined data frame
df <- data.frame(
  Gene = all_genes,
  Rutin = sapply(all_genes, function(g) ifelse(g %in% names(rutin_data), rutin_data[g], 0)),
  Chlorogenic_Acid = sapply(all_genes, function(g) ifelse(g %in% names(chloro_data), chloro_data[g], 0)),
  stringsAsFactors = FALSE
)

# Optional: Sum column
df$Sum = df$Rutin + df$Chlorogenic_Acid

# Set row names and select numeric columns for the heatmap
row.names(df) <- df$Gene
heatmap_data <- df[, c("Rutin", "Chlorogenic_Acid", "Sum")]

###############################################################################
# 1) Create a normal Spectral gradient
spectral_gradient_normal <- colorRampPalette(brewer.pal(9, "Spectral"))(100)

# 2) Invert (reverse) the Spectral palette
spectral_gradient_inverted <- colorRampPalette(rev(brewer.pal(9, "Spectral")))(100)
###############################################################################
# PLOTTING THE HEATMAP ON SCREEN (with bigger text and pastel colors)

pheatmap(
  heatmap_data,
  scale = "none",
  cluster_rows = TRUE,
  cluster_cols = TRUE,
  display_numbers = TRUE,
  number_format = "%.1f",
  main = "Rutin vs. Chlorogenic Acid - Gene Interactions",
  color = spectral_gradient_inverted,    # Use the pastel gradient
  fontsize = 14,              # Overall font size
  fontsize_row = 12,          # Row labels font size
  fontsize_col = 12           # Column labels font size
)

###############################################################################
# EXPORT THE SAME HEATMAP TO A JPG AT 300 DPI

jpeg("Heatmap_Pastel_300dpi.jpg", width = 8, height = 8, units = "in", res = 300)
pheatmap(
  heatmap_data,
  scale = "none",
  cluster_rows = TRUE,
  cluster_cols = TRUE,
  display_numbers = TRUE,
  number_format = "%.1f",
  main = "Rutin vs. Chlorogenic Acid - Gene Interactions",
  color = spectral_gradient_inverted,
  fontsize = 16,
  fontsize_row = 14,
  fontsize_col = 14
)
dev.off()

###############################################################################
# NOTES:
# 1) Replace the example interaction counts with your real data.
# 2) "Pastel1" is a discrete palette; colorRampPalette() creates a smooth gradient.
# 3) Adjust 'fontsize', 'fontsize_row', and 'fontsize_col' to suit your needs.
# 4) Try other palettes, e.g., "Pastel2", "PuBuGn", etc., for different pastel gradients.
###############################################################################

