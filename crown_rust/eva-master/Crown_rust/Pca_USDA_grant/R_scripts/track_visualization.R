#if (!requireNamespace("BiocManager", quietly = TRUE))
 # install.packages("BiocManager")
#BiocManager::install("ggbio")

library(ggbio)
library(rtracklayer)
library(ggplot2)


setwd("/Users/evahenningsen/Documents/bedtools_intersect_files")

# Make track for SD80 gene models
SD80_gff_fixed <- import(con = "/Users/evahenningsen/Documents/SD80_002873125.1_ASM287312v1_genomic_NO_HAP_GENES_ONLY.gff", format = "gff", version = "3")

contig1 <- import(con = "/Users/evahenningsen/Documents/SD80_002873125.1_ASM287312v1_genomic_NO_HAP_GENES_ONLY_CONTIG1.gff", format = "gff", version = "3")

contig1_granges <- autoplot(contig1, coord = "genome", layout = "linear")

contig1_track <- tracks(contig1_granges, heights = c(1))
ggsave(filename = "contig1_track.tiff", plot = contig1_track, height = 2, width = 3, units = "in", limitsize = FALSE)


SD80_track1 <- autoplot(SD80_gff_fixed, coord = "default", layout = "linear")
all_tracks_p1 <- tracks(SD80_track1, heights = c(1))

ggsave(filename = "SD80_genes_track.tiff", plot = all_tracks, height = 10, width = 50, units = "in", limitsize = FALSE)
