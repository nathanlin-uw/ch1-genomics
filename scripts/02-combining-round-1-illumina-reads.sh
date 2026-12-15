#!/bin/bash

# This script is meant to be copied into and run from the directory containing the round 1 Illumina sequencing runs.
# Check if we have access to one of the sequencing run folders, and abort if we do not
if ! [[ -d 20261113_LH00283_0413_B23NNTGLT3 ]]; then
	echo "I should be in the M011976 folder in ResearchDrive, containing the three sequencing runs for round 1!"
	exit 1
fi

# Make the combined-reads/ folder, if it doesn't exist
mkdir combined-reads

echo "Combining files... This will take a while."

# R1 for NL20260831-2 (Dermacentor similis)
cat 20261113_LH00283_0413_B23NNTGLT3/NL20260831-2_S214_L001_R1_001.fastq.gz 20261125_LH00283_0419_B25GYGVLT4/NL20260831-2_S59_L004_R1_001.fastq.gz > combined-reads/NL20260831-2_D-sim_R1.fastq.gz
# R2 for NL20260831-2 (Dermacentor similis)
cat 20261113_LH00283_0413_B23NNTGLT3/NL20260831-2_S214_L001_R2_001.fastq.gz 20261125_LH00283_0419_B25GYGVLT4/NL20260831-2_S59_L004_R2_001.fastq.gz > combined-reads/NL20260831-2_D-sim_R2.fastq.gz

echo "Finished D. similis!"

# R1 for NL20260831-5 (Ixodes spinipalpis)
cat 20261113_LH00283_0413_B23NNTGLT3/NL20260831-5_S215_L001_R1_001.fastq.gz 20261119_LH00283_0415_B23TJLJLT3/NL20260831-5_S122_L005_R1_001.fastq.gz 20261125_LH00283_0419_B25GYGVLT4/NL20260831-5_S60_L004_R1_001.fastq.gz > combined-reads/NL20260831-5_I-spi_R1.fastq.gz
# R2 for NL20260831-5 (Ixodes spinipalpis)
cat 20261113_LH00283_0413_B23NNTGLT3/NL20260831-5_S215_L001_R2_001.fastq.gz 20261119_LH00283_0415_B23TJLJLT3/NL20260831-5_S122_L005_R2_001.fastq.gz 20261125_LH00283_0419_B25GYGVLT4/NL20260831-5_S60_L004_R2_001.fastq.gz > combined-reads/NL20260831-5_I-spi_R2.fastq.gz

echo "Finished I. spinipalpis!"

# R1 for NL20260831-6 (Ixodes angustus)
cat 20261113_LH00283_0413_B23NNTGLT3/NL20260831-6_S216_L001_R1_001.fastq.gz 20261125_LH00283_0419_B25GYGVLT4/NL20260831-6_S61_L004_R1_001.fastq.gz > combined-reads/NL20260831-6_I-ang_R1.fastq.gz
# R2 for NL20260831-6 (Ixodes angustus)
cat 20261113_LH00283_0413_B23NNTGLT3/NL20260831-6_S216_L001_R2_001.fastq.gz 20261125_LH00283_0419_B25GYGVLT4/NL20260831-6_S61_L004_R2_001.fastq.gz > combined-reads/NL20260831-6_I-ang_R2.fastq.gz

echo "Finished I. angustus!"

# R1 for NL20260831-7 (Haemaphysalis vespertina)
cat 20261113_LH00283_0413_B23NNTGLT3/NL20260831-7_S217_L001_R1_001.fastq.gz 20261125_LH00283_0419_B25GYGVLT4/NL20260831-7_S62_L004_R1_001.fastq.gz > combined-reads/NL20260831-7_H-ves_R1.fastq.gz
# R2 for NL20260831-7 (Haemaphysalis vespertina)
cat 20261113_LH00283_0413_B23NNTGLT3/NL20260831-7_S217_L001_R2_001.fastq.gz 20261125_LH00283_0419_B25GYGVLT4/NL20260831-7_S62_L004_R2_001.fastq.gz > combined-reads/NL20260831-7_H-ves_R2.fastq.gz

echo "Finished H. vespertina!"

# R1 for NL20260831-8 (Ixodes keiransi)
cat 20261113_LH00283_0413_B23NNTGLT3/NL20260831-8_S218_L001_R1_001.fastq.gz 20261125_LH00283_0419_B25GYGVLT4/NL20260831-8_S63_L004_R1_001.fastq.gz > combined-reads/NL20260831-8_I-kei_R1.fastq.gz
# R2 for NL20260831-8 (Ixodes keiransi)
cat 20261113_LH00283_0413_B23NNTGLT3/NL20260831-8_S218_L001_R2_001.fastq.gz 20261125_LH00283_0419_B25GYGVLT4/NL20260831-8_S63_L004_R2_001.fastq.gz > combined-reads/NL20260831-8_I-kei_R2.fastq.gz

echo "Finished I. keiransi!"

# R1 for NL20260930-6 (Dermacentor occidentalis)
cat 20261113_LH00283_0413_B23NNTGLT3/NL20260930-6_S212_L001_R1_001.fastq.gz 20261125_LH00283_0419_B25GYGVLT4/NL20260930-6_S57_L004_R1_001.fastq.gz > combined-reads/NL20260930-6_D-occ_R1.fastq.gz
# R2 for NL20260930-6 (Dermacentor occidentalis)
cat 20261113_LH00283_0413_B23NNTGLT3/NL20260930-6_S212_L001_R2_001.fastq.gz 20261125_LH00283_0419_B25GYGVLT4/NL20260930-6_S57_L004_R2_001.fastq.gz > combined-reads/NL20260930-6_D-occ_R2.fastq.gz

echo "Finished D. occidentalis!"

# R1 for NL20260930-7 (Haemaphysalis leporispalustris)
cat 20261113_LH00283_0413_B23NNTGLT3/NL20260930-7_S213_L001_R1_001.fastq.gz 20261125_LH00283_0419_B25GYGVLT4/NL20260930-7_S58_L004_R1_001.fastq.gz > combined-reads/NL20260930-7_H-lep_R1.fastq.gz
# R2 for NL20260930-7 (Haemaphysalis leporispalustris)
cat 20261113_LH00283_0413_B23NNTGLT3/NL20260930-7_S213_L001_R2_001.fastq.gz 20261125_LH00283_0419_B25GYGVLT4/NL20260930-7_S58_L004_R2_001.fastq.gz > combined-reads/NL20260930-7_H-lep_R2.fastq.gz

echo "Finished H. leporispalustris!"
echo "All done!"
