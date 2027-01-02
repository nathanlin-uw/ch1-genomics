#!/bin/bash

# This script is meant to be run from the scripts/ folder, and the user will specify source and destination paths relative to that. It depends on fastp, version 1.4.0, which can be installed with `conda install bioconda::fastp`. Make sure you are in the right Conda environment.

# Make sure I'm in the scripts/ folder
cd "$(dirname '${0}')"

# Specify raw read source and trimmed read destination paths here
reads_source="../data/illumina-sequencing/raw-reads/combined-reads-M011976"
reads_destination="../data/illumina-sequencing/trimmed-reads"

# Specify round 1's file names here
samples=("NL20260831-2_D-sim" "NL20260831-5_I-spi" "NL20260831-6_I-ang" "NL20260831-7_H-ves" "NL20260831-8_I-kei" "NL20260930-6_D-occ" "NL20260930-7_H-lep")

# Check if we have access to the fastp package -- if not, give an error and stop the script.
if ! command -v fastp >/dev/null 2>&1; then
        echo "Check your Conda environment! We need to be able to access the fastp command." >&2
        exit 1
fi

echo "Going through the raw reads..."

# Iterate through each sample, running fastp on each set of reads
for sample in "${samples}"; do
	fastp -i "${reads_source}/${sample}_R1.fastq.gz" -I "${reads_source}/${sample}_R2.fastq.gz" -o "${reads_destination}/${sample}_R1_trimmed.fastq.gz" -O "${reads_destination}/${sample}_R2_trimmed.fastq.gz" --trim_poly_g;
	echo "Finished ${sample}!"
done

echo "All done!"
