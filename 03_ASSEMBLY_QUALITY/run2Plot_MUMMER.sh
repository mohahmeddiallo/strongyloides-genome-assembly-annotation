#!/usr/bin/bash

: "${REFERENCE_GENOME:?Set REFERENCE_GENOME to the reference genome FASTA}"

# Ensure MUMmer and ps2pdf are available on PATH. Load site-specific modules
# in the job environment before running this script if needed.
for ASSEMBLY in ../*p_ctg.fa; do
sample=$(cut -d'.' -f1,2 <<< $(basename $ASSEMBLY))

#blastn -query $ASSEMBLY \
#	-subject "$REFERENCE_GENOME" \
#	-outfmt 6 -out "$sample"_blast.tab -task blastn
	
#blastn -query $ASSEMBLY \
#	-subject "$REFERENCE_GENOME" \
#	-outfmt 6 -out "$sample"_megablast.tab -task megablast
	
#blastn -query $ASSEMBLY \
#	-subject "$REFERENCE_GENOME" \
#	-outfmt 6 -out "$sample"_dc_megablast.tab -task dc_megablast

#mummer -mum -b -c "$REFERENCE_GENOME" \
#	$ASSEMBLY > "$sample".mums

#mummerplot --png --prefix="$sample" "$sample".mums

#nucmer --maxgap=500 --mincluster=100 -p="$sample"_nucmer "$REFERENCE_GENOME" "$ASSEMBLY"
	
show-coords -r "$sample"_nucmer.delta > "$sample"_nucmer.coords

delta-filter -q -r "$sample"_nucmer.delta > "$sample"_nucmer.filter

show-snps -Clr "$sample"_nucmer.filter > "$sample"_nucmer.snps

mummerplot --png "$sample"_nucmer.filter \
	-R "$REFERENCE_GENOME" \
	-Q $ASSEMBLY --prefix="$sample"_nucmer
 
mummerplot --postscript "$sample"_nucmer.filter \
        -R "$REFERENCE_GENOME" \
        -Q $ASSEMBLY --prefix="$sample"_nucmer

mummerplot -c "$sample"_nucmer.filter \
        -R "$REFERENCE_GENOME" \
        -Q $ASSEMBLY --prefix="$sample"_delta_cov

mummerplot --postscript -c "$sample"_nucmer.filter \
        -R "$REFERENCE_GENOME" \
        -Q $ASSEMBLY --prefix="$sample"_delta_cov

ps2pdf "$sample"_nucmer.ps
ps2pdf "$sample"_delta_cov.ps

done
