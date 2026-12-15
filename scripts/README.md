This folder contains the scripts for this project.

The script 01-ncbi-downloading.sh contains a line to specify high/med/low quality assemblies to be downloaded, and when run, it downloads the corresponding set of genomes and their annotations to their designated subfolder in ../ncbi-genomes/. My thought process can be found in the ### Downloading genomes from NCBI ### section in notebook-log.md. This should be run in this folder.

The script 02-combining-round-1-illumina-reads.sh takes no arguments and should be copied over to and run in the folder containing sequencing run folders for my first round of Illumina sequencing (UWBC's order M011976 folder in ResearchDrive). It combines reads from different runs into a single pair of files for each sample, preserving the R1 and R2 directions.
