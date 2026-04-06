# run_all.R

cat("Running 01_cleaning...\n")
source("R/01_cleaning.R")

cat("Running 02_exploratory...\n")
source("R/02_exploratory.R")

cat("Running 03_multivariate...\n")
source("R/03_multivariate.R")

cat("Running 04_models...\n")
source("R/04_models.R")

cat("Running 05_visualization...\n")
source("R/05_visualization.R")

cat("Pipeline completed\n")
