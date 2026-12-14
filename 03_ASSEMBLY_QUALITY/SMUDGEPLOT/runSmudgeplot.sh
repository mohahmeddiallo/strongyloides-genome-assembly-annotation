#!/usr/bin/bash

mkdir -p tmp
for reads in *.fastq.gz; do
sample=$(cut -d'.' -f1,2 <<< $reads)
# Run kmc 
kmc -k21 -t10 -m64 -ci1 -cs10000 -f $reads $sample tmp/ &&

# Run smudgeplot
L=$(smudgeplot.py cutoff "$sample".histo L)
U=$(smudgeplot.py cutoff "$sample".histo U)
kmc_tools transform $sample -ci"$L" -cx"$U" reduce "$sample"_kmcdb_L"$L"_U"$U" 
smudge_pairs "$sample"_kmcdb_L"$L"_U"$U" \
	"$sample"_kmcdb_L"$L"_U"$U"_coverages.tsv \
	"$sample"_kmcdb_L"$L"_U"$U"_pairs.tsv > "$sample"_kmcdb_L"$L"_U"$U"_familysizes.tsv
smudgeplot.py plot "$sample"_kmcdb_L"$L"_U"$U"_coverages.tsv

done
