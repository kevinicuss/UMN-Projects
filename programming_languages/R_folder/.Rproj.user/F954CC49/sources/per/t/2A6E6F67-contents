days <- read.delim("~/Documents/GitHub/R_problems/days.csv", comment.char="#")
#filtering Days and Trait Columns from datafile
sorted_days <- days%>%
  select(Experiment,Day, Trait)%>%
  na.omit(days)%>%
  filter(Experiment == 17, Day>=7, Day<=21)%>%
  group_by(Day)%>%
  arrange(Day) 
sorted_days


list_days<-data.frame(sorted_days)
boxplot <- ggplot(list_days, aes(x = factor(Day), y = Trait)) +
  xlab("Day") +
  ylab("Height(Pixels)") +
  ggtitle("Experiment 17 Height") +
  theme(legend.position="none")
boxplot + geom_boxplot(aes(color = factor(Day))) + geom_jitter(aes(color = factor(Day)), size = 0.3)

                  

 



  
    
  
  
  
  
  


