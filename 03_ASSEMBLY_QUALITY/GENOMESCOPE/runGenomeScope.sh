#!/usr/bin/bash

mkdir -p tmp
GENOMESCOPE_R=${GENOMESCOPE_R:-genomescope.R}
for reads in *.fastq.gz; do
sample=$(cut -d'.' -f1,2 <<< $reads)
# Run genomescope
# kmc -k21 -t10 -m64 -ci1 -cs10000 -f $reads $sample tmp/ &&
kmc_tools transform $sample histogram "$sample".histo -cx10000 && 
"$GENOMESCOPE_R" -i "$sample".histo -o "$sample"_outDir -k 21
done
