# I used this script to run DESeq2 and find which genes went up or down - Treatment vs Control
library(DESeq2)
counts <- read.table("~/RNASeq_Project/Results/Counts/counts.txt", header=TRUE, row.names=1, comment.char="#")
counts <- counts[,6:11]
colnames(counts) <- c("SRR31307051","SRR31307052","SRR31307053","SRR31307054","SRR31307055","SRR31307056")
condition <- factor(c("Treatment","Treatment","Control","Treatment","Treatment","Control"))
coldata <- data.frame(row.names=colnames(counts), condition=condition)
dds <- DESeqDataSetFromMatrix(countData=counts, colData=coldata, design=~condition)
dds <- DESeq(dds)
res <- results(dds, contrast=c("condition","Treatment","Control"))
res <- res[order(res$padj),]
write.csv(as.data.frame(res), "~/RNASeq_Project/Results/Counts/DEG_results.csv")
summary(res)
