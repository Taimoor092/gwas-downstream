#!/bin/bash

# Configuration
SUMSTATS="data/raw/gwas_summary_stats.txt"
REF_PANEL="data/reference/1kg_eur_chr" # 1000 Genomes reference
OUT_DIR="results/clumping"

mkdir -p $OUT_DIR

echo "Starting LD Clumping..."

# PLINK Clumping
# --clump-p1: Significance threshold for index SNPs
# --clump-r2: LD threshold
# --clump-kb: Physical distance threshold
plink --bfile $REF_PANEL \
      --clump $SUMSTATS \
      --clump-field P \
      --clump-snp-field SNP \
      --clump-p1 5e-8 \
      --clump-p2 1e-5 \
      --clump-r2 0.2 \
      --clump-kb 250 \
      --out $OUT_DIR/gwas_clumped

echo "Clumping complete. Independent loci saved to $OUT_DIR."
