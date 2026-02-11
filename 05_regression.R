library(effectsize)
trial_data <- readRDS("trial_data.rds")

mod_full <- lm(delta_hba1c ~ age + sex + bmi + treatment, data = trial_data)
print(summary(mod_full))
print(confint(mod_full))

beta_std <- standardize_parameters(mod_full)
print(beta_std)

cat("\n--- Clinical interpretation ---\n")
cf <- coef(mod_full)
ci <- confint(mod_full)
cat(sprintf("Age: each year adds %.3f (95%% CI: %.3f, %.3f) to delta HbA1c\n",
            cf["age"], ci["age", 1], ci["age", 2]))
cat(sprintf("Active vs Placebo: %.2f (95%% CI: %.2f, %.2f) - clinically meaningful if < -0.5\n",
            cf["treatmentActive"], ci["treatmentActive", 1], ci["treatmentActive", 2]))
cat(sprintf("BMI: each unit adds %.3f (95%% CI: %.3f, %.3f) to delta HbA1c\n",
            cf["bmi"], ci["bmi", 1], ci["bmi", 2]))
cat(sprintf("Female vs Male: %.2f (95%% CI: %.2f, %.2f)\n",
            cf["sexFemale"], ci["sexFemale", 1], ci["sexFemale", 2]))
