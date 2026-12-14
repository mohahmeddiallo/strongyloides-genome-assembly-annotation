#!/usr/bin/bash





# Generating hits file from the assembly by blasting against NCBI nt database
: "${BLAST_DB:?Set BLAST_DB to the BLAST database prefix (for example, /path/to/nt)}"

for ASSEMBLY in fasta/m84105_260204_180722_s3.204117_03*.fa; do
SAMPLE=$(cut -f1,2,3 -d'.'  <<< $(basename $ASSEMBLY))
blastn \
 -query $ASSEMBLY \
 -db "$BLAST_DB" \
 -outfmt '6 qseqid staxids bitscore std' \
 -max_target_seqs 10 \
 -max_hsps 1 \
 -evalue 1e-25 \
 -num_threads 12 \
 -out blast/"$SAMPLE"_blast.out
done

 
#blobtools create -i $ASSEMBLY -t hitsfile -b mappedreads -o S_ratti

#blobtools plot -i S_ratti -r order --format pdf 

#blobtools covplot -i S_ratti -c mappedreads

#blobtools view -i S_ratti -r order
