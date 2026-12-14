# Strongyloides genome assembly and annotation workflows

This repository contains the scripts and notes for assembling and annotating
Strongyloides genome assemblies. It groups the assembly, contamination review,
assembly quality assessment, repeat masking, and BRAKER annotation steps that
feed into one another.

## Contents

- `01_HIFIASM_ASSEMLY/` — Hifiasm assembly, read mapping, BUSCO, and QUAST
  commands (`hifiasmRun_Stats.sh`).
- `02_BLOBTOOLS/` — BLAST preparation, BlobTools creation, and assembly
  filtering scripts and notes.
- `03_ASSEMBLY_QUALITY/` — GenomeScope, Merqury, Smudgeplot, and MUMmer scripts.
- `04_ASSEMBLY_ORDERING/` — notes for the manual contig reordering step with
  Mauve.
- `05_BRAKER3_ANNOTATION/` — repeat masking and BRAKER3 scripts.

## Inputs and outputs

The scripts expect sequencing reads, assemblies, reference genome and
annotation files, protein and RNA-seq evidence, and tool-specific databases.
Those data are not included in this repository. Scripts write large intermediate
and final results in their working directories; use a separate data directory
and avoid committing generated results.

Several scripts still use dataset-specific sample names and relative input
layouts. Run each script from the working directory it expects, and review its
sample patterns before using another dataset. Former machine-specific tool and
reference paths are now supplied through environment variables where needed:

- `BUSCO_SIF`, `REFERENCE_GENOME`, and `REFERENCE_GFF` for the assembly script.
- `BLAST_DB` for `02_BLOBTOOLS/runBlast.sh` and `TAXDUMP_DIR` for
  `02_BLOBTOOLS/createBlob.sh`.
- `GENOMESCOPE_R` (optional; defaults to `genomescope.R`) for GenomeScope.
- `REFERENCE_GENOME` for the MUMmer plotting script.
- `EDTA_UTIL_DIR` (directory containing `make_masked.pl`) for repeat masking.
- `BRAKER_SIF` for the BRAKER3 Singularity image.

Export the relevant variable before running the corresponding script. Tool
executables must also be installed and available on `PATH`, or loaded using the
site's environment module system.

## Software and environment

The workflows invoke Hifiasm, minimap2, samtools, BUSCO, QUAST, BlobTools,
BLAST+, KMC/KMC tools, GenomeScope, Merqury/Meryl, Smudgeplot, MUMmer, Mauve,
EDTA, and BRAKER3. Some steps use Singularity images and cluster modules.
Versions and installation details are not fully pinned in the existing scripts;
record the versions and environment used for each run when reproducing results.

## Running

These are stage scripts rather than a single end-to-end workflow. Start with
assembly, review and filter the assembly with BlobTools, assess assembly quality,
then run repeat masking and BRAKER annotation as appropriate. The ordering step
is manual and is described in `04_ASSEMBLY_ORDERING/README`.

Check every input path, sample glob, resource request, and output location before
submitting a job. In particular, confirm which assembly filename is passed to
QUAST and that the reference genome and annotation are available.

## Repository notes

This repository contains workflow code and documentation only. Do not commit
sequencing reads, genome assemblies, annotation evidence, databases, credentials,
or large run outputs. Add a data manifest or download/accession instructions when
these can be shared publicly.
