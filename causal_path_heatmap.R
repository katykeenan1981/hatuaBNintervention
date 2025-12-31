library(pcalg)
library(dplyr)
library(dplyr)
library(bnlearn)
library(tibble)
library(mice)
library(Rgraphviz)
library(igraph)
library(tidyverse)
library(readxl)
library(ggplot2)
library(ggpubr)
library(ggcorrplot)
library(vcd)
library(corrplot)
library(matrixStats)
library(dagitty)
library(SEMgraph)
library(MatchIt)
library(causaleffect)

count_heatmap <- read_csv("~/myphd/HATUA_Chapter/review_202507/figures/causal_path_pheno.csv")
count_heatmap <- count_heatmap %>% pivot_longer(cols=2:10,names_to = "Type",values_to = "Frequency")

count_heatmap$Type <- factor(count_heatmap$Type, 
                             levels = c("with_site_overall", "with_site_female", "with_site_male",
                                        "without_site_overall", "without_site_female", "without_site_male",
                                        "no_site_no_hospital_level_overall", "no_site_no_hospital_level_female",  "no_site_no_hospital_level_male"))
colnames(count_heatmap)[1] <- "variables"
count_heatmap$variables[count_heatmap$variables == "hospital_level"] <- "Hospital level"
count_heatmap$variables[count_heatmap$variables == "took_ab"] <- "Recent AB use"
count_heatmap$variables[count_heatmap$variables == "took_othermed"] <- "Recent non-AB medication"
count_heatmap$variables[count_heatmap$variables == "doctor_only"] <- "Advice dr only"
count_heatmap$variables[count_heatmap$variables == "drugshop"] <- "Used drug shop"
count_heatmap$variables[count_heatmap$variables == "heardabout_UTI"] <- "Heard of UTI"
count_heatmap$variables[count_heatmap$variables == "utisymptoms_doctor"] <- "Recurrent UTI"
count_heatmap$variables[count_heatmap$variables == "gut_related"] <- "Gut related"
count_heatmap$variables[count_heatmap$variables == "misuse_ab"] <- "Misuse AB"
count_heatmap$variables[count_heatmap$variables == "aware_AMR"] <- "Aware of AMR"
count_heatmap$variables[count_heatmap$variables == "chronic_disease"] <- "Chronic disease"
count_heatmap$variables[count_heatmap$variables == "private_washingwater"] <- "Private washing water"
count_heatmap$variables[count_heatmap$variables == "private_drinkingwater"] <- "Private drinking water"
count_heatmap$variables[count_heatmap$variables == "protect_washingwater"] <- "Protect washing water"
count_heatmap$variables[count_heatmap$variables == "protect_drinkingwater"] <- "Protect drinking water"
count_heatmap$variables[count_heatmap$variables == "health_cost"] <- "Healthcare affordability"
count_heatmap$variables[count_heatmap$variables == "UTI_stigma"] <- "UTI stigma"
count_heatmap$variables[count_heatmap$variables == "uti_path"] <- "UTI path"
count_heatmap$variables[count_heatmap$variables == "deprived_assets"] <- "Deprived assets"
count_heatmap$variables[count_heatmap$variables == "overcrowded"] <- "Overcrowding"
count_heatmap$variables[count_heatmap$variables == "antibiotic_knowledge"] <- "AB knowledge"
count_heatmap$variables[count_heatmap$variables == "workingstatus"] <- "Working status"
count_heatmap$variables[count_heatmap$variables == "gender"] <- "Gender"
count_heatmap$variables[count_heatmap$variables == "site"] <- "Site"
count_heatmap$variables[count_heatmap$variables == "toilet"] <- "Toilet"
count_heatmap$variables[count_heatmap$variables == "education"] <- "Education"
count_heatmap$variables[count_heatmap$variables == "age"] <- "Age"
count_heatmap$variables[count_heatmap$variables == "marital_status"] <- "Marital status"
count_heatmap$variables[count_heatmap$variables == "hospital_contact"] <- "Hospital contact"

count_heatmap$variables <- factor(count_heatmap$variables, 
                                  levels = c("Gut related",
                                             "Misuse AB",
                                             "AB knowledge",
                                             "Aware of AMR",
                                             "Advice dr only",
                                             "UTI stigma",
                                             "Heard of UTI",
                                             "Recurrent UTI",
                                             "Chronic disease",
                                             "Private washing water",
                                             "Private drinking water",
                                             "Protect washing water",
                                             "Protect drinking water",
                                             "Toilet",
                                             "UTI path",
                                             "Recent AB use",
                                             "Recent non-AB medication",
                                             "Hospital contact",
                                             "Used drug shop",
                                             "Healthcare affordability",
                                             "Overcrowding",
                                             "Deprived assets",
                                             "Working status",
                                             "Marital status",
                                             "Education",
                                             "Age",
                                             "Gender",
                                             "Hospital level",
                                             "Site"))

pdf(file = (paste0("~/myphd/HATUA_Chapter/review_202507/figures/", "causal_path_heatmap_pheno.pdf")),    
    width = 14,
    height = 9)
ggplot(count_heatmap, aes(x = Type, y = variables, fill = Frequency)) +
  geom_tile(color = "black") +
  theme_minimal() +
  theme(text=element_text(size=21))+
  labs(x = "Type", y = "variables")+
  scale_fill_gradientn(colours = viridis::viridis(6))
dev.off()


#-------------------------------------- genomic analysis -----------------------------------------
count_heatmap <- read_csv("~/myphd/HATUA_Chapter/review_202507/figures/causal_path_genomic.csv")
count_heatmap <- count_heatmap %>% pivot_longer(cols=2:10,names_to = "Type",values_to = "Frequency")

count_heatmap$Type <- factor(count_heatmap$Type, 
                             levels = c("with_site_overall", "with_site_female", "with_site_male",
                                        "without_site_overall", "without_site_female", "without_site_male",
                                        "no_site_no_hospital_level_overall", "no_site_no_hospital_level_female",  "no_site_no_hospital_level_male"))
colnames(count_heatmap)[1] <- "variables"
count_heatmap$variables[count_heatmap$variables == "hospital_level"] <- "Hospital level"
count_heatmap$variables[count_heatmap$variables == "took_ab"] <- "Recent AB use"
count_heatmap$variables[count_heatmap$variables == "took_othermed"] <- "Recent non-AB medication"
count_heatmap$variables[count_heatmap$variables == "doctor_only"] <- "Advice dr only"
count_heatmap$variables[count_heatmap$variables == "drugshop"] <- "Used drug shop"
count_heatmap$variables[count_heatmap$variables == "heardabout_UTI"] <- "Heard of UTI"
count_heatmap$variables[count_heatmap$variables == "utisymptoms_doctor"] <- "Recurrent UTI"
count_heatmap$variables[count_heatmap$variables == "gut_related"] <- "Gut related"
count_heatmap$variables[count_heatmap$variables == "misuse_ab"] <- "Misuse AB"
count_heatmap$variables[count_heatmap$variables == "aware_AMR"] <- "Aware of AMR"
count_heatmap$variables[count_heatmap$variables == "chronic_disease"] <- "Chronic disease"
count_heatmap$variables[count_heatmap$variables == "private_washingwater"] <- "Private washing water"
count_heatmap$variables[count_heatmap$variables == "private_drinkingwater"] <- "Private drinking water"
count_heatmap$variables[count_heatmap$variables == "protect_washingwater"] <- "Protect washing water"
count_heatmap$variables[count_heatmap$variables == "protect_drinkingwater"] <- "Protect drinking water"
count_heatmap$variables[count_heatmap$variables == "health_cost"] <- "Healthcare affordability"
count_heatmap$variables[count_heatmap$variables == "UTI_stigma"] <- "UTI stigma"
count_heatmap$variables[count_heatmap$variables == "uti_path"] <- "UTI path"
count_heatmap$variables[count_heatmap$variables == "deprived_assets"] <- "Deprived assets"
count_heatmap$variables[count_heatmap$variables == "overcrowded"] <- "Overcrowding"
count_heatmap$variables[count_heatmap$variables == "antibiotic_knowledge"] <- "AB knowledge"
count_heatmap$variables[count_heatmap$variables == "workingstatus"] <- "Working status"
count_heatmap$variables[count_heatmap$variables == "gender"] <- "Gender"
count_heatmap$variables[count_heatmap$variables == "site"] <- "Site"
count_heatmap$variables[count_heatmap$variables == "toilet"] <- "Toilet"
count_heatmap$variables[count_heatmap$variables == "education"] <- "Education"
count_heatmap$variables[count_heatmap$variables == "age"] <- "Age"
count_heatmap$variables[count_heatmap$variables == "marital_status"] <- "Marital status"
count_heatmap$variables[count_heatmap$variables == "hospital_contact"] <- "Hospital contact"

count_heatmap$variables <- factor(count_heatmap$variables, 
                                  levels = c("Gut related",
                                             "Misuse AB",
                                             "AB knowledge",
                                             "Aware of AMR",
                                             "Advice dr only",
                                             "UTI stigma",
                                             "Heard of UTI",
                                             "Recurrent UTI",
                                             "Chronic disease",
                                             "Private washing water",
                                             "Private drinking water",
                                             "Protect washing water",
                                             "Protect drinking water",
                                             "Toilet",
                                             "UTI path",
                                             "Recent AB use",
                                             "Recent non-AB medication",
                                             "Hospital contact",
                                             "Used drug shop",
                                             "Healthcare affordability",
                                             "Overcrowding",
                                             "Deprived assets",
                                             "Working status",
                                             "Marital status",
                                             "Education",
                                             "Age",
                                             "Gender",
                                             "Hospital level",
                                             "Site"))

pdf(file = (paste0("~/myphd/HATUA_Chapter/review_202507/figures/", "causal_path_heatmap_genomic.pdf")),    
    width = 14,
    height = 9)
ggplot(count_heatmap, aes(x = Type, y = variables, fill = Frequency)) +
  geom_tile(color = "black") +
  theme_minimal() +
  theme(text=element_text(size=21))+
  labs(x = "Type", y = "variables")+
  scale_fill_gradientn(colours = viridis::viridis(6))
dev.off()