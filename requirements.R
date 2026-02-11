pkgs <- c("ggplot2", "tidyr", "car", "effectsize", "emmeans")
for (p in pkgs) if (!require(p, character.only = TRUE, quietly = TRUE)) install.packages(p)
