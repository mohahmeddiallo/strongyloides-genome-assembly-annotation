#!/usr/bin/bash 

# Use the current working directory, default
#SBATCH -D ./

# Use the current environment, default
#SBATCH --export=ALL

# Specifiy username
#SBATCH -J hifiasm

# Specify dtime limit
#SBATCH -t 1-12:30:00

# Request the partition
#SBATCH -p nodes

# Request the number of nodes
#SBATCH -N 1

# Request the number of cores
#SBATCH -n 40



# Source of pipeline: https://github.com/Arcadia-Science/hifi2genome

# Set these paths in the environment before submitting this job.
: "${BUSCO_SIF:?Set BUSCO_SIF to the BUSCO Singularity image}"
: "${REFERENCE_GENOME:?Set REFERENCE_GENOME to the reference genome FASTA}"
: "${REFERENCE_GFF:?Set REFERENCE_GFF to the reference annotation GFF3}"



# assemble HIFI reads [hifiasm]
# -o output; -t threads; -f0 for small genomes to disable initial bloom filters

for reads in m84105_251028*.fastq.gz; do
sample=$(cut -d'.' -f1,2,3 <<< $(basename $reads))
#hifiasm -o $sample -t40 -f0 $reads 2> "$sample".log
hifiasm -o $sample -t40 --hg-size 43m --primary -f0 $reads 2> "$sample".log

# extract primary contigs in FASTA [AWK]
awk '/^S/{print ">"$2;print $3}' "$sample".bp.p_ctg.gfa > "$sample".bp.p_ctg.fa


minimap2 -ax map-hifi -t 35 "$sample".bp.p_ctg.fa $reads > "$sample".sam # PacBio HiFi/CCS genomic5 reads (v2.19 or later)



samtools sort -@ 35 -O BAM -o "$sample".bam "$sample".sam
samtools index -@ 35 "$sample".bam


# calculate assembly completeness [BUSCO inside singularity image]
with nematode lineage
singularity exec  \
        "$BUSCO_SIF" busco \
        -i "$sample".bp.p_ctg.fa -c 36 \
        -l nematoda_odb10 -o "$sample"_buscoOutNem -m genome

# with metazoan lineage
singularity exec  \
        "$BUSCO_SIF" busco \
        -i "$sample".bp.p_ctg.fa -c 36 \
        -l metazoa_odb10 -o "$sample"_buscoOutMet -m genome

# assembly statistics
quast.py "$sample".p_ctg.fa --output-dir quast_"$sample" \
        -r "$REFERENCE_GENOME" \
	-g "$REFERENCE_GFF" \
	-t 36 \
        --eukaryote \
	--circos \
        --rna-finding

#minimap2 -ax map-hifi -t 35 "$sample".p_ctg.fa $reads > "$sample".bam

done


