#!/bin/zsh

for READ in ../*.fastq.gz; do
sample=$(cut -d'_' -f1 <<< $(basename $READ))
#meryl k=31 threads=10 memory=64 count output "$sample".meryl $READ
merqury.sh "$sample".meryl "$sample".fasta "$sample".merqury
done
