#!/bin/bash

# Set Nextflow memory configuration
export NXF_OPTS='-Xms1g -Xmx8g'

# Create samplesheet for detaxizer with all 8 barcodes
mkdir -p samplesheets
cat > samplesheets/samplesheet_detaxizer.csv << EOF
sample,short_reads_fastq_1,short_reads_fastq_2,long_reads_fastq_1
barcode01,,,$PWD/data/processed/merged_fastq/barcode01/barcode01.fastq.gz
barcode02,,,$PWD/data/processed/merged_fastq/barcode02/barcode02.fastq.gz
barcode03,,,$PWD/data/processed/merged_fastq/barcode03/barcode03.fastq.gz
barcode04,,,$PWD/data/processed/merged_fastq/barcode04/barcode04.fastq.gz
barcode05,,,$PWD/data/processed/merged_fastq/barcode05/barcode05.fastq.gz
barcode06,,,$PWD/data/processed/merged_fastq/barcode06/barcode06.fastq.gz
barcode07,,,$PWD/data/processed/merged_fastq/barcode07/barcode07.fastq.gz
barcode08,,,$PWD/data/processed/merged_fastq/barcode08/barcode08.fastq.gz
EOF

# Download NFU reference genome (already exists)
# mkdir -p data/reference
# wget -O data/reference/GCF_043380555.1_NfurGRZ-RIMD1_genomic.fna.gz "https://ftp.ncbi.nlm.nih.gov/genomes/all/GCF/043/380/555/GCF_043380555.1_NfurGRZ-RIMD1/GCF_043380555.1_NfurGRZ-RIMD1_genomic.fna.gz"

# Run detaxizer with BBDuk classification using killifish reference
nextflow run nf-core/detaxizer \
-profile docker \
-c nextflow.config \
--input ./samplesheets/samplesheet_detaxizer.csv \
--outdir ./data/processed/detaxizer \
--classification_bbduk \
--fasta_bbduk "./data/reference/GCF_043380555.1_NfurGRZ-RIMD1_genomic.fna.gz" \
-resume
