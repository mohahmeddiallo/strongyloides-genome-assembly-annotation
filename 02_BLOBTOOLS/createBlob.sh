#!/usr/bin/env bash
set -euo pipefail

: "${TAXDUMP_DIR:?Set TAXDUMP_DIR to the directory containing the NCBI taxonomy dump}"

blobtools create --fasta ../fasta/m84105_241023_124814_s4.202197_1.7_7.bp.p_ctg.fa --meta m84105_241023_124814_s4.202197_1.7_7.yaml ./m84105_241023_124814_s4.202197_1.7_7.blobdir
blobtools add --cov /pub57/mahmed/BLOBTOOLS/precomputed/mapped/m84105_241023_124814_s4.202197_1.7_7_sorted.bam --threads 16 ./m84105_241023_124814_s4.202197_1.7_7.blobdir
blobtools add --hits ../blast/m84105_241023_124814_s4.202197_1_blast.out --taxrule bestsumorder --taxdump "$TAXDUMP_DIR" m84105_241023_124814_s4.202197_1.7_7.blobdir
