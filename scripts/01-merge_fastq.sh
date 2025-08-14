for i in {1..8}; do
  mkdir -p "data/processed/merged_fastq/barcode0$i" &&
  cat "./data/raw/JSMC/fastq_pass/barcode0$i/"*.fastq.gz > "./data/processed/merged_fastq/barcode0$i/barcode0$i.fastq.gz"
done
