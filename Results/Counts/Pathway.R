# I used this script to do GO and KEGG - to see which pathway changed, like p53
library(clusterProfiler)
library(org.Hs.eg.db)
res <- read.csv("~/RNASeq_Project/Results/Counts/DEG_results.csv", row.names=1)
sig <- res[which(res$padj < 0.05 & abs(res$log2FoldChange) > 1),]
genes <- sub("\\..*", "", rownames(sig))
entrez <- mapIds(org.Hs.eg.db, keys=genes, column="ENTREZID", keytype="ENSEMBL", multiVals="first")
entrez <- na.omit(entrez)
ego <- enrichGO(gene=entrez, OrgDb=org.Hs.eg.db, ont="BP", pAdjustMethod="BH", pvalueCutoff=0.05, readable=TRUE)
write.csv(as.data.frame(ego), "~/RNASeq_Project/Results/Counts/GO_Enrichment.csv")
ekegg <- enrichKEGG(gene=entrez, organism="hsa", pvalueCutoff=0.05)
write.csv(as.data.frame(ekegg), "~/RNASeq_Project/Results/Counts/KEGG_Enrichment.csv")
print(head(as.data.frame(ego), 10))
print(head(as.data.frame(ekegg), 10))
