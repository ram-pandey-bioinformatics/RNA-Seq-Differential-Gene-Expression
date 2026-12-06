# I used these commands for my RNA-Seq project - GSE281585

# 1. Download FASTQ
# fasterq-dump SRR31307051 --split-files --outdir Data/
# gzip Data/*.fastq

# 2. Quality check
# fastqc Data/*.fastq.gz -o Results/FastQC/
# multiqc Results/FastQC/ -o Results/FastQC/

# 3. Trimming with fastp - one sample shown here, same for other 5 samples
# fastp -i Data/SRR31307051_1.fastq.gz -I Data/SRR31307051_2.fastq.gz -o Results/Trimmed/SRR31307051_1.fastq.gz -O Results/Trimmed/SRR31307051_2.fastq.gz -h Screenshots/fastp/SRR31307051_fastp.html -j Screenshots/fastp/SRR31307051_fastp.json

# 4. Alignment with HISAT2
# hisat2 -x Genome/grch38/genome -1 Results/Trimmed/SRR31307051_1.fastq.gz -2 Results/Trimmed/SRR31307051_2.fastq.gz -S Results/Aligned/SRR31307051.sam --threads 1 --summary-file Results/Aligned/SRR31307051_summary.txt
# samtools sort -o Results/Aligned/SRR31307051_sorted.bam Results/Aligned/SRR31307051.sam

# 5. Counting with featureCounts
# featureCounts -p -T 1 -a Genome/Annotation/gencode.v44.annotation.gtf -o Results/Counts/counts.txt Results/Aligned/*_sorted.bam

# 6. DESeq2, Volcano, PCA, Heatmap and Pathway in R
# Rscript Results/Counts/DESeq2.R
# Rscript Results/Counts/Volcano.R
# Rscript Results/Counts/PCA_Heatmap.R
# Rscript Results/Counts/Pathway.R
