#------SETUP------

library(tidyverse)
library(here)

#-----CARGA DATOS-----

data_raw <- read_csv(here("data", "raw", "fish_data.csv"))

#-----VALIDACION RAPIDA-----

glimpse(data_raw)
names(data_raw)

required_cols <- c(
  "region", "reef", "side", "transect",
  "species", "quantity", "biomass","protection_status"
)

missing_cols <- setdiff(required_cols, names(data_raw))

if(length(missing_cols) > 0){
  stop(paste("Faltan columnas:", paste(missing_cols, collapse = ", ")))
}

#-----LIMPIEZA BASE-----

#estandarizar nombres
data <- data_raw %>%
  janitor::clean_names() 

#eliminar NA criticos
data <- data %>%
  filter(
    !is.na(species),
    !is.na(quantity),
    !is.na(reef),
    !is.na(region),
    !is.na(side),
    !is.na(transect)
  )                    

#asegurar tipos correctos
data <- data %>%
  mutate(
    region = as.factor(region),
    reef = as.factor(reef),
    side = as.factor(side),
    transect = as.factor(transect),
    species = as.factor(species)
  )

#-----CREACION VARIABLE-----

data <- data %>%
  mutate(
    sitio = paste(region, reef, side, transect, sep = "_")
  )

length(unique(data$sitio))

#-----CONSTRUCCION MATRIZ COMUNIDAD-----

comm_matrix <- data %>%
  group_by(sitio, species) %>%
  summarise(abundance = sum(quantity), .groups = "drop") %>%
  pivot_wider(
    names_from = species,
    values_from = abundance,
    values_fill = 0
  )

comm_matrix_mat <- comm_matrix %>%
  column_to_rownames("sitio") %>%
  as.matrix()

#-----CONSTRUCCION MATRIZ AMBIENTAL-----

env_data <- data %>%
  select(sitio, region, reef, side, protection_status) %>%
  distinct()

env_data <- env_data %>%
  filter(sitio %in% rownames(comm_matrix_mat)) %>%
  arrange(match(sitio, rownames(comm_matrix_mat)))

all(rownames(comm_matrix_mat) == env_data$sitio)

#-----EXPORTACION-----

write_csv(comm_matrix, here("data", "processed", "comm_matrix.csv"))

write_csv(env_data, here("data", "processed", "env_data.csv"))

saveRDS(comm_matrix_mat, here("data", "processed", "comm_matrix.rds"))
saveRDS(env_data, here("data", "processed", "env_data.rds"))
