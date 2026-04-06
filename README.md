# 📊 Análisis Ecológico de Comunidades de Peces en Arrecifes

## 🎯 Objetivo

Analizar la estructura y diversidad de comunidades de peces arrecifales, evaluando cómo los gradientes ambientales (*side*: *windward, leeward, bajos*) influyen en:

* La riqueza de especies
* La abundancia total
* La composición de la comunidad


## 🌊 Dataset

El dataset corresponde a evaluaciones ecológicas en sistemas arrecifales, incluyendo:

* **88 sitios de muestreo**
* **110 especies de peces**
* Variables: abundancia, biomasa, región, arrecife y exposición (*side*)

Los datos fueron obtenidos de una fuente pública (Kaggle), y corresponden a muestreos ecológicos realizados mediante buceo SCUBA, proporcionando información detallada sobre la biodiversidad y dinámica del ecosistema.


## 🧰 Herramientas utilizadas

* **R** → análisis de datos
* **tidyverse** → manipulación de datos
* **vegan** → análisis ecológico
* **MASS** → modelos estadísticos
* **Quarto** → reporte reproducible en PDF


## 🔬 Metodología

El análisis se desarrolló como un flujo de trabajo reproducible:

### 1. Limpieza de datos

* Validación de variables
* Eliminación de valores faltantes
* Estandarización de formatos
* Construcción de matriz de comunidad

### 2. Análisis exploratorio

* Cálculo de riqueza y abundancia
* Evaluación de dispersión (sparsity)
* Filtrado de especies raras (≥ 10 sitios)
* Transformación de Hellinger

### 3. Análisis multivariado

* nMDS (estructura comunitaria)
* PERMANOVA (diferencias entre grupos)
* PCA / RDA / CCA
* Análisis de clustering

### 4. Modelos estadísticos

* GLM Poisson → riqueza de especies
* GLM Binomial Negativo → abundancia
* Diagnóstico y validación de modelos

### 5. Visualización y reporte

* Generación automatizada de figuras
* Exportación de tablas (CSV)
* Construcción de informe técnico en PDF (Quarto)


## 📈 Resultados clave

* Alta dispersión en la matriz (**84% de ceros**), indicando fuerte heterogeneidad espacial
* La riqueza de especies se mantiene relativamente estable entre regiones
* La **abundancia y composición** varían significativamente según la exposición del arrecife

### 🌍 Interpretación ecológica

* **Leeward (sotavento)** → mayor abundancia (ambientes protegidos)
* **Windward (barlovento)** → menor abundancia (ambientes expuestos)
* La estructura comunitaria está más influenciada por **condiciones locales (side)** que por la región


## 📊 Resultados generados

### Figuras

* Ordenación nMDS (estructura de la comunidad)
* Riqueza por gradiente ambiental
* Abundancia por gradiente ambiental

### Tablas

* Resultados PERMANOVA
* Coeficientes GLM (riqueza y abundancia)

📄 Informe completo disponible en:
`/report/06_report.pdf`


## 📁 Estructura del proyecto

```
.
├── data/
│   ├── raw/                # Datos originales
│   └── processed/          # Datos limpios y transformados
│
├── outputs/
│   ├── figures/            # Figuras generadas automáticamente
│   ├── tables/             # Tablas exportadas (CSV)
│   └── models/             # Modelos guardados (RDS)
│
├── scripts/
│   ├── run_all.R           # Script maestro para ejecutar todo el flujo
│   ├── 01_cleaning.R       # Limpieza y estructuración de datos
│   ├── 02_exploratory.R    # Análisis exploratorio
│   ├── 03_multivariate.R   # Análisis multivariado
│   ├── 04_models.R         # Modelos estadísticos
│   └── 05_visualization.R  # Generación de figuras y tablas
│
├── report/
│   ├── 06_report.qmd       # Reporte en Quarto
│   └── images/             # Imágenes del documento
│
└── README.md
```
## 🔁 Reproducibilidad

Este proyecto fue diseñado como un flujo de trabajo completamente reproducible.

Para ejecutar el análisis completo:

```r
source("R/Run_all.R")
```

Este script ejecuta de forma secuencial:

* 01_cleaning.R
* 02_exploratory.R 
* 03_multivariate.R  
* 04_models.R    
* 05_visualization.R 

Una vez finalizado, se puede generar el reporte técnico en PDF con:

```bash
quarto render report/06_report.qmd
```







