# Clear current environment
rm(list=ls())
setwd("~/Desktop/Spring 23/BIOL354L")
library(ggplot2)
library(tidyr)
library(dplyr)
library(cowplot)
# Read in CSV file
control <- read.csv("koi behavior experiment - Control F.csv")
behavior <- read.csv("koi behavior experiment - crane-koi-human.csv")
# If the raw CSV uses the original misspelled column name, standardize it before analysis:
behavior <- behavior %>% rename(Flee = Flea)
# Convert species into factors
behavior$Species<-as.factor(behavior$Species)
head(behavior)
# Aggregate behavior data into total counts
behaviortotal <- behavior %>% 
  group_by(Species) %>%
  summarize(Approach=sum(Approach),
            Flee=sum(Flee),
            unbothered=sum(unbothered))
# Initial plot of behavior results
behaviorplot <- behaviortotal %>% 
  pivot_longer(cols=c("Approach","Flee","unbothered"),
               names_to="Behavior", values_to="TotalOccurrence")
behaviorplot$Behavior<-factor(behaviorplot$Behavior,
                          levels=c("Approach","Flee","unbothered"))
head(behaviorplot)
ggplot(behaviorplot, aes(x=Species, y=TotalOccurrence, fill=Behavior))+
  geom_col()+
  scale_fill_viridis_d(option="C")+ 
  theme_bw()+
  ggtitle("Koi behavior: human vs. crane")+
  labs(x="Species",y="Count",fill="Behavior")+
  scale_x_discrete(guide = guide_axis(n.dodge=2))
# Calculate relative proportions
behaviorratio<-behavior %>% 
  filter(koi.count>0) %>% #Ensures we don't divide by zero
  mutate(ApproachPercent=Approach/koi.count*100,
         FleePercent=Flee/koi.count*100,
         unbotheredPercent=unbothered/koi.count*100) %>%
  group_by(Species) %>%
  summarize(Approach=mean(ApproachPercent),
            Flee=mean(FleePercent),
            unbothered=mean(unbotheredPercent))
# Reformatting the data 
behaviorplot2 <- behaviorratio %>% 
  pivot_longer(cols=c("Approach","Flee","unbothered"),
               names_to="behavior", values_to = "Percent") %>%
  mutate(behavior = factor(behavior,
                           levels=c("Approach","Flee","unbothered")))
head(behaviorplot2)
ggplot(behaviorplot2, aes(x=Species, y=Percent, fill=behavior))+
  geom_col()+
  scale_fill_viridis_d(option="C")+
  theme_bw()+
  ggtitle("Relative Behaviors")+
  labs(x="Species",y="Proportion (%)",fill="Behavior")+
  scale_x_discrete(guide = guide_axis(n.dodge=2))
# Chi-square test comparing three behavior-count categories between two stimulus conditions.
# For a 2-by-3 table, df = (2 - 1) * (3 - 1) = 2.
behavior_counts <- behaviortotal %>%
  select(Species, Approach, Flee, unbothered)

behavior_matrix <- as.matrix(behavior_counts[, c("Approach", "Flee", "unbothered")])
rownames(behavior_matrix) <- behavior_counts$Species

koi_chisq <- chisq.test(behavior_matrix)
koi_chisq
koi_chisq$expected
