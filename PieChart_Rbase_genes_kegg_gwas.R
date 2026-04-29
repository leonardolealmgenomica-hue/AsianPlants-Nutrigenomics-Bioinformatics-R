###############################################################################
# IMPROVED PIE CHART FOR GENE FREQUENCY BY FUNCTIONAL CATEGORY (UPDATED)

###############################################################################
# IMPROVED PIE CHART FOR GENE FREQUENCY BY FUNCTIONAL CATEGORY (UPDATED)

# Load required libraries
library(RColorBrewer)
library(scales)
library(dplyr)

# Create dataset for gene frequency by functional category (updated with 7 categories)
data <- data.frame(
  variable = c("Metabolism", "Inflammation", "Tumorigenesis", "Antioxidation", "Fibrosis", "Immune Response", "Antiviral"),
  frequency = c(8, 18, 24, 7, 4, 10, 10),
  stringsAsFactors = FALSE
)

# Print the dataset
print(data)

# Sort data in descending order (highest to lowest frequency)
data <- data[order(-data$frequency), ]

# Choose an elegant color palette with transparency
base_colors <- brewer.pal(min(12, nrow(data)), "Paired")  # Select up to 12 colors
colors <- scales::alpha(base_colors, 0.4)  # Apply transparency (alpha = 0.4)

# Calculate percentages
percentages <- round(data$frequency / sum(data$frequency) * 100, 1)

# Create vertically aligned labels
labels <- sapply(seq_along(data$variable), function(i) {
  paste0(
    data$variable[i], "\n",
    sprintf("%.1f%%", percentages[i])
  )
})

# Set up the plot with more margins to accommodate longer labels
par(mar = c(2, 2, 2, 2))

# Save plot as high-resolution JPEG
jpeg("Gene_Frequency_Pie_Updated.jpg", 
     width = 8, 
     height = 8, 
     units = "in", 
     res = 400)

# Create the pie chart
pie(
  data$frequency, 
  labels = labels, 
  col = colors,
  cex = 0.7,  # Adjust text size if needed
  radius = 0.6  # Reduce pie radius
)

# Close the graphics device
dev.off()

## PIE CHART OF KEGG PATHWAYS ACCORDING ENRCHR ##
###############################################################################
# IMPROVED PIE CHART FOR KEGG PATHWAY GENE FREQUENCY

# Load required libraries
library(RColorBrewer)
library(scales)
library(dplyr)

# Create dataset for KEGG pathway gene frequency
data <- data.frame(
  variable = c("Non-alcoholic fatty liver disease", 
               "TNF signaling pathway", 
               "Apoptosis", 
               "Hepatitis B", 
               "Lipid and atherosclerosis"),
  frequency = c(20, 17, 22, 21, 26),
  stringsAsFactors = FALSE
)

# Print the dataset
print(data)

# Sort data in descending order (highest to lowest frequency)
data <- data[order(-data$frequency), ]

# Choose an elegant color palette with transparency
base_colors <- brewer.pal(min(12, nrow(data)), "Paired")  # Select up to 12 colors
colors <- scales::alpha(base_colors, 0.4)  # Apply transparency (alpha = 0.4)

# Calculate percentages
percentages <- round(data$frequency / sum(data$frequency) * 100, 1)

# Create vertically aligned labels
labels <- sapply(seq_along(data$variable), function(i) {
  paste0(
    data$variable[i], "\n",
    sprintf("%.1f%%", percentages[i])
  )
})

# Set up the plot with more margins to accommodate longer labels
par(mar = c(2, 2, 2, 2))

# Save plot as high-resolution JPEG
jpeg("KEGG_Pathway_Gene_Frequency_Pie.jpg", 
     width = 8, 
     height = 8, 
     units = "in", 
     res = 400)

# Create the pie chart
pie(
  data$frequency, 
  labels = labels, 
  col = colors,
  cex = 0.7,  # Adjust text size if needed
  radius = 0.6  # Reduce pie radius
)

# Close the graphics device
dev.off()

#########################################################################
## PIE CHART OF KEGG AND GWAS GENE COUNT PERSPECTIVE ####
###############################################################################
# IMPROVED PIE CHART FOR UNIFIED GENE FREQUENCY CATEGORIES

# Load required libraries
library(RColorBrewer)
library(scales)
library(dplyr)

# Create dataset for unified gene frequency categories
data <- data.frame(
  variable = c("Non-alcoholic fatty liver disease (KEGG)",
               "TNF signaling pathway (KEGG)",
               "Apoptosis (KEGG)",
               "Hepatitis B (KEGG)",
               "Lipid and atherosclerosis (KEGG)",
               "PAI-1 (GWAS)",
               "Endometrial endometrioid carcinoma (GWAS)",
               "Endometrial cancer (GWAS)",
               "Chronic inflammatory diseases (GWAS)",
               "Inflammatory bowel disease (GWAS)"),
  frequency = c(21, 18, 22, 22, 29, 1, 1, 2, 4, 7),
  stringsAsFactors = FALSE
)

# Print the dataset
print(data)

# Sort data in descending order (highest to lowest frequency)
data <- data[order(-data$frequency), ]

# Choose an elegant color palette with transparency
base_colors <- brewer.pal(min(12, nrow(data)), "Paired")  # Select up to 12 colors
colors <- scales::alpha(base_colors, 0.4)  # Apply transparency (alpha = 0.4)

# Calculate percentages for labels
percentages <- round(data$frequency / sum(data$frequency) * 100, 1)

# Create vertically aligned labels
labels <- sapply(seq_along(data$variable), function(i) {
  paste0(
    data$variable[i], "\n",
    sprintf("%.1f%%", percentages[i])
  )
})

# Set up the plot with more margins to accommodate longer labels
par(mar = c(2, 2, 2, 2))

# Save plot as high-resolution JPEG
jpeg("Unified_Gene_Frequency_Pie.jpg", 
     width = 8, 
     height = 8, 
     units = "in", 
     res = 400)

# Create the pie chart
pie(
  data$frequency, 
  labels = labels, 
  col = colors,
  cex = 0.7,  # Adjust text size if needed
  radius = 0.6  # Reduce pie radius
)

# Close the graphics device
dev.off()


###############################################################################
# PIE CHART FOR UNIFIED GENE FREQUENCY CATEGORIES (SINGLE-LINE LABELS, ABBREVIATED GWAS)

# Load required libraries
library(RColorBrewer)
library(scales)
library(dplyr)

# Create dataset with KEGG pathways unchanged and GWAS terms abbreviated
data <- data.frame(
  variable = c(
    "Lipid and atherosclerosis (KEGG)",
    "Apoptosis (KEGG)",
    "Hepatitis B (KEGG)",
    "Non-alcoholic fatty liver disease (KEGG)",
    "TNF signaling pathway (KEGG)",
    "IBD (GWAS)",      # Inflammatory bowel disease
    "CID (GWAS)",      # Chronic inflammatory diseases
    "EC (GWAS)",       # Endometrial cancer
    "PAI-1 (GWAS)",    # Plasminogen activator inhibitor type 1
    "EEC (GWAS)"       # Endometrial endometrioid carcinoma
  ),
  frequency = c(29, 22, 22, 21, 18, 7, 4, 2, 1, 1),  # Example counts
  stringsAsFactors = FALSE
)

# Print the dataset
print(data)

# Choose an elegant color palette with transparency
base_colors <- brewer.pal(min(12, nrow(data)), "Paired")  # Up to 12 colors
colors <- alpha(base_colors, 0.4)  # Apply transparency (alpha=0.4)

# Calculate percentages for labels
percentages <- round(data$frequency / sum(data$frequency) * 100, 1)

# Create single-line labels (no line breaks)
labels <- sapply(seq_along(data$variable), function(i) {
  paste0(
    data$variable[i], " (",
    sprintf("%.1f%%", percentages[i]), ")"
  )
})

# Adjust margins to accommodate longer labels: (bottom, left, top, right)
par(mar = c(4, 4, 4, 8))

# Save plot as high-resolution JPEG
jpeg("Unified_Gene_Frequency_Pie_SingleLine.jpg", 
     width = 8, 
     height = 8, 
     units = "in", 
     res = 400)

# Create the pie chart with adjusted parameters
pie(
  data$frequency, 
  labels = labels, 
  col = colors,
  cex = 0.6,           # Adjust text size
  radius = 0.7,        # Pie size
  labeldistance = 1.2  # Push labels outward to reduce overlap
)

# Close the graphics device
dev.off()
