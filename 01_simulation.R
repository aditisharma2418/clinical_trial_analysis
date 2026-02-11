# Primary: delta_hba1c (glycemic endpoint; 0.5-1% reduction is clinically meaningful)
# Secondary: weight_change_kg (cardiometabolic relevance; 2-3 kg alters risk profiles)
set.seed(2847)
n <- 240

age <- round(rnorm(n, mean = 58, sd = 12))
age <- pmax(30, pmin(85, age))

sex <- sample(c("Male", "Female"), n, replace = TRUE, prob = c(0.55, 0.45))
bmi <- rnorm(n, mean = 26.5, sd = 4.2)
bmi <- pmax(18, pmin(45, bmi))

treatment <- sample(c("Active", "Placebo"), n, replace = TRUE)
baseline_hba1c <- rnorm(n, mean = 8.2, sd = 1.1)
baseline_hba1c <- pmax(6.5, pmin(12, baseline_hba1c))

trt_effect <- ifelse(treatment == "Active", -0.9, -0.2)
sex_effect <- ifelse(sex == "Female", 0.15, 0)
age_effect <- (age - 58) * 0.008
bmi_effect <- (bmi - 26.5) * 0.02
trt_sex <- ifelse(treatment == "Active" & sex == "Female", -0.25, 0)

delta_hba1c <- trt_effect + sex_effect + age_effect + bmi_effect + trt_sex + rnorm(n, 0, 0.5)
hba1c_12wk <- baseline_hba1c + delta_hba1c
hba1c_12wk <- pmax(5, pmin(14, hba1c_12wk))

weight_change <- -0.8 * (hba1c_12wk - baseline_hba1c) + rnorm(n, 0, 1.2)

trial_data <- data.frame(
  id = 1:n,
  treatment = factor(treatment, levels = c("Placebo", "Active")),
  sex = factor(sex),
  age = age,
  bmi = round(bmi, 1),
  baseline_hba1c = round(baseline_hba1c, 1),
  hba1c_12wk = round(hba1c_12wk, 1),
  delta_hba1c = round(hba1c_12wk - baseline_hba1c, 2),
  weight_change_kg = round(weight_change, 2)
)

saveRDS(trial_data, "trial_data.rds")
write.csv(trial_data, "trial_data.csv", row.names = FALSE)
