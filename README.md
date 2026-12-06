# RNA-Seq Analysis and Differential Gene Expression

87 DEGs | 63 Up, 24 Down | p53 Pathway | Top Genes - BTG2, BBC3, FAS

I did this project to learn RNA-Seq properly, from FASTQ to final result. I wanted to do one real project myself, not just watch tutorials. So I picked a real lung cancer dataset and did all steps on my laptop.

Dataset I used is GSE281585 - Homo sapiens, Human Lung Adenocarcinoma. I chose this one because it is small, only 6 samples, and it has a clear question - does siRNA treatment change gene expression in lung cancer cells?

Total 6 samples I used. Control has 2 samples - SRR31307056 and SRR31307053, these are transfection reagent only. Treatment has 4 samples - siANLN - SRR31307055, SRR31307054 and siFAM111B - SRR31307052, SRR31307051. All are paired-end, 101 bp.

## My Samples - 6 Samples I Used

![My Samples](Results/Counts/Samples.png)

I used 6 samples in total. All are Homo sapiens, Lung Adenocarcinoma, from GSE281585.

Control - 2 samples - Transfection reagent only - SRR31307056 (GSM8624095), SRR31307053 (GSM8624098)
Treatment - 4 samples - siANLN - SRR31307055 (GSM8624096), SRR31307054 (GSM8624097) and siFAM111B - SRR31307052 (GSM8624099), SRR31307051 (GSM8624100)

Each sample has 2 FASTQ files - R1 and R2. So total 12 FASTQ files, 21G.

## My Workflow

![Workflow](Results/Counts/Workflow_New.png)

What I did, step by step -

First I downloaded FASTQ files with fasterq-dump and compressed them with gzip. Total came to 21G, 12 files.

Then I checked quality with FastQC and MultiQC. Quality was good.

Then I did trimming with fastp. I removed adapters and low quality reads. 98-99% reads remained. Full numbers are in fastp_Summary.csv.

Then I aligned with HISAT2 using GRCh38 human genome. I got 98.96% to 99.17% alignment for all samples. Full numbers are in HISAT2_Summary.csv.

Then I counted reads with featureCounts using GENCODE v44. Around 70% reads got assigned to genes.

Then I ran DESeq2, Treatment vs Control.

Then I made Volcano Plot, PCA Plot, MA Plot and Heatmap for top 50 genes.

Then I did GO and KEGG enrichment with clusterProfiler to see which pathways changed.

What I got -

36249 genes had counts. Out of that, 87 genes were significant at padj < 0.05 and |log2FC| > 1. 63 genes went up, 24 genes went down.

In GO, I found TRAIL-activated apoptotic signaling pathway. In KEGG, I found p53 signaling pathway. This made sense to me because p53 controls cell death and it looked like siRNA treatment was turning on apoptosis in lung cancer cells.

Top 10 genes I got are BTG2, SESN2, SPDEF, BBC3, ACTA2, FAS and others. BTG2, SESN2, BBC3 and FAS are all p53 targets. So p53 result is not just a pathway name, the top genes also support it. Full list is in Top10_DEGs.csv.

## My Results - Pictures

### Volcano Plot

![Volcano Plot](Results/Counts/Volcano_Plot.png)

Red dots are genes that went up a lot, blue dots are genes that went down. Genes on top are the most changed ones.

### MA Plot

![MA Plot](Results/Counts/MA_Plot.png)

This plot shows mean expression vs change. Red is up, blue is down. Most changed genes are on top and bottom.

### PCA Plot

![PCA Plot](Results/Counts/PCA_Plot.png)

Control samples are on one side and Treatment samples are on other side. This told me treatment really changed gene expression, it is not random.

### Heatmap

![Heatmap](Results/Counts/Heatmap.png)

Red means gene is high, blue means gene is low. Control and Treatment have opposite patterns, which is what I expected.

### GO and KEGG

![GO KEGG](Results/Counts/GO_KEGG_DotPlot.png)

p53 signaling is the strongest one here. TRAIL apoptosis is also there. Both point to cell death.

## Conclusion - What I Found From This Project

I did this project on lung cancer cells - To see if siRNA treatment changes gene expression or not. After doing all steps - From FASTQ to DESeq2 - I got a clear answer.

My result says - Yes, siRNA treatment changed gene expression in lung cancer cells.

- Total 36249 genes had counts. Out of that, 87 genes changed a lot - 63 went up, 24 went down.
- Top genes that went up are BTG2, SESN2, BBC3, FAS and ACTA2. These are all p53 targets.
- In pathway analysis, I got p53 signaling pathway in KEGG and TRAIL-activated apoptotic signaling in GO.

This means - siRNA treatment turned ON p53 pathway in lung cancer cells. p53 controls cell death. So it looks like treatment was turning ON apoptosis - Cell death program - In lung cancer cells.

PCA plot also supports this. Control samples are on one side and Treatment samples are on other side. Heatmap also shows opposite pattern. So change is not random - Treatment really worked.

In short - My conclusion is - siRNA treatment changes gene expression in lung adenocarcinoma cells and it activates p53 and apoptosis pathway.

## How To Run This Project

If someone wants to run this again -


All commands I used are in commands.sh. R scripts are in Results/Counts/. Software versions are in software_versions.txt.

## Files In This Repo

Results/Counts/ has DEG_results.csv, DEG_Significant.csv, Top10_DEGs.csv, Volcano_Plot.png, MA_Plot.png, PCA_Plot.png, Heatmap.png, Samples.png, Workflow_New.png, GO_KEGG_DotPlot.png, GO_Enrichment.csv, KEGG_Enrichment.csv, sample_metadata.csv, HISAT2_Summary.csv, fastp_Summary.csv.
Screenshots/ has FastQC, fastp reports.
commands.sh has all commands. software_versions.txt has tool names.

Tools I used - FastQC, MultiQC, fastp, HISAT2, samtools, featureCounts, DESeq2, ggplot2, pheatmap, clusterProfiler

I did this on Ubuntu with conda env bioinfo_practice.

- Ram Pandey
- github.com/ram-pandey-bioinformatics
