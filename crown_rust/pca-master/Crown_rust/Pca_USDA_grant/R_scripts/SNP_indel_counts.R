## Plotting SNP and indel info per isolate

setwd("/Users/evahenningsen/Documents/GitHub/eva/PhD_Projects/Crown_rust/Pca_GWAS_EH/variants")
library(ggplot2)
library(reshape2)
library(ggpubr)
library(egg)

options(scipen = 999)
## Northern isolates

northern_snps <- read.delim("northern_per_sample_snps.txt", sep = "\t", header = TRUE)
my_northern_labels_good <- sapply(strsplit(northern_snps$X.3.sample, split = '_', fixed = TRUE), function(x) (x[1]))
northern_snps$X.3.sample <- my_northern_labels_good
mycols <- c(1, 3:4)
northern_snps_melted <- melt(northern_snps[,mycols], id = "X.3.sample")
northern_snps$X.14.SNP.sum <- (northern_snps$X.5.nNonRefHom + northern_snps$X.6.nHets)
mycols1 <- c(1,7,10)
northern_snps_melted2 <- melt(northern_snps[,mycols1], id = "X.3.sample")
northern_indels <- read.delim("northern_per_sample_indels.txt", sep = "\t", header = TRUE)

## SET CONSTANT Y AXIS VALUES
northern_SNP_cov <- ggplot(data = northern_snps, aes(x = X.3.sample, y = X.10.average.depth)) +
  geom_bar(aes(x = reorder(X.3.sample, X.10.average.depth), y = X.10.average.depth), stat = "identity") +
  scale_y_continuous(breaks = c(0, 20, 40, 60), limits = c(0,65)) +
  labs(x = "Northern", y = "Coverage at SNP positions") +
  theme(axis.text.x = element_text(angle = 90, hjust = 1)) +
  scale_fill_brewer(palette = 1, type = "qual")

northern_SNP_types <- ggplot(data = northern_snps_melted, aes(x = X.3.sample, y = value, fill = variable)) +
  geom_bar(inherit.aes = TRUE, stat = "identity", position = "dodge") +
  scale_y_continuous(breaks = c(0, 200000, 400000, 600000), limits = c(0,650000)) +
  labs(x = "Nothern", y = "Count") +
  theme(axis.text.x = element_text(angle = 90, hjust = 1, vjust = 0.4),
        legend.position = "none") +
  scale_fill_manual(values = c("black", "#5F5D5D"), labels = c("Homozygous SNPs", "Heterozygous SNPs"))

northern_SNP_indels <- ggplot(data =northern_snps_melted2, aes(x = X.3.sample, y = value, fill = variable)) +
  geom_bar(inherit.aes = TRUE, stat = "identity", position = "dodge") +
  scale_y_continuous(breaks = c(0, 400000, 800000), limits = c(0,800000)) +
  labs(x = "Northern", y = "Count") +
  theme(axis.text.x = element_text(angle = 90, hjust = 1),
        legend.position = c(0.85, 0.95),
        legend.background = element_rect(fill = alpha('white', 0.6))) +
  scale_fill_manual(values = c("black", "#5F5D5D"), labels = c("Indels", "SNPs"), name = NULL)

## Southern isolates

southern_snps <- read.delim("southern_per_sample_SNPs.txt", sep = "\t", header = TRUE)
my_southern_labels_good <- sapply(strsplit(southern_snps$X.3.sample, split = '_', fixed = TRUE), function(x) (x[1]))
southern_snps$X.3.sample <- my_southern_labels_good
southern_snps_melted <- melt(southern_snps[,mycols], id = "X.3.sample")
southern_snps$X.14.SNP.sum <- (southern_snps$X.5.nNonRefHom + southern_snps$X.6.nHets)
#see mycols1 above
southern_snps_melted2 <- melt(southern_snps[,mycols1], id = "X.3.sample")

## SET CONSTANT Y AXIS VALUES

southern_SNP_coverage <- ggplot(data = southern_snps, aes(x = X.3.sample, y = X.10.average.depth)) +
  geom_bar(aes(x = reorder(X.3.sample, X.10.average.depth), y = X.10.average.depth), stat = "identity") +
  scale_y_continuous(breaks = c(0, 20, 40, 60), limits = c(0,65)) +
  labs(x = "Southern", y = NULL) +
  theme(axis.text.x = element_text(angle = 90, hjust = 1)) +
  scale_fill_brewer(palette = 1, type = "qual")

southern_SNP_counts <- ggplot(data = southern_snps_melted, aes(x = X.3.sample, y = value, fill = variable)) +
  geom_bar(inherit.aes = TRUE, stat = "identity", position = "dodge") +
  scale_y_continuous(breaks = c(0, 200000, 400000, 600000), limits = c(0,650000)) +
  labs(x = "Southern", y = NULL) +
  theme(axis.text.x = element_text(angle = 90, hjust = 1, vjust = 0.4),
        axis.text.y = element_blank(),
        legend.position = "NULL") +
  scale_fill_manual(values = c("black", "#5F5D5D"), labels = c("Homozygous SNPs", "Heterozygous SNPs"))

southern_SNP_indels <- ggplot(data =southern_snps_melted2, aes(x = X.3.sample, y = value, fill = variable)) +
  geom_bar(inherit.aes = TRUE, stat = "identity", position = "dodge") +
  scale_y_continuous(breaks = c(0, 400000, 800000), limits = c(0,800000)) +
  labs(x = "Southern", y = NULL) +
  theme(axis.text.x = element_text(angle = 90, hjust = 1),
        axis.text.y = element_blank(),
        legend.position = "none") +
  scale_fill_manual(values = c("black", "#5F5D5D"), labels = c("Indels", "SNPs"))

## SA isolates

SA_snps <- read.delim("SA_per_sample_snps.txt", sep = "\t", header = TRUE)
my_SA_labels_good <- sapply(strsplit(SA_snps$X.3.sample, split = '_', fixed = TRUE), function(x) (x[1]))
my_SA_labels_good[14] <- "Pca84-1"
SA_snps$X.3.sample <- my_SA_labels_good
SA_snps_melted <- melt(SA_snps[,mycols], id = "X.3.sample")
SA_snps$X.14.SNP.sum <- (SA_snps$X.5.nNonRefHom + SA_snps$X.6.nHets)  
#see mycols1 above
SA_snps_melted2 <- melt(SA_snps[,mycols1], id = "X.3.sample")

## SET CONSTANT Y AXIS VALUES
  
SA_SNP_coverage <- ggplot(data = SA_snps, aes(x = X.3.sample, y = X.10.average.depth)) +
  geom_bar(aes(x = reorder(X.3.sample, X.10.average.depth), y = X.10.average.depth), stat = "identity") +
  scale_y_continuous(breaks = c(0, 20, 40, 60), limits = c(0,65)) +
  labs(x = "South African", y = NULL) +
  theme(axis.text.x = element_text(angle = 90, hjust = 1)) +
  scale_fill_brewer(palette = 1, type = "qual")

SA_SNP_types <- ggplot(data = SA_snps_melted, aes(x = X.3.sample, y = value, fill = variable)) +
  geom_bar(inherit.aes = TRUE, stat = "identity", position = "dodge") +
  scale_y_continuous(breaks = c(0, 200000, 400000, 600000), limits = c(0,650000)) +
  labs(x = "South African", y = NULL) +
  theme(axis.text.x = element_text(angle = 90, hjust = 1, vjust = 0.4),
        axis.text.y = element_blank(),
        legend.position = c(0.8,0.9),
        legend.background = element_rect(fill = alpha('white', 0.6))) +
  scale_fill_manual(values = c("black", "#5F5D5D"), labels = c("Homozygous SNPs", "Heterozygous SNPs"), name = NULL)

SA_SNP_indels <- ggplot(data =SA_snps_melted2, aes(x = X.3.sample, y = value, fill = variable)) +
  geom_bar(inherit.aes = TRUE, stat = "identity", position = "dodge") +
  scale_y_continuous(breaks = c(0, 400000, 800000), limits = c(0,850000)) +
  labs(x = "South African", y = NULL) +
  theme(axis.text.x = element_text(angle = 90, hjust = 1),
        axis.text.y = element_blank(),
        legend.position = "none") +
  scale_fill_manual(values = c("black", "#5F5D5D"), labels = c("Indels", "SNPs"))

SNP_coverage <- egg::ggarrange(northern_SNP_cov, southern_SNP_coverage, SA_SNP_coverage, heights = c(1), widths = c(1,1,1), nrow = 1, ncol = 3)
ggsave("SNP_coverage.tiff", plot = SNP_coverage, device = "tiff", height = 4, width = 10, units = "in")


SNP_types <- egg::ggarrange(northern_SNP_types, southern_SNP_counts, SA_SNP_types, nrow = 1, ncol = 3, heights = c(1), widths = c(1,1,1.2))
ggsave("SNP_types.tiff", plot = SNP_types, device = "tiff", height = 4, width = 10, units = "in")

SNPS_INDELS <- egg::ggarrange(northern_SNP_indels, southern_SNP_indels, SA_SNP_indels, nrow = 1, ncol = 3, heights = c(1), widths = c(1,1,1.2))
ggsave("SNPS_indels.tiff", plot = SNPS_INDELS, device = "tiff", height = 4, width = 10, units = "in")
