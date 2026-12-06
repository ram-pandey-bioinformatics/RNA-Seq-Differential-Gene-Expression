# I used this script to make Volcano Plot - to see up and down genes
library(ggplot2)
res <- read.csv("~/RNASeq_Project/Results/Counts/DEG_results.csv", row.names=1)
res$sig <- ifelse(res$padj < 0.05 & abs(res$log2FoldChange) > 1, ifelse(res$log2FoldChange > 1, "Up", "Down"), "Not Significant")
png("~/RNASeq_Project/Results/Counts/Volcano_Plot.png", width=2000, height=1600, res=300)
ggplot(res, aes(x=log2FoldChange, y=-log10(padj), color=sig)) + geom_point(alpha=0.6, size=1.2) + scale_color_manual(values=c("Up"="red", "Down"="blue", "Not Significant"="grey")) + theme_minimal() + labs(title="Volcano Plot - Treatment vs Control", x="log2 Fold Change", y="-log10 padj")
dev.off()
write.csv(res[res$sig!="Not Significant",], "~/RNASeq_Project/Results/Counts/DEG_Significant.csv")
print(table(res$sig))
