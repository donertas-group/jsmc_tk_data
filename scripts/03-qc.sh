#!/bin/bash

# Create output directory
mkdir -p results/qc/nanoplot

# Run NanoPlot on filtered results for all 8 barcodes
for i in {1..8}; do
    barcode=$(printf "barcode%02d" $i)

    NanoPlot \
        --fastq data/processed/detaxizer/filter/filtered/${barcode}_longReads_filtered.fastq.gz \
        --outdir results/qc/nanoplot/${barcode} \
        --prefix ${barcode}_ \
        --plots kde hex dot \
        --N50 \
        --title "QC Report: ${barcode} (filtered)" \
        --threads 16
done

# Run MultiQC to aggregate all NanoPlot reports using Docker
docker run --rm \
    -v "$PWD:/data" \
    --platform=linux/amd64 \
    quay.io/biocontainers/multiqc:1.25--pyhdfd78af_0 \
    multiqc \
        --outdir /data/results/qc/multiqc \
        --title "Killifish Filtered Sequences QC Report" \
        --force \
        /data/results/qc/nanoplot/
