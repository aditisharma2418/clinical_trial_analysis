library(car)
library(effectsize)
library(emmeans)
trial_data <- readRDS("trial_data.rds")

mod <- lm(delta_hba1c ~ treatment * sex, data = trial_data)
av <- Anova(mod, type = 3)
print(av)

eta_sq <- eta_squared(mod, partial = TRUE)
print(eta_sq)

emm <- emmeans(mod, ~ treatment * sex)
pairs_emm <- pairs(emm, adjust = "holm")
print(summary(pairs_emm))

emm_trt <- emmeans(mod, ~ treatment)
pairs_trt <- pairs(emm_trt, adjust = "holm")
print(summary(pairs_trt))

cat("\n--- Effect sizes for pairwise comparisons ---\n")
grps <- split(trial_data$delta_hba1c, interaction(trial_data$treatment, trial_data$sex))
nms <- names(grps)
for (i in 1:(length(nms)-1)) {
  for (j in (i+1):length(nms)) {
    d <- cohens_d(grps[[i]], grps[[j]])
    es <- unname(unlist(d[1, 1]))
    cat(sprintf("%s vs %s: d = %.2f [95%% CI: %.2f, %.2f]\n",
                nms[i], nms[j], es, d$CI_low, d$CI_high))
  }
}
