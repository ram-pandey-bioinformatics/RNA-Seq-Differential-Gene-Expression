# My RNA-Seq Results - What I Got

## Samples I Used

Control - 2 - SRR31307056, SRR31307053 - Transfection reagent only
Treatment - 4 - siANLN - SRR31307055, SRR31307054 and siFAM111B - SRR31307052, SRR31307051
Each sample - 2 FASTQ files - R1 and R2 - Total 12 files - 21G - Paired-End 101 bp

All samples are Homo sapiens, Lung Adenocarcinoma, from GSE281585.

## Step 1 - Download

I used fasterq-dump to download 6 SRA samples.
Then I used gzip to compress them.
Example: SRR31307051_1.fastq.gz and SRR31307051_2.fastq.gz

## Step 2 - Quality Check

I used FastQC to check quality of each FASTQ.
Then I used MultiQC to see all 6 samples in one report.
Quality was good.

## Step 3 - Trimming

I used fastp to remove adapters and low quality reads.
Before trimming - around 60M to 84M reads per sample.
After trimming - 98 to 99 percent reads remained.
Example: SRR31307051 - Before 61903042 reads, After 61410574 reads.

## Step 4 - Alignment

I used HISAT2 with GRCh38 human genome.
SRR31307051 - 99.17 percent alignment
SRR31307052 - 99.05 percent alignment
SRR31307053 - 99.10 percent alignment
SRR31307054 - 99.04 percent alignment
SRR31307055 - 99.07 percent alignment
SRR31307056 - 98.96 percent alignment

## Step 5 - Counting

I used featureCounts with GENCODE v44 annotation.
Total 36249 genes had counts.
Around 70 percent reads got assigned to genes.

## Step 6 - DESeq2

I ran DESeq2 - Treatment vs Control.
Rule I used - padj less than 0.05 and log2FC more than 1 or less than -1.
Result - 87 genes were significant.
63 genes went up, 24 genes went down.

Top 10 genes I got -
BTG2 - log2FC 3.40 - Up
SESN2 - log2FC 2.65 - Up
SPDEF - log2FC -4.33 - Down
BBC3 - log2FC 2.44 - Up
ACTA2 - log2FC 3.02 - Up
FAS - log2FC 2.03 - Up

BTG2, SESN2, BBC3 and FAS are all p53 targets.

## Step 7 - Plots

Volcano Plot - Red dots are up genes, blue dots are down genes.
MA Plot - Shows mean expression vs change.
PCA Plot - Control on one side, Treatment on other side.
Heatmap - Top 50 genes, Control and Treatment have opposite pattern.

## Step 8 - Pathway

I used clusterProfiler for GO and KEGG.
GO - TRAIL-activated apoptotic signaling pathway.
KEGG - p53 signaling pathway.

p53 controls cell death. It looked like siRNA treatment was turning on apoptosis in lung cancer cells.

## One Problem

I had only 6 samples, 2 Control and 4 Treatment.
I combined two different siRNAs - siANLN and siFAM111B - as one Treatment group to get enough samples for DESeq2.
If I do this again, I will keep them separate.

## What I Will Do Next

Next I want to try same pipeline on a bigger dataset.
I also want to check top genes like BBC3 and FAS in literature.
After that I want to learn single-cell RNA-Seq.

- Ram Pandey
