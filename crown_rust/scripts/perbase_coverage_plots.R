library(ggplot2)
library(ggpubr)
library(stringr)
library(purrr)
library(tidyverse)
library(reshape2)

options(scipen = 999)

# Make a big list of the filenames we want to use later
files <- list.files(path="/scratch.global/props027/base_coverage", pattern="*.txt", full.names = TRUE, recursive = FALSE)

files <- as.vector(files)

names_vec <- lapply(files, str_match, "coverage/(.*?)_perbase_coverage.txt")

for (w in 1:163) {
  
  names_vec[[w]] <- names_vec[[w]][1,2]
  
}

isolate_dat = vector(,163)
isolate_dat1 = vector(,163)
isolate_dat2 = vector(,163)
isolate_grouping = vector(,163)

isolate_dat <- lapply(files, FUN = read.delim, sep = "\t", header = TRUE)

for (k in 1:163) {
  isolate_dat[[k]]$isolate <- rep(names_vec[[k]], times = length(isolate_dat[[k]][["Contig"]]))
}

for (i in 1:163) {
  
  isolate_dat[[i]]$Contig <- as.character(isolate_dat[[i]]$Contig)
  
}

isolate_dat1 <- isolate_dat %>% map(~ group_by(., Contig)) %>%
  ### find maximum length of each chromosome (contig) and then make a column called chr_len1
  map(~ summarise(., chr_len1=max(Stop))) %>%
  ### calculate total using this formula
  map(~ mutate(., tot=cumsum(chr_len1)-chr_len1)) %>%
  ### keep everything except the chr_len1 column
  map(~ select(., -chr_len1))
### join each pair of dataframes with some tidying. They have different # of rows, but dpylr is smart.
isolate_dat2 <- map2(isolate_dat, isolate_dat1, left_join)
### arrange variables and make the bpcum column, which will be used for the x-axis.
isolate_grouping <- isolate_dat2 %>% map(~ arrange(., Contig, Stop)) %>%
  map(~ mutate(., bpcum=Stop+tot))

combined_dat <- bind_rows(isolate_grouping)

southern_dat <- combined_dat[combined_dat$isolate %in% c("17AR69-3_S124", "17FL16-1_S121", "17FL20-1_S125", "17FL20-2_S115", "17FL20-3_S105", "17FL21-2_S114",  "17FL22-2_S117", "17FL23-1_S118", "17FL23-2_S112", "17FL24-2_S107", "17FL26-3_S126", "17LA48-2_S119", "17LA49-3_S113", "17LA50-2_S128", "17LA50-3_S127", "17LA67-2_S106", "17MS65-1_S120", "17MS65-3_S116", "17TX12-3_S111", "17TX1-2_S108", "17TX15-3_S104", "17TX44-3_S109", "17TX59-2_S110", "17TX62-3_S123", "17TX9-2_S122"),]
northern_dat <- combined_dat[combined_dat$isolate %in% c("17IA105-1_S130", "17IA106-3_S144", "17IA108-2_S135", "17IA109-3_S139", "17IA111-3_S146", "17IA116-1_S143", "17IL75-3_S141", "17IL76-1_S142", "17IL76-3_S147", "17MN145-1_S137", "17MN145-2_S133", "17MN146-1_S131", "17MN146-2_S132", "17MN150-1_S129", "17MN150-2_S134", "17MN78-2_S149", "17ND156-3_S152", "17SD126-1_S150", "17SD126-2_S148", "17SD126-3_S151", "17SD129-3_S153", "17SD132-1_S138", "17SD133-2_S136", "17SD79-2_S145", "17SD80-2_S140"),]
SA_dat <- combined_dat[combined_dat$isolate %in% c("PCA16-15-1-1_S103", "Pca2016-10-1_S81", "Pca2016-1-1_S75", "Pca2016-13-1_S82", "Pca2016-15-1_S83", "Pca2016-16-1_S84", "Pca2016-2-1_S76", "Pca2016-3-2_S77", "Pca2016-6-2_S78", "Pca2016-8-1_S79", "Pca2016-9-2_S80", "Pca43-1_S89", "Pca56-3_S90", "Pca57-4_S91", "Pca58-3_S92", "Pca59-6_S93", "Pca60-7_S94", "Pca61-8_S95", "Pca62-9_S96", "Pca65-12_S97", "Pca70-17_S87", "Pca70-2_S98", "Pca73-20_S99", "Pca77-46_S100", "PCA84-1-1_B03_S102", "PCA84-1-1_H07_S85", "Pca85-1_S86", "Pca85-26_S101", "UVPca10-98_S156", "UVPca14-98_S163", "UVPca1-98_S88", "UVPca8-98_S155"),]



ggplot(data = SA_dat, aes(x = bpcum, y = Coverage)) +
  geom_bar(stat = "identity") +
  coord_cartesian(y = c(0,100)) +
  facet_grid(rows = vars(isolate))


SA_plot <- ggplot(data = SA_dat, aes(x = bpcum, y = Coverage)) +
  geom_line() +
  geom_area() +
  coord_cartesian(y = c(0,100)) +
  facet_grid(rows = vars(isolate))

southern_plot <- ggplot(data = southern_dat, aes(x = bpcum, y = Coverage)) +
  geom_line() +
  geom_area() +
  coord_cartesian(y = c(0,100)) +
  facet_grid(rows = vars(isolate))

northern_plot <- ggplot(data = northern_dat, aes(x = bpcum, y = Coverage)) +
  geom_line() +
  geom_area() +
  coord_cartesian(y = c(0,100)) +
  facet_grid(rows = vars(isolate))


setwd("/scratch.global/props027/perbase_coverage_plots")

ggsave(filename = "SA_coverage.tiff", SA_plot, device = "tiff")

ggsave(filename = "southern_coverage.tiff", southern_plot, device = "tiff")

ggsave(filename = "northern_coverage.tiff", northern_plot, device = "tiff")


