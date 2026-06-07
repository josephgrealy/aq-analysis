
remotes::install_github(
  "josephgrealy/aqdatapipeline",
  upgrade = "never",
  force = TRUE
)

library(aqdatapipeline)

packageVersion("aqdatapipeline")
nrow(showConnections(all = TRUE))


config <- default_config(
  output_dir = "~/databases/air_quality_database",
  log_dir = "~/databases/air_quality_logs",
  latest_year = 2025
)

run_download(
  config,
  data_types = config$data_types,
  pollutants = config$pollutants,
  resume = TRUE
)
