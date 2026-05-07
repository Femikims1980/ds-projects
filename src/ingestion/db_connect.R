# PostgreSQL connection helper for R
# Copy config/.env.template to config/.env and fill in your credentials

library(DBI)
library(RPostgres)
library(dotenv)

load_dot_env("config/.env")

get_connection <- function() {
  dbConnect(
    RPostgres::Postgres(),
    host     = Sys.getenv("DB_HOST"),
    port     = as.integer(Sys.getenv("DB_PORT")),
    dbname   = Sys.getenv("DB_NAME"),
    user     = Sys.getenv("DB_USER"),
    password = Sys.getenv("DB_PASSWORD")
  )
}
