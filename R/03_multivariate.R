#-----SETUP------

library(tidyverse)
library(here)
library(vegan)

#-----CARGA DATOS------

comm <- readRDS(here("data", "processed", "comm_hellinger.rds"))
env  <- readRDS(here("data", "processed", "env_data.rds"))

#-----nMDS------

#modelo
set.seed(123)

nmds <- metaMDS(
  comm,
  distance = "bray",
  k = 2,
  trymax = 100
)

nmds$stress

#scores
scores_nmds <- as.data.frame(scores(nmds, display = "sites"))
scores_nmds$sitio <- rownames(scores_nmds)

scores_nmds <- left_join(scores_nmds, env, by = "sitio")

#visualizacion
ggplot(scores_nmds, aes(x = NMDS1, y = NMDS2, color = side)) +
  geom_point(size = 3, alpha = 0.8) +
  theme_minimal()

#-----perMANOVA------

set.seed(123)

permanova_general <- adonis2(
  comm ~ region + side,
  data = env,
  method = "bray",
  permutations = 999
)

permanova_general

permanova <- adonis2(
  comm ~ region + side,
  data = env,
  method = "bray",
  by = "margin"
)

permanova

#homogeneidad de dispersión
disp <- betadisper(vegdist(comm), env$side)
anova(disp)

#-----PCA------
pca <- rda(comm)

#varianza explicada
summary(pca)

#plot
plot(pca)

#scores
pca_scores <- as.data.frame(scores(pca, display = "sites"))
pca_scores$sitio <- rownames(pca_scores)

pca_scores <- left_join(pca_scores, env, by = "sitio")

#visualizacion
ggplot(pca_scores, aes(x = PC1, y = PC2, color = side)) +
  geom_point(size = 3) +
  theme_minimal()

#-----CCA/RDA------

#RDA lineal
rda_model <- rda(comm ~ region + side, data = env)
summary(rda_model)

#CCA unimodal
cca_model <- cca(comm ~ region + side, data = env)
summary(cca_model)

#significancia
anova(rda_model)
anova(cca_model)

#plot
plot(rda_model)

#-----CLUSTERING------

dist_mat <- vegdist(comm, method = "bray")

clust <- hclust(dist_mat, method = "ward.D2")
plot(clust)

#cortar grupos
groups <- cutree(clust, k = 3)

env$cluster <- as.factor(groups)

#visualizar nMDS
scores_nmds$cluster <- env$cluster

ggplot(scores_nmds, aes(NMDS1, NMDS2, color = cluster)) +
  geom_point(size = 3) +
  theme_minimal()

#-----EXPORTACION------

saveRDS(nmds, here("outputs", "models", "nmds.rds"))
saveRDS(permanova_general, here("outputs", "models", "permanova_general.rds"))
saveRDS(permanova, here("outputs", "models", "permanova.rds"))
saveRDS(pca, here("outputs", "models", "pca.rds"))
saveRDS(rda_model, here("outputs", "models", "rda.rds"))
saveRDS(cca_model, here("outputs", "models", "cca.rds"))
