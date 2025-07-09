## SNP density plot- by contig
## Eva Henningsen
## 08/10/2020

setwd("/Users/evahenningsen/Documents/GitHub/eva/PhD_Projects/Crown_rust/Pca_GWAS_EH/variants")

library(ggplot2)
library(dplyr)
library(tidyr)

my_contig_info <- read.table("/Users/evahenningsen/Documents/GitHub/eva/PhD_Projects/Crown_rust/Pca_GWAS_EH/variants/contig_information.txt", sep = "\t", header = FALSE)

colnames(my_contig_info) <- c("contig", "length")

my_count_info <- read.delim("/Users/evahenningsen/Documents/GitHub/eva/PhD_Projects/Crown_rust/Pca_GWAS_EH/variants/all_contig_counts.txt", sep = "\t", header = FALSE, na.strings = "NA")
my_count_clean <- my_count_info %>%
  drop_na()
my_contigs_good <- sapply(strsplit(my_count_clean$contig, split = '_', fixed = TRUE), function(x) (x[1]))
my_count_clean$contig <- my_contigs_good
colnames(my_count_clean) <- c("isolate", "variants", "contig")


my_dat <- merge(my_count_clean, my_contig_info, by = "contig", all.x = TRUE)

my_dat$density = my_dat$variants/my_dat$length
my_dat$var.per.kb <- my_dat$density*1000

isolate_labels <- my_dat %>%
  mutate(contig = "PGCI0100300.1", var.per.kb = max(var.per.kb)) %>%
  distinct(isolate, contig, var.per.kb)

density_plot <- ggplot(data = my_dat, aes(x = contig, y = var.per.kb)) +
  geom_col() +
  geom_text(aes(label = isolate), data = isolate_labels, vjust = 1, x = 300, y = 20, size = 3) +
  facet_wrap(~ isolate, nrow = 17, ncol = 5, scales = "fixed") +
  labs(x = "Contig", y = "Variants per kilobase") +
  theme(axis.text.x = element_blank(),
        strip.text.x = element_blank(),
        strip.background = element_blank(),
        axis.line = element_line(color = "black"))

ggsave("/Users/evahenningsen/Documents/GitHub/eva/PhD_Projects/Crown_rust/Pca_GWAS_EH/variants/variant_density.tiff", density_plot, device = "tiff", height = 10, width = 20, units = "in")
  