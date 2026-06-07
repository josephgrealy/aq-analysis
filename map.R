library(arrow)
library(dplyr)
library(leaflet)

data <- open_dataset("~/databases/air_quality_database") |>
  filter(
    averaging == "Annual",
    pollutant == "PM2.5",
    year == 2025
  ) |>
  collect()

# For each site, find the hour with the highest PM2.5 value
map_data <- data |> 
    filter(
    data_capture >= 0.85,
    !is.na(value),
    !is.na(latitude),
    !is.na(longitude)
     ) |> 
    select(site, date, code, latitude, longitude, value) |>
    arrange(desc(value)) 

value_palette <- colorNumeric(
  palette = "YlOrRd",
  domain = map_data$value
)

map <- leaflet(map_data) |>
  addProviderTiles(providers$CartoDB.Positron) |>
  addCircleMarkers(
    lng = ~longitude,
    lat = ~latitude,
    radius = 7,
    color = ~value_palette(value),
    stroke = TRUE,
    weight = 1,
    fillOpacity = 0.85,
    label = ~paste0(site, ": ", round(value, 1)),
    popup = ~paste0(
      "<strong>", site, "</strong><br>",
      "Site code: ", code, "<br>",
      "Value: ", round(value, 1)
    )
  ) |>
  addLegend(
    position = "bottomright",
    pal = value_palette,
    values = ~value,
    title = "PM2.5 annual mean (2025)",
    opacity = 0.85
  )

map
