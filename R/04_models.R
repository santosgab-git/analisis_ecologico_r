#-----SETUP------

library(tidyverse)
library(here)
library(MASS)      # para Negative Binomial
library(performance) # diagnóstico

#-----CARGA DATOS------

env <- readRDS(here("data", "processed", "env_data.rds"))


#-----REVISION INICIAL------

#distribucion riqueza
hist(env$riqueza, breaks = 20)

#distribucion abundancia
hist(env$abundancia, breaks = 20)

#-----MODELO RIQUEZA------

#poisson
glm_riqueza <- glm(
  riqueza ~ side,
  data = env,
  family = poisson(link = "log")
)

#chequeo
check_overdispersion(glm_riqueza)

summary(glm_riqueza)


#-----MODELO ABUNDANCIA------

#negative binomial
glm_abund_nb <- glm.nb(
  abundancia ~ side,
  data = env
)

#chequeo
check_overdispersion(glm_abund_nb)

summary(glm_abund_nb)

#-----VISUALIZACION------

env$pred_abund <- predict(glm_abund_nb, type = "response")

ggplot(env, aes(x = side, y = abundancia)) +
  geom_boxplot() +
  geom_point(aes(y = pred_abund), color = "red", size = 2) +
  theme_minimal()

#-----VALIDACION------

check_model(glm_abund_nb)

#-----EXPORTACION------

saveRDS(glm_riqueza, here("outputs", "models", "glm_riqueza.rds"))
saveRDS(glm_abund_nb, here("outputs", "models", "glm_abundancia.rds"))

