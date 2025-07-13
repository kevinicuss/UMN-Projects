setwd("/Users/evahenningsen/Documents/GitHub/eva/PhD_Projects/Crown_rust/Pca_GWAS_EH")

library(ggplot2)
library(dplyr)
library(tidyr)
library(ggpubr)

options(scipen = 999)

pre_filter_QC <- read.delim("/Users/evahenningsen/Documents/GitHub/eva/PhD_Projects/Crown_rust/Pca_GWAS_EH/Misc_stats/all_mapping_metrics_newform.txt", sep = "\t", header = TRUE)
attach(pre_filter_QC)
pre_filter_QC$Type <- as.character(pre_filter_QC$Type)
pre_filter_QC$Type <- factor(pre_filter_QC$Type, levels = c("total_reads", "No_multi_or_unmap", "30_MAPQ", "60_MAPQ"))

southern_subset <- pre_filter_QC[pre_filter_QC$Isolate %in% c("17AR69-3_S124", "17FL16-1_S121", "17FL20-1_S125", "17FL20-2_S115", "17FL20-3_S105", "17FL21-2_S114",  "17FL22-2_S117", "17FL23-1_S118", "17FL23-2_S112", "17FL24-2_S107", "17FL26-3_S126", "17LA48-2_S119", "17LA49-3_S113", "17LA50-2_S128", "17LA50-3_S127", "17LA67-2_S106", "17MS65-1_S120", "17MS65-3_S116", "17TX12-3_S111", "17TX1-2_S108", "17TX15-3_S104", "17TX44-3_S109", "17TX59-2_S110", "17TX62-3_S123", "17TX9-2_S122"),]
northern_subset <- pre_filter_QC[pre_filter_QC$Isolate %in% c("17IA105-1_S130", "17IA106-3_S144", "17IA108-2_S135", "17IA109-3_S139", "17IA111-3_S146", "17IA116-1_S143", "17IL75-3_S141", "17IL76-1_S142", "17IL76-3_S147", "17MN145-1_S137", "17MN145-2_S133", "17MN146-1_S131", "17MN146-2_S132", "17MN150-1_S129", "17MN150-2_S134", "17MN78-2_S149", "17ND156-3_S152", "17SD126-1_S150", "17SD126-2_S148", "17SD126-3_S151", "17SD129-3_S153", "17SD132-1_S138", "17SD133-2_S136", "17SD79-2_S145", "17SD80-2_S140"),]
SA_subset <- pre_filter_QC[pre_filter_QC$Isolate %in% c("PCA16-15-1-1_S103", "Pca2016-10-1_S81", "Pca2016-1-1_S75", "Pca2016-13-1_S82", "Pca2016-15-1_S83", "Pca2016-16-1_S84", "Pca2016-2-1_S76", "Pca2016-3-2_S77", "Pca2016-6-2_S78", "Pca2016-8-1_S79", "Pca2016-9-2_S80", "Pca43-1_S89", "Pca56-3_S90", "Pca57-4_S91", "Pca58-3_S92", "Pca59-6_S93", "Pca60-7_S94", "Pca61-8_S95", "Pca62-9_S96", "Pca65-12_S97", "Pca70-17_S87", "Pca70-2_S98", "Pca73-20_S99", "Pca77-46_S100", "PCA84-1-1_B03_S102", "PCA84-1-1_H07_S85", "Pca85-1_S86", "Pca85-26_S101", "UVPca10-98_S156", "UVPca14-98_S163", "UVPca1-98_S88", "UVPca8-98_S155"),]



#Try layering with transparency to do the comparisons

southern_plot <- ggplot(data = southern_subset, aes(x = Isolate, y = Value, fill = Type)) +
  geom_col(inherit.aes = TRUE, position = "identity") +
  scale_fill_manual(values = c("total_reads" = "#FF0000", "No_multi_or_unmap" = "#FFAE00", "30_MAPQ" = "#F7FF00", "60_MAPQ" = "#49FF00")) +
  geom_col(data = subset(southern_subset, southern_subset$Type == "60_MAPQ"), position = "identity") +
  ylim(0, 65000000) +
  theme(axis.text.x = element_text(angle = 90),
        legend.position = "none",
        axis.text.y = element_blank(),
        axis.title.y = element_blank()) +
  labs(x = "Southern Isolates")

northern_plot <- ggplot(data = northern_subset, aes(x = Isolate, y = Value, fill = Type)) +
  geom_col(inherit.aes = TRUE, position = "identity") +
  scale_fill_manual(values = c("total_reads" = "#FF0000", "No_multi_or_unmap" = "#FFAE00", "30_MAPQ" = "#F7FF00", "60_MAPQ" = "#49FF00")) +
  geom_col(data = subset(northern_subset, northern_subset$Type == "60_MAPQ"), position = "identity") +
  ylim(0, 65000000) +
  theme(axis.text.x = element_text(angle = 90),
        legend.position = "none") +
  labs(y = "Read count", x = "Northern Isolates")

SA_plot <- ggplot(data = SA_subset, aes(x = Isolate, y = Value, fill = Type)) +
  geom_col(inherit.aes = TRUE, position = "identity") +
  scale_fill_manual(values = c("total_reads" = "#FF0000", "No_multi_or_unmap" = "#FFAE00", "30_MAPQ" = "#F7FF00", "60_MAPQ" = "#49FF00")) +
  geom_col(data = subset(SA_subset, SA_subset$Type == "60_MAPQ"), position = "identity") +
  ylim(0, 65000000) +
  theme(axis.text.x = element_text(angle = 90),
        axis.text.y = element_blank(),
        axis.title.y = element_blank()) +
  labs(x = "SA Isolates")

raw_stats_plot <- ggarrange(northern_plot, southern_plot, SA_plot, ncol = 3, nrow = 1, align = "h")

ggsave(filename = "raw_mapping_stats.tiff", plot = raw_stats_plot, device = "tiff", width = 12, height = 7, units = "in")

stats_dat <- pre_filter_QC %>%
  group_by(Population, Isolate) %>%
  summarise(percent_30 = (Value[Type == "30_MAPQ"])/Value[Type == "total_reads"], 
            percent_60 = (Value[Type == "60_MAPQ"])/Value[Type == "total_reads"],
            percent_30_mapped = (Value[Type == "30_MAPQ"])/Value[Type == "No_multi_or_unmap"],
            percent_60_mapped = (Value[Type == "60_MAPQ"])/Value[Type == "No_multi_or_unmap"])

SA_pop <- subset(stats_dat, stats_dat$Population == "SA")
SA_pop <- SA_pop %>% 
  gather(percent_type, percentage, percent_30:percent_60_mapped)

Southern_pop <- subset(stats_dat, stats_dat$Population == "Southern")
Southern_pop <- Southern_pop %>% 
  gather(percent_type, percentage, percent_30:percent_60_mapped)
Northern_pop <- subset(stats_dat, stats_dat$Population == "Northern")
Northern_pop <- Northern_pop %>% 
  gather(percent_type, percentage, percent_30:percent_60_mapped)
Buckthorn_pop <- subset(stats_dat, stats_dat$Population == "Buckthorn")
Buckthorn_pop <- Buckthorn_pop %>% 
  gather(percent_type, percentage, percent_30:percent_60_mapped)


SA_plot <- ggplot(data = SA_pop, aes(x = SA_pop$Isolate, y = SA_pop$percentage, fill = SA_pop$percent_type)) +
  geom_col(inherit.aes = TRUE, position = "dodge") +
  scale_fill_manual(values = c("percent_30" = "#FF6D6D", "percent_30_mapped" = "#850202", "percent_60" = "#8BC7FF", "percent_60_mapped" = "#003668")) +
  ylim(0, 1) +
  theme(axis.text.x = element_text(angle = 90),
        legend.position = "bottom") +
  labs(x = "Isolate", y = "Percent of reads")

ggsave(filename = "MAPQC_SA_population.tiff", plot = SA_plot, device = "tiff", height = 3.5, width = 6, units = "in")

Southern_plot <- ggplot(data = Southern_pop, aes(x = Southern_pop$Isolate, y = Southern_pop$percentage, fill = Southern_pop$percent_type)) +
  geom_col(inherit.aes = TRUE, position = "dodge") +
  scale_fill_manual(values = c("percent_30" = "#FF6D6D", "percent_30_mapped" = "#850202", "percent_60" = "#8BC7FF", "percent_60_mapped" = "#003668")) +
  ylim(0, 1) +
  theme(axis.text.x = element_text(angle = 90),
        legend.position = "bottom") +
  labs(x = "Isolate", y = "Percent of reads")

ggsave(filename = "MAPQC_Southern_population.tiff", plot = Southern_plot, device = "tiff", height = 3.5, width = 6, units = "in")

Northern_plot <- ggplot(data = Northern_pop, aes(x = Northern_pop$Isolate, y = Northern_pop$percentage, fill = Northern_pop$percent_type)) +
  geom_col(inherit.aes = TRUE, position = "dodge") +
  scale_fill_manual(values = c("percent_30" = "#FF6D6D", "percent_30_mapped" = "#850202", "percent_60" = "#8BC7FF", "percent_60_mapped" = "#003668")) +
  ylim(0, 1) +
  theme(axis.text.x = element_text(angle = 90),
        legend.position = "bottom") +
  labs(x = "Isolate", y = "Percent of reads")

ggsave(filename = "MAPQC_Northern_population.tiff", plot = Northern_plot, device = "tiff", height = 3.5, width = 6, units = "in")

Buckthorn_plot <- ggplot(data = Buckthorn_pop, aes(x = Buckthorn_pop$Isolate, y = Buckthorn_pop$percentage, fill = Buckthorn_pop$percent_type)) +
  geom_col(inherit.aes = TRUE, position = "dodge") +
  scale_fill_manual(values = c("percent_30" = "#FF6D6D", "percent_30_mapped" = "#850202", "percent_60" = "#8BC7FF", "percent_60_mapped" = "#003668")) +
  ylim(0, 1) +
  theme(axis.text.x = element_text(angle = 90),
        legend.position = "bottom") +
  labs(x = "Isolate", y = "Percent of reads")

ggsave(filename = "MAPQC_buckthorn_population.tiff", plot = Buckthorn_plot, device = "tiff", height = 3.5, width = 6, units = "in")
