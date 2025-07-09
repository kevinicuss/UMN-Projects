## Eva Henningsen
## 03/17/2020
## Plot of gene density in reference and SNP density in multiple Pca isolates

# Load libraries
## For plotting + saving plot
library(ggplot2)
library(ggpubr)
# to align multiple plots with non-identical widths (but a similar x-axis): egg::ggarrange
library(egg)
## For data manipulation
library(dplyr)
library(reshape2)
library(stringr)
## SUPER IMPORTANT FOR DATAFRAME LIST MANIPULATION
library(purrr)

## Prevent use of scientific notation
options(scipen = 999)
### Setting up the reference track- here we are inputting a file that has only gene annotations
SD80_dat <- read.delim("/Users/evahenningsen/Documents/SD80_annotations/SD80_002873125.1_ASM287312v1_genomic_NO_HAP_GENES_ONLY.gff", sep = "\t", header = FALSE)

# Here we are making a variable called bpcum, which is a cumulative count of base pairs. 
#### THIS ONLY WORKS BECAUSE WE HAVE BINNED THE SNPS!!!!!!!!!!! IF YOU DON'T BIN YOU CAN'T COMPARE BETWEEN ISOLATES
SD80_grouping <- SD80_dat %>% 
  group_by(V1) %>%
  summarise(chr_len=max(V4)) %>%
  mutate(tot=cumsum(chr_len)-chr_len) %>%
  select(-chr_len) %>%
  left_join(SD80_dat, ., by=c("V1"="V1")) %>%
  arrange(V1, V4) %>%
  mutate( bpcum=V4+tot)

## Make the contig name a factor
SD80_grouping$V1 <- as.factor(SD80_grouping$V1)

#make histogram to determine good binwidth and to do the density/count math for me
SD80_hist <- ggplot(data = SD80_grouping) +
  geom_histogram(aes(x = bpcum), binwidth = 100000)

#extract plot data from histogram
allPlottingData1 <- ggplot_build(SD80_hist)
#the data we want is stored this specific part of the plotting data, the other parts are more like the plotting parameters
SD80_df <- allPlottingData1[["data"]][[1]]

#Make a variable for isolate name
SD80_df$isolate <- rep("SD80", times = length(SD80_df$y)) 

# Make a big list of the filenames we want to use later
files <- list.files(path="/Users/evahenningsen/Documents/Pca_to_big_for_github/individual_variant_files_filtered", pattern="*.vcf", full.names = TRUE, recursive = FALSE)
#make this list a vector
files <- as.vector(files)
# Try to get a vector of names that doesn't have the full giant file handles
names_vec <- lapply(files, str_match, "filtered/(.*?)_variants")
for (w in 1:83) {
  
  names_vec[[w]] <- names_vec[[w]][1,2]

 }


#Initialize vectors we use later
isolate_dat = vector(,83)
isolate_grouping = vector(,83)
axisdf = vector(,83)
isolate_hist = vector(,83)
allPlottingData = vector(,83)
isolate_df = vector(,83)

#Read in the files into a vector
isolate_dat <- lapply(files, FUN = read.delim, sep = "\t", header = FALSE)

#Do the same thing as for SD80 to make the x-axis. However, we need to use lapply, map, and map2 to make this work.
### use map to group by contig name. "." means the dataframe we put before the first pipe, in this case isolate_dat.
### also you need the tilde (~) when you use map(). Basically means, do the function that follows
isolate_dat1 <- isolate_dat %>% map(~ group_by(., V1)) %>%
  ### find maximum length of each chromosome (contig) and then make a column called chr_len1
  map(~ summarise(., chr_len1=max(V2))) %>%
  ### calculate total using this formula
  map(~ mutate(., tot=cumsum(chr_len1)-chr_len1)) %>%
  ### keep everything except the chr_len1 column
  map(~ select(., -chr_len1))
### join each pair of dataframes with some tidying. They have different # of rows, but dpylr is smart.
isolate_dat2 <- map2(isolate_dat, isolate_dat1, left_join)
### arrange variables and make the bpcum column, which will be used for the x-axis.
isolate_grouping <- isolate_dat2 %>% map(~ arrange(., V1, V2)) %>%
  map(~ mutate(., bpcum=V2+tot))

### Make a list of histogram plots
isolate_hist <- lapply(isolate_grouping, function (j) ggplot(j) + geom_histogram(aes(x = bpcum), binwidth = 100000))

### Extract data from the histograms
allPlottingData <- lapply(isolate_hist, ggplot_build)

### make df list that has only the data we want
for (i in 1:83) {
  isolate_df[[i]] <- allPlottingData[[i]][["data"]]
}

### make column in each df with the name of the file it came from
for (k in 1:83) {
  isolate_df[[k]][[1]]$isolate <- rep(names_vec[[k]], times = length(isolate_df[[k]][[1]][["y"]]))
}

### combine the big list of dfs using like 3 functions.
## function 1: map_dfr, takes a list and outputs a df
## function 2: reduce makes it so that we can use a list with full_join
## function 3: full_join takes what it is given and intelligently combines the data. Automatically identifies columns with the same name that should be joined.
combined_dat <- isolate_df %>% map_dfr(~ reduce(., full_join))

### Combine the big isolate dataframe with the reference dataframe, using the intersection of the column names. Not sure if it's necessary to include that anymore though.
combined_dat_full <- SD80_df %>% 
  full_join(combined_dat, by = intersect(colnames(SD80_df), colnames(combined_dat)))

### Melt the data and include only density (or count) to plot, keeping isolate and x as ID variables
combined_dat_melted <- melt(combined_dat_full, id.vars = c("isolate", "x"), measure.vars = c("count"), na.rm = FALSE)
combined_dat_melted$isolate <- as.factor(combined_dat_melted$isolate)
names(combined_dat_melted)[4] <- "SNP.count.per.bin"

southern_melted <- combined_dat_melted[combined_dat_melted$isolate %in% c("17AR69-3_S124", "17FL16-1_S121", "17FL20-1_S125", "17FL20-2_S115", "17FL20-3_S105", "17FL21-2_S114",  "17FL22-2_S117", "17FL23-1_S118", "17FL23-2_S112", "17FL24-2_S107", "17FL26-3_S126", "17LA48-2_S119", "17LA49-3_S113", "17LA50-2_S128", "17LA50-3_S127", "17LA67-2_S106", "17MS65-1_S120", "17MS65-3_S116", "17TX12-3_S111", "17TX1-2_S108", "17TX15-3_S104", "17TX44-3_S109", "17TX59-2_S110", "17TX62-3_S123", "17TX9-2_S122"),]
northern_melted <- combined_dat_melted[combined_dat_melted$isolate %in% c("17IA105-1_S130", "17IA106-3_S144", "17IA108-2_S135", "17IA109-3_S139", "17IA111-3_S146", "17IA116-1_S143", "17IL75-3_S141", "17IL76-1_S142", "17IL76-3_S147", "17MN145-1_S137", "17MN145-2_S133", "17MN146-1_S131", "17MN146-2_S132", "17MN150-1_S129", "17MN150-2_S134", "17MN78-2_S149", "17ND156-3_S152", "17SD126-1_S150", "17SD126-2_S148", "17SD126-3_S151", "17SD129-3_S153", "17SD132-1_S138", "17SD133-2_S136", "17SD79-2_S145", "17SD80-2_S140"),]
SA_melted <- combined_dat_melted[combined_dat_melted$isolate %in% c("PCA16-15-1-1_S103", "Pca2016-10-1_S81", "Pca2016-1-1_S75", "Pca2016-13-1_S82", "Pca2016-15-1_S83", "Pca2016-16-1_S84", "Pca2016-2-1_S76", "Pca2016-3-2_S77", "Pca2016-6-2_S78", "Pca2016-8-1_S79", "Pca2016-9-2_S80", "Pca43-1_S89", "Pca56-3_S90", "Pca57-4_S91", "Pca58-3_S92", "Pca59-6_S93", "Pca60-7_S94", "Pca61-8_S95", "Pca62-9_S96", "Pca65-12_S97", "Pca70-17_S87", "Pca70-2_S98", "Pca73-20_S99", "Pca77-46_S100", "PCA84-1-1_B03_S102", "PCA84-1-1_H07_S85", "Pca85-1_S86", "Pca85-26_S101", "UVPca10-98_S156", "UVPca14-98_S163", "UVPca1-98_S88", "UVPca8-98_S155"),]
SD80_melted <- combined_dat_melted[combined_dat_melted$isolate %in% c("SD80"),]


### PLOT THE DATA!

southern_plot <- ggplot(data = southern_melted, aes(x = x, y = isolate, fill = SNP.count.per.bin)) +
  geom_tile(show.legend = FALSE) +
  scale_fill_continuous(type = "viridis") +
  labs(y = "Southern population") +
  theme(axis.title.x = element_blank(),
        axis.text.x = element_blank(),
        axis.ticks.x = element_blank(),
        axis.text.y = element_text(size = 10))

northern_plot <- ggplot(data = northern_melted, aes(x = x, y = isolate, fill = SNP.count.per.bin)) +
  geom_tile() +
  scale_fill_continuous(type = "viridis", name = "SNP count per bin") +
  labs(y = "Northern population") +
  theme(axis.title.x = element_blank(),
        axis.text.x = element_blank(),
        axis.ticks.x = element_blank(),
        axis.text.y = element_text(size = 10))

SA_plot <- ggplot(data = SA_melted, aes(x = x, y = isolate, fill = SNP.count.per.bin)) +
  geom_tile(show.legend = FALSE) +
  scale_fill_continuous(type = "viridis") +
  labs(y = "South African population") +
  theme(axis.title.x = element_blank(),
        axis.text.x = element_blank(),
        axis.ticks.x = element_blank(),
        axis.text.y = element_text(size = 10))

SD80_plot <- ggplot(data = SD80_melted, aes(x = x, y = isolate, fill = SNP.count.per.bin)) +
  geom_tile() +
  scale_fill_continuous(type = "viridis", name = "Gene count per bin") +
  labs(x = "Position along primary contigs", y = "SD80 reference") +
  theme(axis.text.y = element_blank(),
        axis.ticks.y = element_blank())


arranged_plot <- egg::ggarrange(SA_plot, northern_plot, southern_plot, SD80_plot, ncol = 1, nrow = 4, heights = c(1.2,1,1,0.8))


## Save the plot in a folder
setwd("/Users/evahenningsen/Documents/GitHub/eva/PhD_Projects/Crown_rust/Pca_GWAS_EH/variants")

ggsave(filename = "SNP_count_compared_to_SD80_genes.tiff", plot = arranged_plot, device = "tiff", height = 7, width = 10, units = "in")

