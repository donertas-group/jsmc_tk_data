#!/bin/bash

# Set Nextflow memory configuration
export NXF_OPTS='-Xms1g -Xmx8g'

# Create directory structure for metagenomics workflow
mkdir -p data/metagenomics_input

# Copy filtered FASTQ files to proper barcode directories
for i in {1..8}; do
    barcode=$(printf "barcode%02d" $i)
    mkdir -p data/metagenomics_input/${barcode}

    # Copy filtered FASTQ file to barcode directory
    cp data/processed/detaxizer/filter/filtered/${barcode}_longReads_filtered.fastq.gz \
       data/metagenomics_input/${barcode}/
done

# Create samplesheet for wf-metagenomics
cat > samplesheets/samplesheet_wf_metagenomics.csv << EOF
barcode,alias,type
barcode01,killifish_sample_01,test_sample
barcode02,killifish_sample_02,test_sample
barcode03,killifish_sample_03,test_sample
barcode04,killifish_sample_04,test_sample
barcode05,killifish_sample_05,test_sample
barcode06,killifish_sample_06,test_sample
barcode07,killifish_sample_07,test_sample
barcode08,killifish_sample_08,test_sample
EOF

# Run wf-metagenomics workflow (use default config)
nextflow run epi2me-labs/wf-metagenomics \
    -r v2.9.0 \
    --fastq "data/metagenomics_input" \
    --sample_sheet "samplesheets/samplesheet_wf_metagenomics.csv" \
    --classifier kraken2 \
    --out_dir "results/metagenomics" \
    --threads 12 \
    --analyse_unclassified \
    --keep_bam \
    --include_kraken2_assignments \
    -resume
