#-----SETUP------

library(tidyverse)
library(here)
library(vegan)
library(ggeffects)

#-----CARGA DATOS------

nmds <- readRDS(here("outputs/models/nmds.rds"))
permanova_general <- readRDS(here("outputs/models/permanova_general.rds"))
permanova <- readRDS(here("outputs/models/permanova.rds"))
glm_riqueza <- readRDS(here("outputs/models/glm_riqueza.rds"))
glm_abund_nb <- readRDS(here("outputs/models/glm_abundancia.rds"))
env <- readRDS(here("data", "processed", "env_data.rds"))

#-----GENERAR FIGURAS------

#nMDS
scores_nmds <- as.data.frame(scores(nmds, display = "sites"))
scores_nmds$side <- env$side

p_nmds <- ggplot(scores_nmds, aes(x = NMDS1, y = NMDS2, color = side)) +
  geom_point(size = 3, alpha = 0.8) +
  stat_ellipse() +
  theme_minimal() +
  labs(title = "nMDS - Estructura de la comunidad")

ggsave("outputs/figures/fig_nmds.png", p_nmds, width = 7, height = 5)

#GLM-Riqueza
p_riqueza <- ggplot(env, aes(x = side, y = riqueza, fill = side)) +
  geom_boxplot() +
  theme_minimal() +
  labs(title = "Riqueza por gradiente ambiental")

ggsave("outputs/figures/fig_riqueza.png", p_riqueza, width = 6, height = 5)

#GLM-Abundancia
pred <- ggpredict(glm_abund_nb, terms = "side")

plot(pred)

pred_abund <- ggpredict(glm_abund_nb, terms = "side")

p_abund <- plot(pred_abund) +
  labs(title = "Efecto de side sobre abundancia")

ggsave("outputs/figures/fig_abundancia.png", p_abund, width = 6, height = 5)

#-----GENERAR TABLAS------

#perMANOVA
permanova_tab_gen <- as.data.frame(permanova_general)

write.csv(permanova_tab_gen, "outputs/tables/tabla_permanova_general.csv")

permanova_tab <- as.data.frame(permanova)

write.csv(permanova_tab, "outputs/tables/tabla_permanova.csv")

#GLM Riqueza
tabla_riqueza <- summary(glm_riqueza)$coefficients

write.csv(tabla_riqueza, "outputs/tables/tabla_glm_riqueza.csv")

#GLM Abundancia
tabla_abund <- summary(glm_abund_nb)$coefficients

tabla_abund <- cbind(
  tabla_abund,
  Exp = exp(tabla_abund[,1])
)

write.csv(tabla_abund, "outputs/tables/tabla_glm_abundancia.csv")

