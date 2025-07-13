## Tree visualization
setwd("/Users/evahenningsen/Documents")
library(ape)
library(ggtree)
library(ggrepel)

best_tree <- read.raxml("/Users/evahenningsen/Documents/RAxML_bipartitionsBranchLabels.SA_SOU_NOR_SD80_filtered_90")
southern <- c("17AR69-3_S124", "17FL16-1_S121", "17FL20-1_S125", "17FL20-2_S115", "17FL20-3_S105", "17FL21-2_S114",  "17FL22-2_S117", "17FL23-1_S118", "17FL23-2_S112", "17FL24-2_S107", "17FL26-3_S126", "17LA48-2_S119", "17LA49-3_S113", "17LA50-2_S128", "17LA50-3_S127", "17LA67-2_S106", "17MS65-1_S120", "17MS65-3_S116", "17TX12-3_S111", "17TX1-2_S108", "17TX15-3_S104", "17TX44-3_S109", "17TX59-2_S110", "17TX62-3_S123", "17TX9-2_S122")
northern <- c("17IA105-1_S130", "17IA106-3_S144", "17IA108-2_S135", "17IA109-3_S139", "17IA111-3_S146", "17IA116-1_S143", "17IL75-3_S141", "17IL76-1_S142", "17IL76-3_S147", "17MN145-1_S137", "17MN145-2_S133", "17MN146-1_S131", "17MN146-2_S132", "17MN150-1_S129", "17MN150-2_S134", "17MN78-2_S149", "17ND156-3_S152", "17SD126-1_S150", "17SD126-2_S148", "17SD126-3_S151", "17SD129-3_S153", "17SD132-1_S138", "17SD133-2_S136", "17SD79-2_S145", "17SD80-2_S140")
SA <- c("PCA16-15-1-1_S103", "Pca2016-10-1_S81", "Pca2016-1-1_S75", "Pca2016-13-1_S82", "Pca2016-15-1_S83", "Pca2016-16-1_S84", "Pca2016-2-1_S76", "Pca2016-3-2_S77", "Pca2016-6-2_S78", "Pca2016-8-1_S79", "Pca2016-9-2_S80", "Pca43-1_S89", "Pca56-3_S90", "Pca57-4_S91", "Pca58-3_S92", "Pca59-6_S93", "Pca60-7_S94", "Pca61-8_S95", "Pca62-9_S96", "Pca65-12_S97", "Pca70-17_S87", "Pca70-2_S98", "Pca73-20_S99", "Pca77-46_S100", "PCA84-1-1_B03_S102", "PCA84-1-1_H07_S85", "Pca85-1_S86", "Pca85-26_S101", "UVPca10-98_S156", "UVPca14-98_S163", "UVPca1-98_S88", "UVPca8-98_S155")
SD80 <- "SD80"
southern_cat <- rep("Southern", times = length(southern))
northern_cat <- rep("Northern", times = length(northern))
SA_cat <- rep("South African", times = length(SA))
SD80_cat <- rep("SD80", times = 1)
s_df <- as.data.frame(southern)
s_df$meta <- southern_cat
colnames(s_df)[1] <- "isolate"
n_df <- as.data.frame(northern)
n_df$meta <- northern_cat
colnames(n_df)[1] <- "isolate"
SA_df <- as.data.frame(SA)
SA_df$meta <- SA_cat
colnames(SA_df)[1] <- "isolate"
SD80_df <- as.data.frame(SD80)
SD80_df$meta <- SD80_cat
colnames(SD80_df)[1] <- "isolate"
all_metadata <- rbind(s_df, n_df, SA_df, SD80_df)
all_metadata$meta <- as.factor(all_metadata$meta)


tree <- ggtree(best_tree, layout = "rectangular", ladderize = TRUE) +
  geom_point(aes(shape = isTip, color = isTip)) +
  geom_text(aes(label = label), hjust = -0.1) +
  xlim(0, 0.45)

ggtree(best_tree, layout = "rectangular", ladderize = TRUE) +
  geom_point(aes(shape = isTip, color = isTip)) +
  geom_text_repel(aes(label = node)) +
  xlim(0, 0.45)

best_tree_nocontam <- read.raxml("/Users/evahenningsen/Documents/RAxML_bipartitionsBranchLabels.SA_SOU_NOR_SD80_filtered_90_no_contam")
southern2 <- c("17AR69-3_S124", "17FL16-1_S121", "17FL20-1_S125", "17FL20-2_S115", "17FL20-3_S105", "17FL21-2_S114",  "17FL22-2_S117", "17FL23-1_S118", "17FL23-2_S112", "17FL26-3_S126", "17LA48-2_S119", "17LA49-3_S113", "17LA50-2_S128", "17LA50-3_S127", "17LA67-2_S106", "17MS65-1_S120", "17MS65-3_S116", "17TX12-3_S111", "17TX1-2_S108", "17TX15-3_S104", "17TX44-3_S109", "17TX59-2_S110", "17TX62-3_S123", "17TX9-2_S122")
northern2 <- c("17IA105-1_S130", "17IA106-3_S144", "17IA108-2_S135", "17IA109-3_S139", "17IA111-3_S146", "17IA116-1_S143", "17IL75-3_S141", "17IL76-1_S142", "17IL76-3_S147", "17MN145-1_S137", "17MN145-2_S133", "17MN146-1_S131", "17MN146-2_S132", "17MN150-1_S129", "17MN150-2_S134", "17MN78-2_S149", "17SD126-1_S150", "17SD126-2_S148", "17SD126-3_S151", "17SD129-3_S153", "17SD132-1_S138", "17SD133-2_S136", "17SD79-2_S145", "17SD80-2_S140")
SA <- c("PCA16-15-1-1_S103", "Pca2016-10-1_S81", "Pca2016-1-1_S75", "Pca2016-13-1_S82", "Pca2016-15-1_S83", "Pca2016-16-1_S84", "Pca2016-2-1_S76", "Pca2016-3-2_S77", "Pca2016-6-2_S78", "Pca2016-8-1_S79", "Pca2016-9-2_S80", "Pca43-1_S89", "Pca56-3_S90", "Pca57-4_S91", "Pca58-3_S92", "Pca59-6_S93", "Pca60-7_S94", "Pca61-8_S95", "Pca62-9_S96", "Pca65-12_S97", "Pca70-17_S87", "Pca70-2_S98", "Pca73-20_S99", "Pca77-46_S100", "PCA84-1-1_B03_S102", "PCA84-1-1_H07_S85", "Pca85-1_S86", "Pca85-26_S101", "UVPca10-98_S156", "UVPca14-98_S163", "UVPca1-98_S88", "UVPca8-98_S155")
SD80 <- "SD80"

southern_cat2 <- rep("Southern", times = length(southern2))
northern_cat2 <- rep("Northern", times = length(northern2))
SA_cat <- rep("South African", times = length(SA))
SD80_cat <- rep("SD80", times = 1)
s_df2 <- as.data.frame(southern2)
s_df2$meta <- southern_cat2
colnames(s_df2)[1] <- "isolate"
n_df2 <- as.data.frame(northern2)
n_df2$meta <- northern_cat2
colnames(n_df2)[1] <- "isolate"
SA_df <- as.data.frame(SA)
SA_df$meta <- SA_cat
colnames(SA_df)[1] <- "isolate"
SD80_df <- as.data.frame(SD80)
SD80_df$meta <- SD80_cat
colnames(SD80_df)[1] <- "isolate"
all_metadata <- rbind(s_df2, n_df2, SA_df, SD80_df)
all_metadata$meta <- as.factor(all_metadata$meta)

tree_no_contam <- ggtree(best_tree_nocontam, layout = "rectangular", ladderize = TRUE) +
  geom_point(aes(shape = isTip, color = isTip)) +
  geom_text(aes(label = label), hjust = -0.1) +
  xlim(0, 0.45)

ggsave("no_contam_tree.tiff", plot = tree_no_contam, device = "tiff")

best_tree_SA_only <- read.raxml("/Users/evahenningsen/Documents/RAxML_bipartitionsBranchLabels.SA_SOU_NOR_SD80_filtered_90_SA_only")

tree_SA <- ggtree(best_tree_SA_only, layout = "rectangular", ladderize = TRUE) +
  geom_point(aes(shape = isTip, color = isTip)) +
  geom_text(aes(label = label), hjust = -0.1) +
  xlim(0, 0.45)

## 2012 to 2017 change in populations - SD80 very different from others
## Could compare to 2015 or 1990 population in addition
## Check SA dates
## Check SA paper for SD80 mentions
## Add non-species outgroup - feng's stem rust paper
## Wheat stem rust outgroup
## Oat stem rust outgroup (Diane Saunders 2018)





