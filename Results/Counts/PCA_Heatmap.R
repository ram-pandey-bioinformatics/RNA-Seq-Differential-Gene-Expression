# I used this script to make PCA Plot and Heatmap - to see if Control and Treatment are separate
library(DESeq2)
library(pheatmap)
library(ggplot2)
counts <- read.table("~/RNASeq_Project/Results/Counts/counts.txt", header=TRUE, row.names=1, comment.char="#")
counts <- counts[,6:11]
colnames(counts) <- c("SRR31307051","SRR31307052","SRR31307053","SRR31307054","SRR31307055","SRR31307056")
condition <- factor(c("Treatment","Treatment","Control","Treatment","Treatment","Control"))
coldata <- data.frame(row.names=colnames(counts), condition=condition)
dds <- DESeqDataSetFromMatrix(countData=counts, colData=coldata, design=~condition)
dds <- DESeq(dds)
vsd <- vst(dds, blind=FALSE)
png("~/RNASeq_Project/Results/Counts/PCA_Plot.png", width=2000, height=1600, res=300)
plotPCA(vsd, intgroup="condition") + ggtitle("PCA Plot - Control vs Treatment")
dev.off()
res <- results(dds, contrast=c("condition","Treatment","Control"))
resSig <- res[which(res$padj < 0.05 & abs(res$log2FoldChange) > 1),]
topGenes <- head(order(abs(resSig$log2FoldChange), decreasing=TRUE), 50)
mat <- assay(vsd)[rownames(resSig)[topGenes],]
mat <- mat - rowMeans(mat)
png("~/RNASeq_Project/Results/Counts/Heatmap.png", width=2000, height=2400, res=300)
pheatmap(mat, annotation_col=as.data.frame(colData(vsd)[,"condition",drop=FALSE]), main="Heatmap - Top 50 DEGs", show_rownames=FALSE)
dev.off()
print("PCA and Heatmap Done")
