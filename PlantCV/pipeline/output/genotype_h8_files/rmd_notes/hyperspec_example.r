---
  title: "Run2-data"
author: "AaAaaA"
date: "2022-08-02"
output: html_document
---
  
  ```{r setup, include=FALSE}
knitr::opts_chunk$set(echo = TRUE)
library(tidyverse)
library(lightr)
library(plotly)
library(cowplot)
library(reshape2)
library(stringr)
```

## Set dirs

```{r dirs}
dir_kev = "/Users/quino070/Hyperspec/Bellwether/bellwether_handheld_hyper_round2/kevin/"
lk = length(dir(path = dir_kev)) #result: 1034
files_kev = file.info(dir(path=dir_kev, 
                          full.names = T))
files_kev$ids = row.names(files_kev)
files_kev = files_kev[order(files_kev$mtime),]
files_kev = files_kev$ids

dir_jul = "/Users/quino070/Hyperspec/Bellwether/bellwether_handheld_hyper_round2/julian/"
lj = length(dir(path = dir_jul)) #result: 745
files_jul = file.info(dir(path=dir_jul, 
                          full.names = T))
files_jul$ids = row.names(files_jul)
files_jul = files_jul[order(files_jul$mtime),]
files_jul = files_jul$ids
```

## Dimensions

```{r dims}
test_kev = lr_parse_generic(files_kev[1])[[1]]
wl_k= test_kev$wl
test_jul = lr_parse_generic(files_jul[1])[[1]]
wl_j = test_jul$wl
joint = Reduce(intersect, list(wl_k, wl_j))
wl = length(joint)
```

#Metadata
```{r metadata}
create_df = function(files_dir, sampler_name){
  data_sam = data.frame(matrix(ncol=4, nrow=0))
  colnames(data_sam)= c("ID","Device", "Wavelength", "Reflectance")
  for(i in 1:length(files_dir)){
    temp=lr_parse_generic(files_dir[i])[[1]]
    temp = temp[,c(2,2,1,5)]
    colnames(temp)= colnames(data_sam)
    start = which(temp$Wavelength==joint[1])
    end = which(temp$Wavelength==joint[length(joint)])
    temp = temp[start:end,]
    data_sam = rbind(data_sam, temp)
  }
  samps = str_extract(files_dir, "Ea[A-z,0-9]+")
  data_sam$ID = rep(samps, each=length(joint))
  data_sam$Device = sampler_name
  
  return(data_sam) 
}

data_kev = create_df(files_kev, "Kevin")
data_jul = create_df(files_jul, "Julian")
```

## Merging data
Reshaping to wide format to fill in the other ID variables
```{r}
long_format = as.data.frame(rbind(data_kev, data_jul))
wide_format = reshape(long_format, direction="wide", 
                      idvar=c("ID","Device"), timevar = "Wavelength", 
                      v.names ="Reflectance")
colnames(wide_format) = c("ID","Device", joint)
rownames(wide_format) = NULL 
```

# Labelling reps, samples, genotypes and treatments
```{r}
dics = read.csv("/Users/quino070/Hyperspec/Bellwether/R1_genotypes.csv")
dics$genotype = substr(dics$genotype, 2,3)
treatments = c("AA"="H", "AB"="DH", "BC"="NH", "BD"="PH")
line = vector()
treatment = vector()
for(i in 1:nrow(wide_format)){
  gen = as.numeric(substr(wide_format[i,1], 3, 5))
  line = c(line, dics[which(dics$genotype==gen)[1],1])
  treat = substr(wide_format[i,1], 6, 7)
  treatment = c(treatment, treatments[substr(wide_format[i,1], 6,7)][[1]])
}
wide_format$Line=line
wide_format$Treatment = treatment

label_sams = function(df){
  sams = vector()
  for (i in 1:nrow(df)){
    sam = str_sub(df[i,1], start=-1)
    if (grepl("^[0-9]", sam)==TRUE){ sam="a"}
    sams = c(sams,sam)
  }
  df$Sample = sams
  return(df)
}
wide_format = label_sams(wide_format)
wide_format$Sample = toupper(wide_format$Sample)

label_reps = function(df){
  reps = vector()
  for (i in 1:nrow(df)){
    rep = str_sub(wide_format[i,1], start=8, end=13)
    reps = c(reps,rep)
  }
  df$Replicate = reps
  return(df)
}
wide_format = label_reps(wide_format)
wide_format = wide_format[,c(1, 1671,1672,1674,1673, 2:1670)]
wide_format = wide_format[with(wide_format, order(ID,Line, Replicate, Treatment, Sample, Device)),]
rownames(wide_format) = NULL
```

## Saving the dataframe
```{r}
write.csv(wide_format, "Run2_full_wide_format.csv")
long_format = reshape(wide_format, direction = 'long', idvar = c(1:6), 
                      timevar = "Wavelength", v.names = "Reflectance",
                      varying = list(names(wide_format)[7:ncol(wide_format)]),
                      times=names(wide_format)[7:ncol(wide_format)])
long_format = long_format[order(long_format$ID),]
rownames(long_format) = NULL
long_format$Wavelength = as.numeric(substring(long_format$Wavelength, 13))
write.csv(long_format, "Run2_full_long_format.csv")


```

#Graphing
```{r}
ggplot(data=long_format, aes(Wavelength, y=Reflectance))+
  geom_point(aes(color=Treatment), size=0.1)
```



## QCing data
Trimming edges first.
```{r, fig.width=15, fig.height=5}
long_trimmed = long_format %>%
  group_by(Line, Replicate, Treatment, Sample, Device) %>%
  filter(between(Wavelength,475,950))

ggplot(data=long_trimmed, aes(Wavelength, y=Reflectance))+
  geom_point(aes(color=Treatment), size=0.1)
```

Now normalizing
```{r, fig.width=15, fig.height=5}
norm_scale = mutate(long_trimmed, Normalized_Reflectance=Reflectance/max(Reflectance))
norm_scale = norm_scale[,-1]
ggplot(norm_scale, aes(x=as.numeric(Wavelength), y=Normalized_Reflectance))+
  geom_point(aes(color=Treatment), size=0.1)
```

Saving normalized dfs
```{r}
write.csv(norm_scale, "Run2_normalized_long.csv", row.names = FALSE)
wide_norm = reshape(as.data.frame(norm_scale[,-8]), direction="wide", 
                    idvar=c(1:6) , timevar = "Wavelength", 
                    v.names ="Normalized_Reflectance")
names(wide_norm)[7:ncol(wide_norm)] = substr(names(wide_norm)[7:ncol(wide_norm)], 24, nchar(names(wide_norm)[7:ncol(wide_norm)]))
write.csv(wide_norm, "Run2_normalized_wide.csv", row.names=FALSE)
```

#Cleaning further
```{r}
run2_long = read.csv("Run2_normalized_long.csv")
run2_wide = read.csv("Run2_normalized_wide.csv")
names(run2_wide)[7:ncol(run2_wide)] = substr(names(run2_wide)[7:ncol(run2_wide)], 2, nchar(names(run2_wide)[7:ncol(run2_wide)]))
run2_long = run2_long[,-8]
names(run2_long)[8] = "Reflectance"
run2_long$Replicate = as.character(run2_long$Replicate)
run2_long_bkup = run2_long

run2_wide$Replicate = as.character(run2_wide$Replicate)
run2_wide_bkup = run2_wide
```

## Getting super goofy spectra out
If the max value is between 600 and 700 nm, it's a goofy outlier, take it out.
```{r}
run2_wide[,c(1:6,257:457)] %>% filter_all(any_vars(. %in% 1))

run2_wide = run2_wide[-which(run2_wide$Replicate=="115830" & run2_wide$Sample=="A" | run2_wide$Replicate=="115838" & run2_wide$Sample=="B"),]

run2_long = run2_long[-which(run2_long$Replicate=="115830" & run2_long$Sample=="A" | run2_long$Replicate=="115838" & run2_long$Sample=="B"),]
```

# Run once again
```{r}
gps = run2_long %>% group_by(Line, Treatment)
groups = group_split(gps)
gps = lapply(groups, function(groups){ggplot(groups, aes(Wavelength, Reflectance)) + geom_point(aes(color=Replicate)) + xlab(paste(groups$Line, groups$Treatment))})

```

#Peak 550 filtering
```{r, fig.width=20, fig.height=20}
#Extract peak from wide df
gps_fil_wide = run2_wide %>% group_by(Line, Treatment)
groups_fil_wide = group_split(gps_fil_wide)
groups_fil_wide = lapply(groups_fil_wide, function(x){x = x[,c(1:6, 157)]})
peak_550_sd = lapply(groups_fil_wide, function(x){sd(x$`550`)})
peak_550_av = lapply(groups_fil_wide, function(x){mean(x$`550`)})


withpeak550 = function(list_of_plots, num_sds=1.5){
  peak = list()
  for (i in 1:187){
  avsd = data.frame(x=rep(550, each=3), y=c(peak_550_av[[i]]-(peak_550_sd[[i]]*num_sds), peak_550_av[[i]], peak_550_av[[i]]+(peak_550_sd[[i]]*num_sds)))
  ttl = as.character(round(peak_550_sd[[i]], 7)) 
  plt = list(list_of_plots[[i]] + geom_line(data=avsd, aes(x,y)) + geom_point(data=avsd, aes(x,y)) + ggtitle(paste("sd = ", ttl)))
  peak = append(peak, plt)
  }
  return(peak)
}

peaks = withpeak550(gps)

# plot_grid(plotlist=peaks[1:20], nrow=5, ncol=4)
# plot_grid(plotlist=peaks[21:40], nrow=5, ncol=4)
# plot_grid(plotlist=peaks[41:60], nrow=5, ncol=4)
# plot_grid(plotlist=peaks[61:80], nrow=5, ncol=4)
# plot_grid(plotlist=peaks[81:100], nrow=5, ncol=4)
# plot_grid(plotlist=peaks[101:120], nrow=5, ncol=4)
# plot_grid(plotlist=peaks[121:140], nrow=5, ncol=4)
# plot_grid(plotlist=peaks[141:160], nrow=5, ncol=4)
# plot_grid(plotlist=peaks[161:180], nrow=5, ncol=4)
# plot_grid(plotlist=peaks[181:187], nrow=4, ncol=2)
```


```{r, fig.width=20, fig.height=20}
#outliers = groups_fil_wide[outs]
####Trying with all
outliers = groups_fil_wide


outlier_boxes = lapply(outliers, function(x){ggplot(x, aes(x=Replicate, y=`550`)) +geom_boxplot(show.legend = F) + geom_jitter(aes(colour=Replicate), show.legend = F) + xlab(paste(x$Line, x$Treatment)) + ylab("550 peaks")+ geom_text(label=x$Sample, hjust=2)})

out_sd = lapply(outliers, function(x){ sd(x$`550`)})
out_av = lapply(outliers, function(x){ mean(x$`550`)})

for_out_reps = function(list_of_plots){
  peak = list()
  for (i in 1:length(list_of_plots)){
  plt = list(list_of_plots[[i]] + geom_hline(yintercept = out_av[[i]]) + geom_hline(yintercept = out_av[[i]]+ (out_sd[[i]]*1.5)) + geom_hline(yintercept = out_av[[i]] - (out_sd[[i]]*1.5))) 
  peak = append(peak, plt)
  }
  return(peak)
}

boxes = for_out_reps(outlier_boxes)
```
#Filtering out
```{r}
box_max = lapply(boxes, function(x){x[["layers"]][[5]][["data"]][["yintercept"]]})
box_max = unlist(box_max)
box_min = lapply(boxes, function(x){x[["layers"]][[6]][["data"]][["yintercept"]]})
box_min = unlist(box_min)


final_outliers = function(list_of_outs){
  df = data.frame()
  for (i in 1:length(box_max)){
    index = which(round(list_of_outs[[i]]$`550`, 8) > round(box_max[i], 8) | round(list_of_outs[[i]]$`550`, 8) < round(box_min[i], 8))
    df = rbind(df, list_of_outs[[i]][index,])
  }
  return(df)
}

final_outliers = final_outliers(outliers)
final_outliers = final_outliers[,4:5]


  indices = vector()
  for (i in 1:nrow(final_outliers)){
    ind = which(run2_wide$Replicate==as.character(final_outliers[i,1]) & run2_wide$Sample==as.character(final_outliers[i,2]))
    indices = c(indices, ind)
  }

filtered_wide = run2_wide[-indices,]
```

# New dbs
```{r}
filtered_long = reshape(filtered_wide, direction = 'long', idvar = c(1:6), 
                         timevar = "Wavelength", v.names = "Reflectance",
                         varying = list(names(filtered_wide)[7:ncol(filtered_wide)]),
                         times=names(filtered_wide)[7:ncol(filtered_wide)])
row.names(filtered_long) = NULL
filtered_long = filtered_long[order(filtered_long$Line, filtered_long$Treatment, filtered_long$Replicate, filtered_long$Sample),]
```


```{r, fig.width=20, fig.height=20}
filtered_long$Wavelength = as.numeric(filtered_long$Wavelength)
groups_filtered_final = filtered_long %>% group_by(Line, Treatment) %>% group_split()
gps_filtered_final = lapply(groups_filtered_final, function(x){ggplot(x, aes(Wavelength, Reflectance)) + geom_point(aes(color=Replicate)) + xlab(paste(x$Line, x$Treatment))})
newpeak = withpeak550(gps_filtered_final)

# plot_grid(plotlist=newpeak[1:20], nrow=5, ncol=4)
# plot_grid(plotlist=newpeak[21:40], nrow=5, ncol=4)
# plot_grid(plotlist=newpeak[41:60], nrow=5, ncol=4)
# plot_grid(plotlist=newpeak[61:80], nrow=5, ncol=4)
# plot_grid(plotlist=newpeak[81:100], nrow=5, ncol=4)
# plot_grid(plotlist=newpeak[101:120], nrow=5, ncol=4)
# plot_grid(plotlist=newpeak[121:140], nrow=5, ncol=4)
# plot_grid(plotlist=newpeak[141:160], nrow=5, ncol=4)
# plot_grid(plotlist=newpeak[161:180], nrow=5, ncol=4)
# plot_grid(plotlist=newpeak[181:187], nrow=4, ncol=2)

```


#Second filter?

```{r}
sumpeak = as.data.frame(unlist(peak_550_sd))
sd_out = boxplot(sumpeak)
sd_out = sd_out$out
```

```{r, fig.width=20, fig.height=20}
peak_550_sd = unlist(peak_550_sd)
outs = vector()
for (i in sd_out){
  o = which(round(peak_550_sd, 9) == round(i, 9))
  outs = c(outs, o)
}
newpeak = withpeak550(gps_filtered_final, num_sds = 1)

plot_grid(plotlist=newpeak[outs], nrow=7, ncol=2)

```

Now focusing on those 13 sd outliers only
```{r, fig.width=20, fig.height=20}
groups_fil_wide =  filtered_wide %>% group_by(Line, Treatment) %>% group_split()
groups_fil_wide = lapply(groups_fil_wide, function(x){x = x[,c(1:6, 157)]})


outliers = groups_fil_wide[outs]

outlier_boxes = lapply(outliers, function(x){ggplot(x, aes(x=Replicate, y=`550`)) +geom_boxplot(show.legend = F) + geom_jitter(aes(colour=Replicate), show.legend = F) + xlab(paste(x$Line, x$Treatment)) + ylab("550 peaks")+ geom_text(label=x$Sample, hjust=2)})

# out_sd = lapply(outliers, function(x){ sd(x$`550`)})
# out_av = lapply(outliers, function(x){ mean(x$`550`)})
out_sd = peak_550_sd[outs]
out_av = unlist(peak_550_av)[outs]

for_out_reps = function(list_of_plots){
  peak = list()
  for (i in 1:length(list_of_plots)){
  plt = list(list_of_plots[[i]] + geom_hline(yintercept = out_av[i]) + geom_hline(yintercept = out_av[i]+ (out_sd[i]*1)) + geom_hline(yintercept = out_av[i] - (out_sd[i]*1))) 
  peak = append(peak, plt)
  }
  return(peak)
}

boxes = for_out_reps(outlier_boxes)
plot_grid(plotlist=boxes, nrow=7, ncol=2)
```


#Filtering out
```{r}
box_max = lapply(boxes, function(x){x[["layers"]][[5]][["data"]][["yintercept"]]})
box_max = unlist(box_max)
box_min = lapply(boxes, function(x){x[["layers"]][[6]][["data"]][["yintercept"]]})
box_min = unlist(box_min)


final_outliers = function(list_of_outs){
  df = data.frame()
  for (i in 1:length(box_max)){
    index = which(round(list_of_outs[[i]]$`550`, 8) > round(box_max[i], 8) | round(list_of_outs[[i]]$`550`, 8) < round(box_min[i], 8))
    df = rbind(df, list_of_outs[[i]][index,])
  }
  return(df)
}

final_outliers = final_outliers(outliers)
final_outliers = final_outliers[,4:5]


  indices = vector()
  for (i in 1:nrow(final_outliers)){
    ind = which(filtered_wide$Replicate==as.character(final_outliers[i,1]) & filtered_wide$Sample==as.character(final_outliers[i,2]))
    indices = c(indices, ind)
  }

filtered_wide = filtered_wide[-indices,]
```

# New dbs
```{r}
filtered_long = reshape(filtered_wide, direction = 'long', idvar = c(1:6), 
                         timevar = "Wavelength", v.names = "Reflectance",
                         varying = list(names(filtered_wide)[7:ncol(filtered_wide)]),
                         times=names(filtered_wide)[7:ncol(filtered_wide)])
row.names(filtered_long) = NULL
filtered_long = filtered_long[order(filtered_long$Line, filtered_long$Treatment, filtered_long$Replicate, filtered_long$Sample),]
```


```{r, fig.width=20, fig.height=20}
filtered_long$Wavelength = as.numeric(filtered_long$Wavelength)
groups_filtered_final = filtered_long %>% group_by(Line, Treatment) %>% group_split()
gps_filtered_final = lapply(groups_filtered_final, function(x){ggplot(x, aes(Wavelength, Reflectance)) + geom_point(aes(color=Replicate)) + xlab(paste(x$Line, x$Treatment))})
newpeak = withpeak550(gps_filtered_final)

# plot_grid(plotlist=newpeak[1:20], nrow=5, ncol=4)
# plot_grid(plotlist=newpeak[21:40], nrow=5, ncol=4)
# plot_grid(plotlist=newpeak[41:60], nrow=5, ncol=4)
# plot_grid(plotlist=newpeak[61:80], nrow=5, ncol=4)
# plot_grid(plotlist=newpeak[81:100], nrow=5, ncol=4)
# plot_grid(plotlist=newpeak[101:120], nrow=5, ncol=4)
# plot_grid(plotlist=newpeak[121:140], nrow=5, ncol=4)
# plot_grid(plotlist=newpeak[141:160], nrow=5, ncol=4)
# plot_grid(plotlist=newpeak[161:180], nrow=5, ncol=4)
# plot_grid(plotlist=newpeak[181:188], nrow=4, ncol=2)

```


Subsetting filtered out spectra
```{r}
write.csv(filtered_wide,"R2_filt_wide.csv")
write.csv(filtered_long, "R2_filt.csv")
removed_wide = setdiff(run2_wide_bkup, filtered_wide)
write.csv(removed_wide, "Run2-removed_wide.csv")
filtered_long$Wavelength = as.numeric(filtered_long$Wavelength)
run2_long_bkup$Replicate = as.character(run2_long_bkup$Replicate)
removed_long = setdiff(run2_long_bkup, filtered_long)
write.csv(removed_long, "Run2-removed-long.csv")
```

# All filtered spectra together now
```{r, fig.height=8, fig.width=20}
f = ggplot(filtered_long, aes(x=Wavelength, y=Reflectance)) + geom_point(aes(color=Treatment)) + ggtitle("Filtered spectra")
r = ggplot(run2_long_bkup, aes(x=Wavelength, y=Reflectance)) + geom_point(aes(color=Treatment)) + ggtitle("Unfiltered spectra")
plot_grid(r, f, nrow=1, ncol=2)
```
#174 spectra removed. Hmmmm, that's kinda a lot but ok






