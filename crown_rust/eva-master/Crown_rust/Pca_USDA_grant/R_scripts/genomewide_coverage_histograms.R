library(ggplot2)

options(scipen = 999)
coverage_dat <- read.delim(file = "/Users/evahenningsen/Documents/GitHub/eva/PhD_Projects/Crown_rust/Pca_GWAS_EH/Misc_stats/all_coverage.txt", sep = "\t", header = FALSE)

genomewide_cov <- coverage_dat[coverage_dat$V1 == "Genome-wide coverage",]

hist(genomewide_cov$V2, ylab = "Number of isolates", xlab = "Genomewide coverage", main = "Histogram of genomewide coverage")


ggplot(iris, aes(x = Species, y = Sepal.Width, color = "blue")) + geom_jitter(width = .3)

