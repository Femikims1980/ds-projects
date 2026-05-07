# Run this to install all required R packages

packages <- c(
  # Core
  "tidyverse",
  "data.table",

  # PostgreSQL
  "RPostgres",
  "DBI",
  "dbplyr",

  # Machine Learning
  "caret",
  "tidymodels",
  "randomForest",
  "xgboost",

  # NLP
  "tidytext",
  "tm",
  "quanteda",

  # Visualization
  "ggplot2",
  "plotly",
  "ggthemes",

  # Utilities
  "dotenv",
  "yaml",
  "here",
  "janitor"
)

install.packages(packages)
