#-----SETUP------

library(tidyverse)
library(here)
library(vegan)


#-----CARGA DATOS-----

comm_matrix <- readRDS(here("data", "processed", "comm_matrix.rds"))
env_data    <- readRDS(here("data", "processed", "env_data.rds"))


#-----DIAGNOSTICO INICIAL-----

#dimensiones
dim(comm_matrix)

#sparsity
sum(comm_matrix == 0) / length(comm_matrix)

#distribución abundancia
hist(rowSums(comm_matrix), breaks = 30)


#-----METRICAS ECOLOGICAS-----

#riqueza
riqueza <- specnumber(comm_matrix)
summary(riqueza)

#abundancia total
abund_total <- rowSums(comm_matrix)
summary(abund_total)

#agregar al dataset ambiental
env_data <- env_data %>%
  mutate(
    riqueza = riqueza,
    abundancia = abund_total
  )

#-----VISUALIZACIONES-----

#riqueza por region
ggplot(env_data, aes(x = region, y = riqueza)) +
  geom_boxplot() +
  theme_minimal()

#abundancia por side
ggplot(env_data, aes(x = side, y = abundancia)) +
  geom_boxplot() +
  theme_minimal()


#-----FILTRADO ESPECIES RARAS-----

#frecuencia por especie
freq_species <- colSums(comm_matrix > 0)
summary(freq_species)

hist(freq_species, breaks = 50)

#Filtro
threshold <- 10

comm_filtered <- comm_matrix[, freq_species >= threshold]

#validar reduccion
dim(comm_matrix)
dim(comm_filtered)


#-----TRANSFORMACION-----

comm_hellinger <- decostand(comm_filtered, method = "hellinger")

summary(comm_hellinger)


#-----ANALISIS RAPIDO-----

#PCA
pca <- rda(comm_hellinger)

plot(pca)


#-----EXPORTACION-----

saveRDS(comm_filtered, here("data", "processed", "comm_filtered.rds"))
saveRDS(comm_hellinger, here("data", "processed", "comm_hellinger.rds"))
saveRDS(env_data, here("data", "processed", "env_data.rds"))

