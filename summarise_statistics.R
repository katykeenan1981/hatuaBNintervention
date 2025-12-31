library(tidyverse)
summarize(pheno_overall_with_site,mean = mean(pheno_overall_with_site$.),
          sd = sd(pheno_overall_with_site$.),
          se = sd / sqrt(n()),
          CI_lower = mean - (1.96 * se),
          CI_upper = mean + (1.96 * se))
