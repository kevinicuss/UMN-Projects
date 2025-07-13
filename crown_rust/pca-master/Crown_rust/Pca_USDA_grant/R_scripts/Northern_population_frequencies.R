library(vcfR)
library(ggplot2)
library(tidyr)

vcf_Northern <- read.vcfR("/Users/evahenningsen/Documents/Northern_population_variants.vcf", verbose = FALSE)

#Substitute non-het positions with NA values
vcf_Northern_gt <- extract.gt(vcf_Northern, element = 'GT')
vcf_Northern_hets <- is_het(vcf_Northern_gt)
is.na(vcf_Northern@gt[,-1][ !vcf_Northern_hets]) = TRUE

#Filter het on allele depth
vcf_Northern_ad = extract.gt(vcf_Northern, element = 'AD')
vcf_Northern_allele1 = masplit(vcf_Northern_ad, record = 1)
vcf_Northern_allele2 = masplit(vcf_Northern_ad, record = 2)

# Produce quantiles at 0.15 and 0.95 probabilites
sums_Northern_ERR = apply(vcf_Northern_allele1, MARGIN=2, quantile, probs=c(0.15, 0.95), na.rm=TRUE)

# Allele 1
vcf_Northern_dp2 = sweep(vcf_Northern_allele1, MARGIN=2, FUN = "-", sums_Northern_ERR[1,])

# allele1[dp2 < 0] = NA
vcf_Northern@gt[,-1][ vcf_Northern_dp2 < 0 & !is.na(vcf_Northern@gt[,-1]) ] = NA
vcf_Northern_dp2 = sweep(vcf_Northern_allele1, MARGIN=2, FUN = "-", sums_Northern_ERR[2,])

# allele1[dp2 > 0] = NA
vcf_Northern@gt[,-1][vcf_Northern_dp2 > 0] = NA

#Allele 2
vcf_Northern_dp2 = sweep(vcf_Northern_allele2, MARGIN=2, FUN = "-", sums_Northern_ERR[1,])
vcf_Northern@gt[,-1][ vcf_Northern_dp2 < 0 & !is.na(vcf_Northern@gt[,-1]) ] = NA
vcf_Northern_dp2 = sweep(vcf_Northern_allele2, MARGIN=2, FUN = "-", sums_Northern_ERR[2,])
vcf_Northern@gt[,-1][vcf_Northern_dp2 > 0] = NA

# Calculate allele balance with the new filtered vcf
vcf_Northern_ad = extract.gt(vcf_Northern, element = 'AD')
vcf_Northern_allele1 = masplit(vcf_Northern_ad, record = 1)
vcf_Northern_allele2 = masplit(vcf_Northern_ad, record = 2)
vcf_Northern_ad1 = vcf_Northern_allele1 / (vcf_Northern_allele1 + vcf_Northern_allele2)
vcf_Northern_ad2 = vcf_Northern_allele2 / (vcf_Northern_allele1 + vcf_Northern_allele2)

# Make a tidy dataframe to make plot
# NOTE: don't need to remove the reference genome (as there is none here)
vcf_Northern_ad1t = tidyr::gather(tibble::as_tibble(vcf_Northern_ad1), "Sample", "Ab")
vcf_Northern_ad1t$Allele = "ab1"

vcf_Northern_ad2t = tidyr::gather(tibble::as_tibble(vcf_Northern_ad2), "Sample", "Ab")
vcf_Northern_ad2t$Allele = "ab2"
vcf_Northern_t = rbind(vcf_Northern_ad1t, vcf_Northern_ad2t)
vcf_Northern_t = dplyr::filter(vcf_Northern_t, !is.na(Ab))

#plot
northern_alfq_plots <- ggplot(vcf_Northern_t, aes(x = Ab)) +
  scale_x_continuous(breaks = c(0,1/2,1), labels = c('0', '1/2', '1')) +
  geom_histogram(data = subset(vcf_Northern_t, Allele == 'ab1'), fill = "#1f78b4", binwidth = 0.02) +
  geom_histogram(data = subset(vcf_Northern_t, Allele == 'ab2'), fill = "#a6cee3", binwidth = 0.02) +
  facet_wrap(~ Sample, ncol = 5, nrow = 5) +
  theme_bw() +
  xlab("Allele balance") +
  ylab("Heterozygous positions") +
  theme(panel.grid.major.x=element_line(color = "#A9A9A9", size=0.4),
        panel.grid.major.y=element_line(color = "#A9A9A9", size=0.1, linetype = 'dashed'),
        panel.grid.minor.x=element_blank(),
        panel.grid.minor.y=element_blank(),
        strip.text.x = element_text(size = 8),
        axis.text.x = element_text(angle = 60, hjust = 1, size=8),
        axis.text.y = element_text(angle = 30, hjust = 1, size=10),
        axis.title.x = element_text(size = 14, angle = 0),
        axis.title.y = element_text(size = 14, angle = 90))

ggsave(filename = "/Users/evahenningsen/Documents/GitHub/eva/PhD_Projects/Crown_rust/Pca_GWAS_EH/variants/northern_population_alfq.tiff", plot = northern_alfq_plots, device = "tiff", width = 7, height = 9, units = "in")
