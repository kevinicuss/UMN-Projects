setwd("/Users/evahenningsen/Documents/Pca_to_big_for_github")
library(ggplot2)
library(reshape2)
library(dplyr)

x_vec <- c(0,25,50,60,70,80,90,100)
total_variants <- c(2347121, 2070697, 1893237, 1769457, 1657017, 1583614, 1474719, 1207899)
snps_only <- c(2074969, 1832408, 1673941, 1564525, 1464606, 1398901, 1301423, 1063767)
indels_only <- c(125123, 107027, 99033, 93447, 88861, 85494, 80681, 67925)

variant_dat <- data.frame(x_vec, total_variants, snps_only, indels_only)
variant_dat_melted <- melt(variant_dat, id.vars = c("x_vec"), measure.vars = c("total_variants", "snps_only", "indels_only"))

variant_counts_plot <- ggplot(data = variant_dat_melted, aes(x = x_vec, y = value, group = variable, color = variable)) +
  geom_point() +
  geom_line() +
  lims(y = c(0,2400000)) +
  labs(x = "% samples with calls", y = "Number of entries")

ggsave(filename = "raw_variant_counts.tiff", plot = variant_counts_plot, device = "tiff")
ggsave(filename = "raw_variant_counts.jpg", plot = variant_counts_plot, device = "jpeg")

percent_change_25 <- variant_dat_melted %>%
  group_by(variable) %>%
  summarise(percent_change = (((value[x_vec == "25"]) - (value[x_vec == "0"]))/value[x_vec == "0"])*100)


percent_change_50 <- variant_dat_melted %>%
  group_by(variable) %>%
  summarise(percent_change = (((value[x_vec == "50"]) - (value[x_vec == "0"]))/value[x_vec == "0"])*100)

percent_change_60 <- variant_dat_melted %>%
  group_by(variable) %>%
  summarise(percent_change = (((value[x_vec == "60"]) - (value[x_vec == "0"]))/value[x_vec == "0"])*100)

percent_change_70 <- variant_dat_melted %>%
  group_by(variable) %>%
  summarise(percent_change = (((value[x_vec == "70"]) - (value[x_vec == "0"]))/value[x_vec == "0"])*100)

percent_change_80 <- variant_dat_melted %>%
  group_by(variable) %>%
  summarise(percent_change = (((value[x_vec == "80"]) - (value[x_vec == "0"]))/value[x_vec == "0"])*100)

percent_change_90 <- variant_dat_melted %>%
  group_by(variable) %>%
  summarise(percent_change = (((value[x_vec == "90"]) - (value[x_vec == "0"]))/value[x_vec == "0"])*100)

percent_change_100 <- variant_dat_melted %>%
  group_by(variable) %>%
  summarise(percent_change = (((value[x_vec == "100"]) - (value[x_vec == "0"]))/value[x_vec == "0"])*100)

percent_change_25$percent <- rep("25", times = length(percent_change_25$variable))
percent_change_50$percent <- rep("50", times = length(percent_change_50$variable))
percent_change_60$percent <- rep("60", times = length(percent_change_60$variable))
percent_change_70$percent <- rep("70", times = length(percent_change_70$variable))
percent_change_80$percent <- rep("80", times = length(percent_change_80$variable))
percent_change_90$percent <- rep("90", times = length(percent_change_90$variable))
percent_change_100$percent <- rep("100", times = length(percent_change_100$variable))

percent_change_all <- rbind(percent_change_25, percent_change_50, percent_change_60, percent_change_70, percent_change_80, percent_change_90, percent_change_100)
percent_change_all$percent <- as.numeric(percent_change_all$percent)

percent_change_plot <- ggplot(data = percent_change_all, aes(x = percent, y = percent_change, fill = variable)) +
  geom_point() +
  geom_segment(aes(x = percent, xend = percent, y = 0, yend = percent_change)) +
  scale_x_continuous(breaks = c(0,25,50,60,70,80,90,100), labels = c("0", "25", "50", "60", "70", "80", "90", "100")) +
  facet_wrap(~variable) +
  labs(x = "% samples with calls", y = "% change from 0 filter")

ggsave(filename = "percent_change_plot.tiff", plot = percent_change_plot, device = "tiff")

ggsave(filename = "percent_change_plot.jpg", plot = percent_change_plot, device = "jpeg")


