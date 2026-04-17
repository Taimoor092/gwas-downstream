library(qqman)
library(ggplot2)
library(data.table)

# Load summary statistics
gwas_data <- fread("data/raw/gwas_summary_stats.txt")

# 1. Manhattan Plot
png("results/figures/manhattan_plot.png", width = 800, height = 600)
manhattan(gwas_data, 
          chr = "CHR", bp = "BP", p = "P", snp = "SNP",
          main = "GWAS Results: Manhattan Plot",
          col = c("blue4", "orange3"), 
          suggestiveline = -log10(1e-5), 
          genomewideline = -log10(5e-8))
dev.off()

# 2. QQ Plot (To check for inflation/lambda)
png("results/figures/qq_plot.png", width = 600, height = 600)
qq(gwas_data$P, main = "Q-Q Plot of GWAS p-values")
dev.off()

# 3. Calculate Genomic Inflation Factor (Lambda)
p_scores <- gwas_data$P
chisq <- qchisq(1 - p_scores, 1)
lambda <- median(chisq) / qchisq(0.5, 1)
print(paste("Genomic Inflation (Lambda):", round(lambda, 3)))
