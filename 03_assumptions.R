library(ggplot2)
library(car)
trial_data <- readRDS("trial_data.rds")

mod <- lm(delta_hba1c ~ treatment * sex, data = trial_data)
res <- residuals(mod)
fit <- fitted(mod)

shap <- shapiro.test(res)
cat("Shapiro-Wilk (residuals): W =", round(shap$statistic, 4), ", p =", format.pval(shap$p.value, digits = 3), "\n")

lev <- leveneTest(delta_hba1c ~ interaction(treatment, sex), data = trial_data)
cat("Levene (homogeneity): F =", round(lev$`F value`[1], 3), ", p =", format.pval(lev$`Pr(>F)`[1], digits = 3), "\n")

dw <- car::durbinWatsonTest(mod)
cat("Durbin-Watson (independence):", round(dw$dw, 3), "p =", format.pval(dw$p, digits = 3), "\n")

pdf("fig_assumptions.pdf", width = 8, height = 6)
par(mfrow = c(2, 2))
plot(mod, which = 1:4)
dev.off()

ggplot(data.frame(res = res, fit = fit), aes(sample = res)) +
  stat_qq() + stat_qq_line() +
  labs(x = "Theoretical Quantiles", y = "Sample Quantiles", title = "Q-Q Plot of Residuals") +
  theme_minimal()
ggsave("fig_qq.png", width = 5, height = 4, dpi = 150)
