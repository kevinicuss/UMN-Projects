##  Reads figure
## Eva Henningsen
## 08/08/2020
setwd("/Users/evahenningsen/Documents/GitHub/eva/PhD_Projects/Crown_rust/Pca_GWAS_EH")
library(reshape2)
library(ggplot2)
options(scipen = 999)

my_dat <- read.table("/Users/evahenningsen/Documents/GitHub/eva/PhD_Projects/Crown_rust/Pca_GWAS_EH/read_data.txt", sep = "\t", header = TRUE)
my_dat_labels <- my_dat$Sample
my_dat_labels_good <- sapply(strsplit(my_dat_labels, split = '_', fixed = TRUE), function(x) (x[1]))
my_dat_labels_good[74] <- "Pca84-1"
my_dat$Sample <- my_dat_labels_good

my_dat_long <- melt(my_dat, id.vars = "Sample")

read_count_plot <- ggplot(data = my_dat_long, aes(x = Sample, y = value, fill = variable)) +
  geom_col(position = "dodge") +
  labs(x = "Isolate", y = "Count") +
  theme(axis.text.x = element_text(angle = 90, hjust = 1)) +
  scale_fill_manual(values = c("grey", "black"), labels = c("Total reads", "Trimmed PE reads"), name = NULL)

ggsave("Read_counts.tiff", read_count_plot, device = "tiff", height = 4, width = 10, units = "in")
