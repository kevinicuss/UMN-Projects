# load Libraries
library("tidyverse")
library("hrbrthemes")
library("viridis")
library("ggplot2")
library("ggThemeAssist")
library("broom")
library("ggfortify")
library("ggforce")
library("magrittr")
library("car")

# read in data
corn_data <-read.delim("/Users/propst/Desktop/project_folder/heat_stress/H8_folder/concat_file_full_h8.txt")
summary(corn_data)
str(corn_data)

# Filter out inaccurate data from df
corn_data <- corn_data%>%
  filter(#width < 2500,
         height < 3000,
         genotype != "PH207",
         genotype != "KY21")%>%
  select(1:16)
head(corn_data)

corn_data%>%
  filter(width > 2000)
#group
corn_data <- data.frame(corn_data)
corn_data <-corn_data%>%
  ungroup()%>%
  group_by(treatment)
  
#change day variable to character

 
# check first few lines of data
head(corn_data)

# plot some data, in this case the height
p <- corn_data %>%
  ggplot(aes(x = day, y = height,color = treatment))+
  #geom_violin(width=1.4) +
  geom_boxplot(width=0.8, alpha=0.2) +
  scale_fill_viridis(discrete = TRUE) +
  theme_ipsum() +
  theme(
    legend.position="right",
    plot.title = element_text(size=11)
  ) +
  ggtitle("Genotype Height on Days 10 - 14 Analyzed by Treatment ") +
  xlab("Days Analyzed") +ylab("Height (pixels)")+
  geom_jitter(size = 0.2)
p + facet_wrap(vars(genotype, treatment)) + theme(plot.subtitle = element_text(family = "sans"),
    plot.caption = element_text(family = "sans"),
    axis.title = element_text(family = "sans",
        size = 4), plot.title = element_text(family = "sans")) + theme(axis.title = element_text(size = 13,
    face = "bold", vjust = 1))




corn_data <-corn_data%>%
  ungroup()%>%
  group_by(treatment,genotype)
head(corn_data)
#find the mean height of the maize grouped by treatment
mean_treatment <- corn_data%>%
  mutate(mean = mean(height))

head(corn_data)

corn_data$treatment <- gsub('["9"]', 'heat', corn_data$treatment)

lollipop_graph <- corn_data%>%
  group_by(genotype,day, treatment)%>%
  summarise( mean_height = mean(height))%>%
  ungroup()

head(lollipop_graph)
lollipop_graph <- lollipop_graph %>%
   pivot_wider(names_from = treatment, values_from = mean_height)%>%
  mutate(diff_height =(control - heat))


lolli <- ggplot(lollipop_graph, aes(x = day, y = diff_height )) + 
    geom_point( size=2, color="red", fill=alpha("orange", 0.3), alpha=0.7, shape=21, stroke=2) +
    geom_segment(aes(x=day, xend= day, y=diff_height, yend=y))
           
lolli + facet_wrap(vars(genotype))
corn_data<- corn_data%>%
  ungroup()%>%
  group_by( treatment,genotype)

# Perform bootstrap of maize to find sample distribution
boot_corn <- replicate(n = 10, simplify = FALSE,
                       expr = slice_sample(corn_data, prop =  1, replace = TRUE) %>%
                         group_by(treatment)%>%# same code as above
                         summarise(.groups = "keep", boot_mean_height = mean(height),
                                   boot_sd_height = sd(height),
                                   boot_var_height = var(height)))%>%           # calculate proportion with mean()
  bind_rows()  
sqr
head(boot_corn)
#check data
boot_corn%>%
  ungroup()%>%
  summarise(mean_height = mean(boot_mean_height),
            SE = mean_height/ sqrt(1000))
boot_corn%>%
  summarise(mean_height = mean(boot_mean_height),
            sem = mean_height/sqrt(500),
            diff_height = (619 - 739))
  
boot_corn_day <- boot_corn%>%
  filter(treatment == "9")%>%
  group_by(treatment,genotype)

boot_corn_control<- boot_corn%>%
  filter(treatment == "control")%>%
  group_by(treatment,genotype)

#graph of sample distribution of mean plant height 
ggplot(boot_corn, aes(x = boot_mean_height, fill =treatment))+
  geom_histogram(binwidth = 25, color = "white",bins = 25)+ facet_grid(vars(treatment)) + theme(panel.grid.major = element_line(linetype = "dotted"),
    panel.grid.minor = element_line(size = 0.3),
    axis.title = element_text(size = 15,
        face = "bold"), plot.title = element_text(size = 15,
        face = "bold"), panel.background = element_rect(fill = "gray86"),
    plot.background = element_rect(fill = "white")) +labs(title = "10000 Replications of Mean Plant Height ",
    x = "Mean Height(Pixels) ", y = "Count", fill = "Treatment") + theme(legend.title = element_text(size = 12),
    legend.key = element_rect(fill = "gray89",
        colour = "aliceblue", linetype = "solid"),
    legend.background = element_rect(fill = "aliceblue",
        colour = "aliceblue", linetype = "dashed")) 

treatment <- boot_corn%>%
  filter(treatment == "9")

head(boot_corn)

ggplot(boot_corn, aes(x = boot_mean_height))+
  geom_histogram(binwidth = , color = "white",bins = 25) + 
  theme(panel.grid.major = element_line(linetype = "dotted"),
        
                                                                                                panel.grid.minor = element_line(size = 0.3),
                                                                                                axis.title = element_text(size = 15,
                                                                                                                          face = "bold"), plot.title = element_text(size = 15,
                                                                                                                                                                    face = "bold"), panel.background = element_rect(fill = "gray86"),
                                                                                                plot.background = element_rect(fill = "white")) +labs(title = "10000 Replications of Mean Plant Height Treatment",
                                                                                                                                                      x = "Mean Height(Pixels) ", y = "Count") + theme(legend.title = element_text(size = 12),
                                                                                                                                                                                                                           legend.key = element_rect(fill = "gray89",
                                                                                                                                                                                                                                                     colour = "aliceblue", linetype = "solid"),
                                                                                                                                                                                                                           legend.background = element_rect(fill = "aliceblue",
                                                                                                                                                                                                                                                            colour = "aliceblue", linetype = "dashed")) 

ggplot(boot_corn_control, aes(x = boot_mean_height))+
  geom_histogram(binwidth = 30, color = "white",bins = 25)+ facet_wrap(vars(treatment,genotype)) + 
  theme(panel.grid.major = element_line(linetype = "dotted"),
        
        panel.grid.minor = element_line(size = 0.3),
        axis.title = element_text(size = 15,
                                  face = "bold"), plot.title = element_text(size = 15,
                                                                            face = "bold"), panel.background = element_rect(fill = "gray86"),
        plot.background = element_rect(fill = "white")) +labs(title = "10000 Replications Mean Plant Height Control",
                                                              x = "Mean Height(Pixels) ", y = "Count", fill = "treatment") + theme(legend.title = element_text(size = 12),
                                                                                                                                   legend.key = element_rect(fill = "gray89",
                                                                                                                                                             colour = "aliceblue", linetype = "solid"),
                                                                                                                                   legend.background = element_rect(fill = "aliceblue",
                                                                                                                                                                    colour = "aliceblue", linetype = "dashed"))

  
 #Sample distribution of maize width 
boot_corn_width <- replicate(n = 10000, simplify = FALSE,
                       expr = slice_sample(corn_data, prop =  1, replace = TRUE) %>%    # same code as above
                         summarise(.groups = "keep", boot_mean_width = mean(width),
                                   boot_mean_height = mean(height),
                                   boot_cov = cov(x = width, y = height),
                                   boot_sd_width = sd(width),
                                   corr_h = cor(height, percent.necrosis),
                                   corr_w = cor(width, percent.necrosis)))%>%           # calculate proportion with mean()
  bind_rows()

#check data
boot_corn_width

# Separate control data
boot_control <- boot_corn_width%>%
  filter(treatment == "control")

#mean correlation of control height
mean_corr_h <- sum(boot_control$corr_h)/nrow(boot_control)

#mean correlation of control width
mean_corr_w <- sum(boot_control$corr_w)/nrow(boot_control)

# mean height of controls
mean_h <-sum(boot_control$boot_mean_height)/nrow(boot_control)

#mean width of controls
mean_w <-sum(boot_control$boot_mean_width)/nrow(boot_control)

#heigth standard error control
mean_h_sd <- sd(boot_control$boot_mean_height)

#width standard error control
mean_w_sd <- sd(boot_control$boot_mean_width)

# control median height and width
median_h <- median(boot_control$boot_mean_height)
median_w <-median(boot_control$boot_mean_width)

con_h_95<- mean_h - (114.3*1.96)
con_w_95 <- mean_w - (mean_w_sd*1.96)

# Confidence intervals of height and width control
con_h_95<-mean_h - con_h_95
con_w_95<- mean_w - con_w_95

mean_h
mean_w
median_h
median_w
mean_h_sd
mean_w_sd

con_h_95
con_w_95

# Isolate
boot_treatment <- boot_corn_width%>%
  filter(treatment == 9)

#boot_treatment
mean_corr_h <- sum(boot_treatment$corr_h)/nrow(boot_control)
mean_corr_w <- sum(boot_treatment$corr_w)/nrow(boot_control)
mean_h <-sum(boot_treatment$boot_mean_height)/nrow(boot_treatment)
mean_w <-sum(boot_treatment$boot_mean_width)/nrow(boot_treatment)
mean_h_sd <- sd(boot_treatment$boot_mean_height)
mean_w_sd <- sd(boot_treatment$boot_mean_width)
median_h <- median(boot_treatment$boot_mean_height)
median_w <-median(boot_treatment$boot_mean_width)

con_h_95<- mean_h - (114.3*1.96)
con_w_95 <- mean_w - (mean_w_sd*1.96)
con_h_95<-mean_h - con_h_95
con_w_95<- mean_w - con_w_95
mean_h
mean_w
median_h
median_w
mean_h_sd
mean_w_sd
con_h_95
con_w_95
median(boot_corn_)
mean_corr_h 
# Graph of mean width sample distribution
ggplot(boot_corn_width, aes(x = boot_mean_width, fill =treatment))+
  geom_histogram(binwidth = 30, color = "white",bins = 25)+ facet_wrap(vars(genotype)) +
  theme(panel.grid.major = element_line(linetype = "dotted"),
   panel.grid.minor = element_line(size = 0.3),
   axis.title = element_text(size = 15,
   face = "bold"), plot.title = element_text(size = 15,
   face = "bold"), panel.background = element_rect(fill = "gray86"),
   plot.background = element_rect(fill = "white")) +labs(title = "10000 Replications Distribution of Mean Plant Width",
   x = "Mean Width(Pixels)", y = "Count", fill = "Treatment") + theme(legend.title = element_text(size = 12),
   legend.key = element_rect(fill = "gray89",
   colour = "aliceblue", linetype = "solid"),
   legend.background = element_rect(fill = "aliceblue"))

#bootstrap of necrosis
boot_corn_necrosis <- replicate(n = 10000, simplify = FALSE,
                             expr = slice_sample(corn_data, prop =  1, replace = TRUE) %>%    # same code as above
                               summarise(.groups = "keep",boot_mean_necrosis = mean(percent.necrosis),
                                         boot_sd_necrosis = sd(percent.necrosis)))%>% # calculate proportion with mean()
  bind_rows()

#check
boot_corn_necrosis  

#Necrosis on control plants
boot_nec <-boot_corn_necrosis%>%
  filter(treatment == "control")
#check
boot_nec

#mean, median, se, of
mean_nec <- sum(boot_nec$boot_mean_necrosis)/nrow(boot_nec)
median_nec <- median(boot_nec$boot_mean_necrosis)
mean_nec_sd <- sd(boot_nec$boot_mean_necrosis)

mean_nec
median_nec
mean_nec_sd
nec_plot <- ggplot(boot_corn_necrosis, aes(x = boot_mean_necrosis, fill =treatment))+
  geom_histogram(binwidth = 0.0025,bins = 25, color = "white")+ facet_wrap(vars(genotype)) +
  theme(panel.grid.major = element_line(linetype = "dotted"),
        panel.grid.minor = element_line(size = 0.3),
        axis.title = element_text(size = 15,
        face = "bold"), plot.title = element_text(size = 15,
        face = "bold"), panel.background = element_rect(fill = "gray86"),
        plot.background = element_rect(fill = "white"))+
        labs(title = "10000 Replications Distribution of Mean Plant Necrosis",
        x = "Mean Necrosis(Percent)", y = "Count", fill = "Treatment")  + 
        theme(legend.title = element_text(size = 12),
        legend.key = element_rect(fill = "gray89",
        colour = "aliceblue", linetype = "solid"),
        legend.background = element_rect(fill = "aliceblue"))
nec_plot        
       

cov_hw<- ggplot(boot_corn_width, aes(x = boot_cov, fill =treatment))+
  geom_histogram(binwidth =5000,bins = 25, color = "white")+ facet_grid(vars(treatment)) +
  theme(panel.grid.major = element_line(linetype = "dotted"),
        panel.grid.minor = element_line(size = 0.3),
        axis.title = element_text(size = 15,
                                  face = "bold"), plot.title = element_text(size = 15,
                                                                            face = "bold"), panel.background = element_rect(fill = "gray86"),
        plot.background = element_rect(fill = "white"))+
  labs(title = "10000 Replications Distribution of Mean Height Width Covariance",
       x = "Mean Covariance", y = "Count", fill = "Treatment")  + 
  theme(legend.title = element_text(size = 12),
        legend.key = element_rect(fill = "gray89",
                                  colour = "aliceblue", linetype = "solid"),
        legend.background = element_rect(fill = "aliceblue"))
cov_hw

boot_cov_control <- boot_corn_width%>%
  filter(treatment == "13d")

mean_cov <-sum(boot_cov_control$boot_cov)/nrow(boot_cov_control)
mean_cov_sd <- sd(boot_cov_control$boot_cov)
median_cov <- median(boot_cov_control$boot_cov)
con_cov_95<- mean_cov - (19865*1.96)

con_cov_95<-mean_cov - 

mean_cov
median_cov
mean_cov_sd
mean_w_sd
con_h_95
con_w_95

boot_cov_treatment <- boot_corn_width%>%
  filter(treatment == "control")
#head(boot_cov_treatment)
mean_cov <-sum(boot_cov_treatment$boot_cov)/nrow(boot_cov_treatment)
mean_cov_sd <- sd(boot_cov_treatment$boot_cov)
median_cov <- median(boot_cov_treatment$boot_cov)
con_cov_95<- mean_cov - (21728*1.96)

con_cov_95<-mean_cov - 
  
mean_cov
median_cov
mean_cov_sd
mean_w_sd
con_h_95
con_w_95

boot_corn_width <- replicate(n = 10000, simplify = FALSE,
                       expr = slice_sample(corn_data, prop =  1, replace = TRUE))

corn_data <- data.frame(corn_data)
corn_data<-corn_data%>%
  ungroup()%>%
  group_by(treatment, day)


p <- corn_data %>%
  ggplot(aes(x = as.factor(day), y = height,color = treatment))+
  #geom_violin(width=1.4) +
  geom_boxplot(width=0.8, alpha=0.2) +
  scale_fill_viridis(discrete = TRUE) +
  theme_ipsum() +
  theme(
    legend.position="right",
    plot.title = element_text(size=11)
  ) +
  ggtitle("Genotype Height on Days 8 - 13 Analyzed by Treatment ") +
  xlab("Days Analyzed") +ylab("Height (pixels)")+
  geom_jitter(size = 0.1)
p + facet_wrap(vars(treatment)) + theme(plot.subtitle = element_text(family = "sans"),
                                                  plot.caption = element_text(family = "sans"),
                                                  axis.title = element_text(family = "sans",
                                                                            size = 4), plot.title = element_text(family = "sans")) + theme(axis.title = element_text(size = 13,
                                                                                                                                                                     face = "bold", vjust = 1))

#Permutation of 
corn_data <-read.delim("/Users/propst/Desktop/project_folder/heat_stress/H8_folder/concat_file_full_h8.txt")
summary(corn_data)
str(corn_data)

corn_data_f <- corn_data %>%
  filter(width < 2500)%>%
  filter(height < 3000)%>%
  select(1:13)

  head(corn_data_f)

# boostrap analysis of the height of maize plants
n_reps = 10000
height.boot <- replicate(n = n_reps , simplify = FALSE,
                       expr  = corn_data_f %>%
                         group_by(treatment) %>%
                         slice_sample(prop = 1, replace = TRUE) %>%
                         group_by(treatment)%>%
                         summarise(mean_height = mean(height))%>%
                         pivot_wider(names_from = treatment, values_from = mean_height)%>%
                         mutate(nonpref_minus_pref = `9` -  control)) %>%
  bind_rows()

height.boot
height.boot%>%
  summarise(se_height = sd(`9`))
# Check bootstrap data
height.boot%>%
  ungroup()%>%
  ggplot(aes(x = `9`))+
  geom_histogram(binwidth = 2)


# first permutation of observed data
one.perm <- dplyr::select(corn_data_f,treatment, height)%>%
  mutate(perm_treatment = sample(treatment, size = n(), replace = FALSE))

one.perm_genotype <- dplyr::select(corn_data_f,genotype,treatment, height)%>%
  mutate(perm_treatment = sample(treatment, size = n(), replace = FALSE))

one.perm_genotype

head(one.perm)

# difference between the mean heights of the permuted heights based on treatment
perm.diff <- one.perm %>%
  group_by(treatment) %>%
  summarise(mean_height = mean(height))%>%
  summarise(diff_height = diff(mean_height))
pull(perm.diff)
perm.diff

perm.diff_genotype <- one.perm_genotype %>%
  group_by(genotype, treatment)%>%
  summarise(mean_height = mean(height))%>%
  mutate(genotype = unique(genotype))%>%
  mutate(diff_height = diff(mean_height))%>%
  ungroup()

perm.diff_genotype<- perm.diff_genotype%>%
  group_by(genotype)
perm.diff_genotype
pull(perm.diff_genotype)

perm.diff

# 10000 permutations of the observed data to generate a null distribution 
perm_reps   <- 10000

many.perms_genotype <- replicate(n = perm_reps, simplify = FALSE,
                        expr  = corn_data_f %>% 
                          dplyr::select(genotype, treatment, height)%>%
                          dplyr::mutate(perm_treatment = sample(treatment, size = n(), replace = FALSE)) %>%
                          group_by(genotype,) %>%
                          summarise(mean_height = mean(height))%>%
                          ungroup()%>%
                          pivot_wider(names_from = perm_treatment, values_from = mean_height)%>%
                          mutate(nonpref_minus_pref = `9` -  control)) %>%
                          
  bind_rows()
head(many.perms_genotype)
many.perms <- replicate(n = perm_reps, simplify = FALSE,
                        expr  = corn_data_f %>% 
                          dplyr::select(treatment, height)%>%
                          dplyr::mutate(perm_treatment = sample(treatment, size = n(), replace = FALSE)) %>%
                          group_by(perm_treatment) %>%
                          summarise(mean_height = mean(height))%>%
                          pivot_wider(names_from = perm_treatment, values_from = mean_height)%>%
                          mutate(nonpref_minus_pref = `9` -  control)) %>%
  bind_rows()

corn
many.perms_genotypes <- replicate(n = perm_reps, simplify = FALSE,
                        expr  = corn_data_f %>% 
                          dplyr::select(treatment, height, genotype)%>%
                          dplyr::mutate(perm_treatment = sample(treatment, size = n(), replace = FALSE)) %>%
                          group_by(perm_treatment) %>%
                          summarise(mean_height = mean(height)))%>%
  bind_rows()

head(many.perms)
rename(many.perms, '9' = "alternative")
# Null Data
colnames(many.perms) <- c("alternative", "control", "diff_height")
  head(many.perms_genotypes)
  

mean(many.perms$alternative)
mean(many.perms$control)
  
many.perms%>%
  summarise(mean_height_control = mean(control),
            mean_height_treatment = mean(alternative),
            se          = sd(control),
            se_treatment         = sd(alternative))
head(many.perms)

#Plot null distribution 
ggplot(many.perms, aes(x = diff_height)) +
  geom_histogram(bins = 30, color = "white", fill = "blue")+
  labs(title = "Difference in Height Distribution")+
  geom_vline(xintercept = pull(perm.diff), color = "red", lty = 2)+
  geom_vline(xintercept = pull(-perm.diff), color = "red", lty = 2)+
  annotate( x = pull(-perm.diff),y =10, hjust = -0.25, geom = "label", label = "obs", color = "red", alpha = .4)+
  annotate( x = pull(perm.diff),y =10, hjust = 1, geom = "label", label = "obs", color = "red", alpha = .4)


ggplot(many.perms_genotypes, aes(x = mean_height)) +
  geom_histogram(bins = 30, color = "white", fill = "black")+
  labs(title = "Permutation Height Distribution")
  #geom_vline(xintercept = pull(perm.diff), color = "red", lty = 2)+
  #geom_vline(xintercept = pull(-perm.diff), color = "red", lty = 2)+
  #annotate( x = pull(-perm.diff),y =10, hjust = -0.25, geom = "label", label = "obs", color = "red", alpha = .4)+
  #annotate( x = pull(perm.diff),y =10, hjust = 1, geom = "label", label = "obs", color = "red", alpha = .4)

# Measure uncertainty 
boot_corn
height.uncertainty <- boot_corn %>% 
  group_by(treatment) %>%
  summarise(se = sd(boot_mean_height),
            lower_95_ci = quantile(boot_mean_height, prob = 0.025),
            upper_95_ci = quantile(boot_mean_height, prob = 0.975))

height.uncertainty


many.perm.diffs <- many.perms %>% 
  mutate(abs_obs_dif = control,
         abs_perm_dif = alternative,
         as_or_more_extreme = abs_perm_dif >= abs_obs_dif)
many.perm.diffs

head(many.perms)
#plot of difference in mean height
ggplot(many.perm.diffs, aes(x = abs_perm_dif)) +
  geom_histogram(bins = 50, color = "white")    +  
  scale_fill_manual(values = c("grey","black")) +
  theme_light()                                 +
  theme(legend.position = "bottom")             + 
  labs(title = "Permuted Distribution of Maize height")         +
  #geom_vline(xintercept = c(925 +24.25, 925 - 24.25), color = "lightblue") +
  #annotate(x = c(925 +24.25, 925 - 24.25), y = 800, geom = "label", color = "lightblue",label = "Observed" ,alpha = .4)+
  scale_y_continuous(limits = c(0,700)) + theme(axis.line = element_line(size = 1),
    axis.ticks = element_line(size = 1)) +labs(x = "Mean Difference in Height (pixels)",
    y = "Count")

#p_value = 0.00484. Reject null hypothesis
pnorm(q = 902.75, mean = 927,sd = 9.47)
1 - pnorm(q = 951.25, mean = 927,sd = 9.47)


corn_data <- corn_data_f
# Make a linear model and look at Avova analysis

#organize in to linear model based on height, treatment and genotype
corn_data.lm_h <- lm(data = corn_data, formula = height ~ treatment+genotype)
corn_data.lm_w <- lm(data = corn_data, formula = width ~ treatment+genotype)
corn_data.lm_pn <- lm(data = corn_data, formula = percent.necrosis ~ treatment+genotype)

corn_data.lm_h <- lm(data = corn_data, formula = height ~ treatment)
corn_data.lm_w <- lm(data = corn_data, formula = width ~ treatment)
corn_data.lm_pn <- lm(data = corn_data, formula = percent.necrosis ~ treatment)

corn_data.lm_h <- lm(data = corn_data, formula = height ~ genotype)
corn_data.lm_pn <- lm(data = corn_data, formula = percent.necrosis ~ treatment+genotype)


corn_data.lm
corn_data<- corn_data%>%
  group_by(treatment)
#make a linear model comparing 2 physical traits like height and width
mean_corn<-corn_data%>%
  summarise(mean = mean(height))
mean_corn
ggplot(data = corn_data, aes(x = treatment, y = height, color = treatment))+
  geom_point(alpha = 0.5) + geom_jitter(width = 0.25 ) + stat_summary(fun= mean, geom = "crossbar", color = "red", position = "identity")+
  theme(panel.grid.major = element_line(colour = "gray93",
    linetype = "blank"), panel.grid.minor = element_line(linetype = "dashed"),
    panel.background = element_rect(fill = "gray94")) +labs(title = "Mean Plant Height Based On Treatment",
    x = "Treatment", y = "Height (pixels)")

ggplot(data = corn_data, aes(x = genotype, y = height, color = treatment, shape = treatment))+
  geom_sina(alpha = 0.5)

t.test(data = corn_data, height ~ treatment)

summary(corn_data.lm_w)
Anova( corn_data.lm, type = "II")
Anova(corn_data.lm)
autoplot(corn_data.lm_h)
aov <- aov(height ~ treatment + genotype, corn_data) %>% TukeyHSD()
aov

mean_perm <- mean(many.perms$mean_height)

head(many.perms)
ggplot(many.perms, aes(x = mean_height))+
  geom_histogram(binwidth = 2, color = "white",bins = 25) + 
  theme(panel.grid.major = element_line(linetype = "dotted"),
        panel.grid.minor = element_line(size = 0.3),
        axis.title = element_text(size = 15,face = "bold"), 
        plot.title = element_text(size = 15,face = "bold"), panel.background = element_rect(fill = "gray86"),
        plot.background = element_rect(fill = "white")) +labs(title = "10000 Replications of Mean Plant Height ",
        x = "Mean Height(Pixels) ", y = "Count", fill = "Treatment") + theme(legend.title = element_text(size = 12),
        legend.key = element_rect(fill = "gray89",
        colour = "aliceblue", linetype = "solid"),
        legend.background = element_rect(fill = "aliceblue",
        colour = "aliceblue", linetype = "dashed"))+
        geom_vline(xintercept = (mean_perm + (pull(perm.diff)/2)), color = "red", lty = 2)+
        geom_vline(xintercept = (mean_perm - (pull(perm.diff)/2)), color = "red", lty = 2)+
        annotate( x = mean_perm + (pull(perm.diff)/2),y =10, hjust = -0.25, geom = "label", label = "obs", color = "red", alpha = .4)+
        annotate( x = (mean_perm - (pull(-perm.diff)/2)),y =10, hjust = 1, geom = "label", label = "obs", color = "red", alpha = .4)+
        facet_grid(vars(c(genotype)))
                                  
                                                                                                                                                                                                                                                     
                                                                                                                                                                                                                           
(610 - 684)^2
5476/684
