library(ggplot2)
library(tidyr)
trial_data <- readRDS("trial_data.rds")

p1 <- ggplot(trial_data, aes(x = delta_hba1c, fill = treatment)) +
  geom_histogram(bins = 25, alpha = 0.7, position = "identity") +
  scale_fill_manual(values = c("Placebo" = "#7f7f7f", "Active" = "#2ca02c")) +
  labs(x = expression(Delta * "HbA1c (%)"), y = "Count", fill = "Treatment",
       title = "Distribution of HbA1c Change by Treatment") +
  theme_minimal(base_size = 11)

p2 <- ggplot(trial_data, aes(x = treatment, y = delta_hba1c)) +
  geom_boxplot(outlier.shape = NA) +
  geom_jitter(width = 0.15, alpha = 0.4, size = 2) +
  labs(x = "Treatment", y = expression(Delta * "HbA1c (%)"),
       title = "HbA1c Change: Treatment Comparison") +
  theme_minimal(base_size = 11)

p3 <- ggplot(trial_data, aes(x = delta_hba1c)) +
  geom_histogram(bins = 30, fill = "steelblue", alpha = 0.8) +
  labs(x = expression(Delta * "HbA1c (%)"), y = "Count",
       title = "Overall Distribution of Primary Outcome") +
  theme_minimal(base_size = 11)

p4 <- ggplot(trial_data, aes(x = treatment, y = delta_hba1c, fill = sex)) +
  geom_boxplot(position = position_dodge(0.8), outlier.shape = NA) +
  geom_point(position = position_jitterdodge(jitter.width = 0.1, dodge.width = 0.8),
             alpha = 0.35, size = 1.5) +
  scale_fill_brewer(palette = "Set2") +
  labs(x = "Treatment", y = expression(Delta * "HbA1c (%)"), fill = "Sex",
       title = "Treatment × Sex: HbA1c Change") +
  theme_minimal(base_size = 11)

p5 <- ggplot(trial_data, aes(x = age, y = delta_hba1c, color = treatment)) +
  geom_point(alpha = 0.5) +
  geom_smooth(method = "lm", se = TRUE) +
  scale_color_manual(values = c("Placebo" = "#7f7f7f", "Active" = "#2ca02c")) +
  labs(x = "Age (years)", y = expression(Delta * "HbA1c (%)"), color = "Treatment",
       title = "Age vs Glycemic Response") +
  theme_minimal(base_size = 11)

ggsave("fig_distribution.png", p1, width = 6, height = 4, dpi = 150)
ggsave("fig_treatment_box.png", p2, width = 5, height = 4, dpi = 150)
ggsave("fig_overall_hist.png", p3, width = 5, height = 4, dpi = 150)
ggsave("fig_treatment_sex.png", p4, width = 6, height = 4, dpi = 150)
ggsave("fig_age_response.png", p5, width = 6, height = 4, dpi = 150)

print(summary(trial_data[, c("delta_hba1c", "weight_change_kg", "age", "bmi")]))
cat("\nOutlier check (IQR):\n")
out <- boxplot.stats(trial_data$delta_hba1c)$out
cat("Outliers in delta_hba1c:", length(out), "\n")
